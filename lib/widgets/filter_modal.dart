import 'package:flutter/material.dart';
import 'package:avatar_demo/core/theme/design_system.dart';
import 'package:avatar_demo/l10n/app_localizations.dart';
import 'package:avatar_demo/models/filter_type.dart';
import 'package:avatar_demo/utils/filter_utils.dart';

class FilterModal extends StatefulWidget {
  final String title;
  final FilterType filterType;
  final List<FilterOption> options;
  final Set<String> selectedValues;
  final Function(Set<String>) onSave;

  const FilterModal({
    super.key,
    required this.title,
    required this.filterType,
    required this.options,
    required this.selectedValues,
    required this.onSave,
  });

  @override
  State<FilterModal> createState() => _FilterModalState();
}

class _FilterModalState extends State<FilterModal> {
  late Set<String> _selectedValues;

  @override
  void initState() {
    super.initState();
    _selectedValues = Set.from(widget.selectedValues);
  }

  void _onSelectionChanged(String value, bool isSelected) {
    setState(() {
      if (isSelected) {
        _selectedValues.add(value);
      } else {
        _selectedValues.remove(value);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: AppSpacing.modalMargin,
      padding: AppSpacing.modalPadding,
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: AppRadius.modal,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(widget.title, style: AppTypography.modalTitle),
              Padding(
                padding: EdgeInsets.zero,
                child: SizedBox(
                  width: AppSpacing.closeButtonSize,
                  height: AppSpacing.closeButtonSize,
                  child: IconButton(
                    icon: const Icon(
                      Icons.close,
                      color: AppColors.textPrimary,
                      size: AppSpacing.closeButtonSize,
                    ),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.gapXxl),
          Flexible(
            child: ListView.builder(
              padding: EdgeInsets.zero,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: widget.options.length,
              itemBuilder: (context, index) {
                final option = widget.options[index];
                final isSelected = _selectedValues.contains(option.value);
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: AppSpacing.gapLg),
                  child: InkWell(
                    onTap: () {
                      _onSelectionChanged(option.value, !isSelected);
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: widget.filterType == FilterType.age &&
                                  option.label.contains(' / ')
                              ? Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      option.label.split(' / ')[0],
                                      style: AppTypography.bodyMedium,
                                    ),
                                    const SizedBox(height: AppSpacing.gapXs),
                                    Text(
                                      option.label.split(' / ')[1],
                                      style: AppTypography.bodySmall,
                                    ),
                                  ],
                                )
                              : Text(
                                  option.label,
                                  style: AppTypography.bodyMedium,
                                ),
                        ),
                        const SizedBox(width: AppSpacing.gapLg),
                        Padding(
                          padding: EdgeInsets.zero,
                          child: _CustomSquareCheckbox(
                            value: isSelected,
                            onChanged: (checked) {
                              _onSelectionChanged(option.value, checked);
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: AppSpacing.gapXxxl),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                widget.onSave(_selectedValues);
                Navigator.of(context).pop();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: AppColors.textOnDark,
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.xxxl),
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: AppRadius.primaryButton,
                ),
              ),
              child: Text(AppLocalizations.of(context)!.save, style: AppTypography.buttonPrimary),
            ),
          ),
        ],
      ),
    );
  }
}

class _CustomSquareCheckbox extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;

  const _CustomSquareCheckbox({
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onChanged(!value),
      child: Container(
        width: AppSpacing.checkboxSize,
        height: AppSpacing.checkboxSize,
        decoration: BoxDecoration(
          color: value ? AppColors.primary : AppColors.background,
          border: Border.all(
            color: value ? AppColors.primary : AppColors.divider,
            width: value ? 0 : 1.5,
          ),
          borderRadius: AppRadius.checkbox,
        ),
        child: value
            ? const Icon(
                Icons.check,
                weight: 700,
                color: AppColors.textOnDark,
                size: AppSpacing.checkboxIconSize,
              )
            : null,
      ),
    );
  }
}
