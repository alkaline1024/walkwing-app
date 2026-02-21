import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class SearchableDropdownFormField<T> extends StatefulWidget {
  const SearchableDropdownFormField({
    required this.items,
    required this.itemLabelBuilder,
    this.value,
    this.hintText,
    this.searchHintText,
    this.title,
    this.onChanged,
    this.filterFn,
    this.enabled = true,
    this.decoration,
    this.prefixIcon,
    this.showClearButton = true,
    this.noResultsText,
    super.key,
  });

  final List<T> items;
  final T? value;
  final String Function(T item) itemLabelBuilder;
  final ValueChanged<T?>? onChanged;
  final bool Function(T item, String query)? filterFn;
  final bool enabled;
  final InputDecoration? decoration;
  final Widget? prefixIcon;
  final bool showClearButton;
  final String? hintText;
  final String? searchHintText;
  final String? title;
  final String? noResultsText;

  @override
  State<SearchableDropdownFormField<T>> createState() =>
      _SearchableDropdownFormFieldState<T>();
}

class _SearchableDropdownFormFieldState<T>
    extends State<SearchableDropdownFormField<T>> {
  Future<void> _openPicker() async {
    if (!widget.enabled) {
      return;
    }

    final selected = await showModalBottomSheet<T>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (context) {
        final theme = Theme.of(context);
        final searchController = TextEditingController();

        return StatefulBuilder(
          builder: (context, setModalState) {
            final query = searchController.text.trim().toLowerCase();
            final filteredItems = widget.items.where((item) {
              if (query.isEmpty) {
                return true;
              }
              if (widget.filterFn != null) {
                return widget.filterFn!(item, query);
              }
              return widget
                  .itemLabelBuilder(item)
                  .toLowerCase()
                  .contains(query);
            }).toList();

            return SizedBox(
              height: MediaQuery.of(context).size.height * 0.75,
              child: Column(
                children: [
                  if ((widget.title ?? '').isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              widget.title!,
                              style: theme.textTheme.titleMedium,
                            ),
                          ),
                        ],
                      ),
                    ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                    child: TextField(
                      controller: searchController,
                      onChanged: (_) => setModalState(() {}),
                      autofocus: true,
                      decoration: InputDecoration(
                        hintText: widget.searchHintText ?? 'Search',
                        prefixIcon: const Icon(LucideIcons.search),
                        suffixIcon: searchController.text.isNotEmpty
                            ? IconButton(
                                onPressed: () {
                                  searchController.clear();
                                  setModalState(() {});
                                },
                                icon: const Icon(LucideIcons.x),
                              )
                            : null,
                      ),
                    ),
                  ),
                  Expanded(
                    child: filteredItems.isEmpty
                        ? Center(
                            child: Text(
                              widget.noResultsText ?? 'No results found',
                              style: theme.textTheme.bodyMedium,
                            ),
                          )
                        : ListView.separated(
                            itemCount: filteredItems.length,
                            separatorBuilder: (_, __) => Divider(
                              height: 1,
                              color: Colors.white.withOpacity(0.25),
                            ),
                            itemBuilder: (context, index) {
                              final item = filteredItems[index];
                              final label = widget.itemLabelBuilder(item);
                              final isSelected = item == widget.value;

                              return ListTile(
                                title: Text(label),
                                trailing: isSelected
                                    ? Icon(
                                        LucideIcons.check,
                                        size: 18,
                                        color: theme.colorScheme.primary,
                                      )
                                    : null,
                                onTap: () => Navigator.of(context).pop(item),
                              );
                            },
                          ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );

    if (!mounted) {
      return;
    }

    if (selected != null) {
      widget.onChanged?.call(selected);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final effectiveDecoration =
        (widget.decoration ?? const InputDecoration()).copyWith(
      enabled: widget.enabled,
      prefixIcon: widget.prefixIcon,
      suffixIcon: widget.showClearButton &&
              widget.value != null &&
              widget.enabled &&
              widget.onChanged != null
          ? GestureDetector(
              onTap: () => widget.onChanged?.call(null),
              child: Container(
                margin: const EdgeInsets.only(right: 8),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: theme.colorScheme.primary.withAlpha(50),
                ),
                child: Icon(
                  LucideIcons.x,
                  color: theme.colorScheme.primary,
                  size: 18,
                ),
              ),
            )
          : (widget.decoration?.suffixIcon ??
              const Icon(LucideIcons.chevronDown, size: 18)),
    );

    final displayText = widget.value == null
        ? (widget.hintText ?? '')
        : widget.itemLabelBuilder(widget.value as T);

    final textStyle = widget.value == null
        ? theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          )
        : theme.textTheme.bodyMedium;

    return InkWell(
      borderRadius:
          (effectiveDecoration.border as OutlineInputBorder?)?.borderRadius ??
              BorderRadius.circular(12),
      onTap: widget.enabled ? _openPicker : null,
      child: InputDecorator(
        decoration: effectiveDecoration,
        isEmpty: widget.value == null,
        child: Text(
          displayText,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: textStyle,
        ),
      ),
    );
  }
}
