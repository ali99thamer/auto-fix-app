allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

val newBuildDir: Directory =
    rootProject.layout.buildDirectory
        .dir("../../build")
        .get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)
}

subprojects {
    project.evaluationDependsOn(":app")
}

// --- الحل السحري لتوافق Gradle 9.1 مع المكتبات القديمة ---
subprojects {
    plugins.withType<com.android.build.gradle.BasePlugin> {
        val android = extensions.getByType<com.android.build.gradle.BaseExtension>()

        // تعيين Namespace افتراضي للمكتبات التي تفتقر إليه (مثل Isar)
        if (android.namespace == null) {
            android.namespace = "temp.fix.${project.name.replace("-", ".")}"
        }

        // تفعيل BuildConfig يدوياً لأن AGP 9.1 لا يفعلها تلقائياً
        android.buildFeatures.buildConfig = true
    }
}
// -------------------------------------------------------

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}