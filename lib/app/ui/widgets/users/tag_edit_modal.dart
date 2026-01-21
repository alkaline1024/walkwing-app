import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:walkwing/app/controllers/user_profile_controller.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';

// Constants for the modal design spacing and sizing
class _TagModalConstants {
  static const double borderRadius = 14;
  static const double inputBorderRadius = 4;
  static const double spacing = 32;
  static const double padding = 24;
  static const double bodyFontSize = 14;
  static const double buttonFontSize = 16;
}

class TagEditModal extends StatefulWidget {
  const TagEditModal({super.key});

  @override
  State<TagEditModal> createState() => _TagEditModalState();
}

class _TagEditModalState extends State<TagEditModal> {
  final _controller = Get.find<UserProfileController>();
  String? _selectedTagId;
  String _selectedTagName = '';
  bool _isLoading = false;
  List<TagPublicView> _availableTags = [];

  @override
  void initState() {
    super.initState();
    _loadAvailableTags();
    _initializeSelectedTag();
  }

  void _initializeSelectedTag() {
    // Set current tag as default selection
    final currentDisplayTag = _controller.displayTag;
    if (currentDisplayTag != null &&
        currentDisplayTag is Map<String, dynamic>) {
      _selectedTagId = currentDisplayTag['id']?.toString();
      _selectedTagName = currentDisplayTag['name']?.toString() ?? '';
    } else {
      final currentTag = _controller.tagName.value;
      _selectedTagName = currentTag;
    }
  }

  Future<void> _loadAvailableTags() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final tags = await _controller.getAvailableTags();
      setState(() {
        _availableTags = tags;

        // If no tag is selected, set the first available tag as default
        if (_selectedTagId == null && _availableTags.isNotEmpty) {
          _selectedTagId = _availableTags.first.id;
          _selectedTagName = _availableTags.first.name;
        }
      });
    } catch (e) {
      _showErrorSnackbar('Failed to load available tags');
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _saveTag() async {
    if (_selectedTagId == null) {
      _showErrorSnackbar('Please select a tag');
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final success = await _controller.updateDisplayTag(_selectedTagId!);
      if (success) {
        Get.back(result: true);
        _showSuccessSnackbar('Tag updated successfully');
      }
    } catch (e) {
      _showErrorSnackbar('Failed to update tag');
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _showErrorSnackbar(String message) {
    Get.snackbar(
      'Error',
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Get.theme.colorScheme.error,
      colorText: Get.theme.colorScheme.onError,
    );
  }

  void _showSuccessSnackbar(String message) {
    Get.snackbar(
      'Success',
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Get.theme.colorScheme.primary,
      colorText: Get.theme.colorScheme.onPrimary,
    );
  }

  void _showTagSelectionDropdown() {
    if (_availableTags.isEmpty) return;

    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
          border: Border.all(
            color: Theme.of(context).colorScheme.outline.withValues(alpha: 0.2),
          ),
        ),
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Select Tag',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: Theme.of(context).colorScheme.onSurface,
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: 16),
            ListView.builder(
              shrinkWrap: true,
              itemCount: _availableTags.length,
              itemBuilder: (context, index) {
                final tag = _availableTags[index];
                final isSelected = _selectedTagId == tag.id;

                return ListTile(
                  title: Text(
                    tag.name,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: Theme.of(context).colorScheme.onSurface,
                          fontWeight:
                              isSelected ? FontWeight.w600 : FontWeight.normal,
                        ),
                  ),
                  trailing: isSelected
                      ? Icon(
                          LucideIcons.check,
                          color: Theme.of(context).colorScheme.primary,
                        )
                      : null,
                  onTap: () {
                    setState(() {
                      _selectedTagId = tag.id;
                      _selectedTagName = tag.name;
                    });
                    Get.back();
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(_TagModalConstants.borderRadius),
        border: Border.all(
          color: colorScheme.outline.withValues(alpha: 0.2),
        ),
      ),
      padding: const EdgeInsets.all(_TagModalConstants.padding),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Title
          Text(
            'Select Available Tag',
            style: theme.textTheme.headlineSmall?.copyWith(
              color: colorScheme.onSurface,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: _TagModalConstants.spacing),

          // Input Frame (Dropdown)
          GestureDetector(
            onTap: _isLoading ? null : _showTagSelectionDropdown,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                border: Border.all(color: colorScheme.outline),
                borderRadius:
                    BorderRadius.circular(_TagModalConstants.inputBorderRadius),
                color: colorScheme.surface,
              ),
              child: Row(
                children: [
                  // Left Content
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Text(
                        _selectedTagName.isEmpty
                            ? 'Tag Name'
                            : _selectedTagName,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: _selectedTagName.isEmpty
                              ? colorScheme.onSurface.withValues(alpha: 0.6)
                              : colorScheme.onSurface,
                          fontSize: _TagModalConstants.bodyFontSize,
                        ),
                      ),
                    ),
                  ),
                  // Chevron Icon
                  if (_isLoading)
                    SizedBox(
                      width: 24,
                      height: 24,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor:
                            AlwaysStoppedAnimation<Color>(colorScheme.primary),
                      ),
                    )
                  else
                    Icon(
                      LucideIcons.chevronDown,
                      color: colorScheme.onSurface.withValues(alpha: 0.6),
                      size: 24,
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: _TagModalConstants.spacing),

          // Action Buttons
          Column(
            children: [
              // Save Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _saveTag,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: colorScheme.primary,
                    foregroundColor: colorScheme.onPrimary,
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        _TagModalConstants.borderRadius,
                      ),
                    ),
                    elevation: 0,
                  ),
                  child: _isLoading
                      ? SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              colorScheme.onPrimary,
                            ),
                          ),
                        )
                      : Text(
                          'Save',
                          style: theme.textTheme.bodyLarge?.copyWith(
                            color: colorScheme.onPrimary,
                            fontWeight: FontWeight.w600,
                            fontSize: _TagModalConstants.buttonFontSize,
                          ),
                        ),
                ),
              ),
              const SizedBox(height: 4),

              // Cancel Button
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: _isLoading ? null : Get.back<void>,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: colorScheme.onSurface,
                    side: BorderSide(
                      color: colorScheme.outline,
                    ),
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        _TagModalConstants.borderRadius,
                      ),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    'Cancel',
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: colorScheme.onSurface,
                      fontWeight: FontWeight.w500,
                      fontSize: _TagModalConstants.buttonFontSize,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
