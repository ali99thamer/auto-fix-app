import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:car_fix_app/core/utils/auth_helper.dart';
import 'package:car_fix_app/core/widgets/dialog_message.dart';
import 'package:car_fix_app/core/widgets/loading_overlay.dart';
import 'package:car_fix_app/features/auth/domain/entity/user_info.dart';
import 'package:car_fix_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:car_fix_app/features/users/presentation/cubit/user_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../core/bloc/image_cubit.dart';
import '../../../../core/bloc/setting_cubit.dart';
import '../../../../core/enums/message_type.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/texts/urls.dart';
import '../../../../l10n/app_localizations.dart';

class ProfileUserPage extends StatefulWidget {
  final User user;
  const ProfileUserPage({super.key, required this.user});

  @override
  State<ProfileUserPage> createState() => _ProfileUserPageState();
}

class _ProfileUserPageState extends State<ProfileUserPage>
    with SingleTickerProviderStateMixin {
  late final TextEditingController firstNameController;
  late final TextEditingController lastNameController;
  late final TextEditingController phoneController;
  late final Future<Map<String, String>> _authHeadersFuture;
  final ImagePicker _picker = ImagePicker();

  User? _updatedUser;
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    firstNameController = TextEditingController(text: widget.user.firstName);
    lastNameController = TextEditingController(text: widget.user.lastName);
    phoneController = TextEditingController(text: widget.user.phone);
    _authHeadersFuture = AuthHelper.getAuthHeaders();

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeIn),
    );
  }

  @override
  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    phoneController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return PopScope(
      canPop: true,
      onPopInvokedWithResult: (bool didPop, Object? result) {
        if (didPop) context.read<ImageCubit>().clearImage();
      },
      child: BlocConsumer<UserCubit, UserState>(
        listener: (context, state) {
          if (state is UserUpdated) {
            setState(() => _updatedUser = state.user);
            context.read<ImageCubit>().clearImage();
            showMessageDialog(
              context,
              message: l10n.profileUpdateSuccess,
              type: MessageType.success,
            );
          } else if (state is UserEventError) {
            showMessageDialog(
              context,
              message: FailureMessage.mapFailureToMessage(state.failure, l10n),
              type: MessageType.failure,
            );
          }
        },
        builder: (context, state) {
          return LoadingOverlay(
            isLoading: state is UserLoading,
            child: Scaffold(
              backgroundColor: const Color(0xFFF8FAFF), // خلفية فاتحة ومريحة
              appBar: AppBar(
                backgroundColor: Colors.transparent,
                elevation: 0,
                centerTitle: true,
                title: Text(
                  l10n.profileTitle,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                actions: [_buildSettingsMenu(context, l10n)],
              ),
              body: SafeArea(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    children: [
                      const SizedBox(height: 20),
                      _buildProfileHeader(
                        theme,
                        _updatedUser?.image ?? widget.user.image,
                      ),
                      const SizedBox(height: 40),
                      _buildModernForm(theme, l10n),
                      const SizedBox(height: 40),
                      _buildUpdateAction(theme, l10n),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildProfileHeader(ThemeData theme, String? currentImage) {
    return Column(
      children: [
        BlocBuilder<ImageCubit, ImageState>(
          builder: (context, imageState) {
            return Center(
              child: Stack(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 4),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: CircleAvatar(
                      radius: 60,
                      backgroundColor: theme.colorScheme.primary.withOpacity(
                        0.1,
                      ),
                      child: ClipOval(
                        child: _buildAvatarImage(imageState, currentImage),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 5,
                    right: 5,
                    child: GestureDetector(
                      onTap: _pickImage,
                      child: CircleAvatar(
                        radius: 18,
                        backgroundColor: theme.colorScheme.primary,
                        child: const Icon(
                          Icons.edit,
                          size: 18,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
        const SizedBox(height: 12),
        Text(
          widget.user.email,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: Colors.grey[600],
            letterSpacing: 0.5,
          ),
        ),
      ],
    );
  }

  Widget _buildModernForm(ThemeData theme, AppLocalizations l10n) {
    return Column(
      children: [
        _buildTextField(
          l10n.firstNameLabel,
          firstNameController,
          Icons.person_outline,
        ),
        const SizedBox(height: 16),
        _buildTextField(
          l10n.lastNameLabel,
          lastNameController,
          Icons.person_outline,
        ),
        const SizedBox(height: 16),
        _buildTextField(
          l10n.phoneLabel,
          phoneController,
          Icons.phone_android_outlined,
          keyboardType: TextInputType.phone,
        ),
      ],
    );
  }

  Widget _buildTextField(
    String label,
    TextEditingController controller,
    IconData icon, {
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        style: const TextStyle(fontWeight: FontWeight.w500),
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, color: Theme.of(context).colorScheme.primary),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(
            vertical: 16,
            horizontal: 20,
          ),
        ),
      ),
    );
  }

  Widget _buildUpdateAction(ThemeData theme, AppLocalizations l10n) {
    return Container(
      width: double.infinity,
      height: 56,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: theme.colorScheme.primary.withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: _handleUpdate,
        style: ElevatedButton.styleFrom(
          backgroundColor: theme.colorScheme.primary,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          elevation: 0,
        ),
        child: Text(
          l10n.updateUserButton,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  // --- Logic Functions (Structure preserved) ---

  void _handleUpdate() {
    final imageState = context.read<ImageCubit>().state;
    final currentUser = _updatedUser ?? widget.user;
    final l10n = AppLocalizations.of(context)!;

    final hasTextChanges =
        firstNameController.text.trim() != currentUser.firstName ||
        lastNameController.text.trim() != currentUser.lastName ||
        phoneController.text.trim() != currentUser.phone;
    final hasImageChanges = imageState is ImageSuccess;

    if (!hasTextChanges && !hasImageChanges) {
      showMessageDialog(
        context,
        message: l10n.noChangesFound,
        type: MessageType.warning,
      );
      return;
    }

    if (hasTextChanges) {
      context.read<UserCubit>().updateUserInfo(
        user: currentUser.copyWith(
          firstName: firstNameController.text.trim(),
          lastName: lastNameController.text.trim(),
          phone: phoneController.text.trim(),
        ),
      );
    }
    if (hasImageChanges) {
      context.read<UserCubit>().updateUserProfilePhoto(
        imagePath: imageState.file.path,
      );
    }
  }

  Widget _buildAvatarImage(ImageState imageState, String? networkImage) {
    if (imageState is ImageSuccess) {
      return Image.file(
        imageState.file,
        fit: BoxFit.cover,
        width: 120,
        height: 120,
      );
    }
    if (networkImage != null && networkImage != "default") {
      return FutureBuilder<Map<String, String>>(
        future: _authHeadersFuture,
        builder: (context, snapshot) {
          if (!snapshot.hasData) return _buildShimmerLoading();
          return CachedNetworkImage(
            key: ValueKey(networkImage),
            imageUrl: "$BASE_URL/files/image/users/$networkImage",
            httpHeaders: snapshot.data!,
            fit: BoxFit.cover,
            width: 120,
            height: 120,
            placeholder: (_, __) => _buildShimmerLoading(),
            errorWidget: (_, __, ___) => const Icon(Icons.person, size: 60),
          );
        },
      );
    }
    return const Icon(Icons.person, size: 60);
  }

  // ... (Keep existing _pickImage, _buildSettingsMenu, _showLanguageChangeOverlay, showMessageDialog, _buildShimmerLoading)
  // [No changes needed to those logic-heavy methods]

  Future<void> _pickImage() async {
    final imageCubit = context.read<ImageCubit>();
    final XFile? pickedFile = await _picker.pickImage(
      source: ImageSource.gallery,
    );
    if (!mounted || pickedFile == null) return;
    imageCubit.uploadImage(File(pickedFile.path));
  }

  Widget _buildSettingsMenu(BuildContext context, AppLocalizations l10n) {
    return PopupMenuButton<String>(
      onSelected: (value) {
        if (value == 'logout') context.read<AuthCubit>().logout();
      },
      itemBuilder: (context) => [
        PopupMenuItem(
          child: BlocBuilder<SettingsCubit, SettingsState>(
            builder: (context, settingsState) {
              bool isAr = settingsState.locale.languageCode == 'ar';
              return ListTile(
                leading: const Icon(Icons.language),
                title: Text(
                  isAr
                      ? l10n.languageSwitchToEnglish
                      : l10n.languageSwitchToArabic,
                ),
                onTap: () {
                  final settingsCubit = context.read<SettingsCubit>();
                  Navigator.pop(context);
                  _showLanguageChangeOverlay();
                  Future.delayed(const Duration(milliseconds: 300), () {
                    if (!mounted) return;
                    settingsCubit.changeLanguage(isAr ? 'en' : 'ar');
                  });
                },
              );
            },
          ),
        ),
        const PopupMenuDivider(),
        PopupMenuItem(
          value: 'logout',
          child: ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: Text(
              l10n.logoutButton,
              style: const TextStyle(color: Colors.red),
            ),
          ),
        ),
      ],
    );
  }

  void _showLanguageChangeOverlay() {
    final overlay = Overlay.of(context);
    late OverlayEntry overlayEntry;
    overlayEntry = OverlayEntry(
      builder: (context) => FadeTransition(
        opacity: _fadeAnimation,
        child: Container(
          color: Theme.of(context).scaffoldBackgroundColor,
          child: const Center(child: CircularProgressIndicator()),
        ),
      ),
    );
    overlay.insert(overlayEntry);
    _animationController.forward().then((_) {
      Future.delayed(const Duration(milliseconds: 100), () {
        overlayEntry.remove();
        _animationController.reset();
      });
    });
  }

  void showMessageDialog(
    BuildContext context, {
    required String message,
    required MessageType type,
  }) {
    showDialog(
      context: context,
      builder: (_) => MessageDialog(message: message, type: type),
    );
  }

  Widget _buildShimmerLoading() => Shimmer.fromColors(
    baseColor: Colors.grey[300]!,
    highlightColor: Colors.grey[100]!,
    child: Container(width: 120, height: 120, color: Colors.white),
  );
}
