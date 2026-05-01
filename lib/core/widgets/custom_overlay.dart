import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hulul_employee/core/common/models/drop_down_item.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';

class CustomTimeDropdown extends StatefulWidget {
  const CustomTimeDropdown({
    super.key,
    required this.onChanged,
    required this.items,
    required this.child,
    this.selectedItem,
    this.dropdownWidth,
    this.initialSelectedItem,
    this.focusBackgroundColor,
    this.clearSelectionItem, // ✅ New optional "All" item
  });

  final void Function(DropdownItem) onChanged;
  final List<DropdownItem> items;
  final Widget child;
  final double? dropdownWidth;
  final DropdownItem? selectedItem;
  final DropdownItem? initialSelectedItem;
  final Color? focusBackgroundColor;
  final DropdownItem? clearSelectionItem; // ✅ Marks item as "no filter"

  @override
  _CustomTimeDropdownState createState() => _CustomTimeDropdownState();
}

class _CustomTimeDropdownState extends State<CustomTimeDropdown> {
  final LayerLink _layerLink = LayerLink();
  final GlobalKey _key = GlobalKey();
  OverlayEntry? _overlayEntry;

  DropdownItem? _selectedItem;
  bool _isOpen = false;

  @override
  void initState() {
    super.initState();
    _selectedItem = widget.initialSelectedItem;
  }

  void _showOverlay() {
    _overlayEntry = _createOverlayEntry();
    Overlay.of(context).insert(_overlayEntry!);
    setState(() {
      _isOpen = true;
    });
  }

  void _hideOverlay() {
    _overlayEntry?.remove();
    _overlayEntry = null;
    setState(() {
      _isOpen = false;
    });
  }
 OverlayEntry _createOverlayEntry() {
    RenderBox renderBox = _key.currentContext!.findRenderObject() as RenderBox;
    final size = renderBox.size;
    final offset = renderBox.localToGlobal(Offset.zero);

    return OverlayEntry(
      builder: (context) => Positioned(
        width: widget.dropdownWidth ?? size.width,
        left: offset.dx,
        top: offset.dy + size.height,
        child: CompositedTransformFollower(
          link: _layerLink,
          showWhenUnlinked: false,
          offset: Offset(0, size.height + 5),
          child: Material(
            elevation: 4,
            borderRadius: BorderRadius.circular(12.r),
            child: Container(
              constraints: BoxConstraints(
                maxWidth: widget.dropdownWidth ?? size.width,
              ),
              padding: EdgeInsets.all(10.r),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(15.r),
              ),
              child: SingleChildScrollView(
                child: Column(
                  children: widget.items.map((item) {
                    final isSelected = _selectedItem == item;
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedItem = item;
                        });
                        widget.onChanged(item);
                        _hideOverlay();
                      },
                      child: Container(
                        margin: EdgeInsets.symmetric(vertical: 4.h),
                        padding: EdgeInsets.symmetric(
                          vertical: 6.h,
                          horizontal: 6.w,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppColors.green
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                        child: Row(
                          children: [
                            if (item.icon != null)
                              SvgPicture.asset(item.icon!),
                            SizedBox(width: 10.w),
                            Text(
                              item.title,
                              style: AppTextStyles
                                  .fontCairo14DarkBlackMedium
                                  .copyWith(
                                    color: isSelected
                                        ? Colors.white
                                        : Colors.black,
                                  ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    return CompositedTransformTarget(
      link: _layerLink,
      child: GestureDetector(
        onTap: () {
          if (_overlayEntry == null) {
            _showOverlay();
          } else {
            _hideOverlay();
          }
        },
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              key: _key,
              padding: EdgeInsets.all(12.r),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color:   (_selectedItem != null &&
                (widget.clearSelectionItem == null ||
                    _selectedItem != widget.clearSelectionItem))
                    ? widget.focusBackgroundColor ?? AppColors.green
                    : AppColors.background,
              ),
              child: ColorFiltered(
                colorFilter: (_selectedItem != null &&
                (widget.clearSelectionItem == null ||
                    _selectedItem != widget.clearSelectionItem))
                    ? const ColorFilter.mode(Colors.white, BlendMode.srcIn)
                    : const ColorFilter.mode(Colors.transparent, BlendMode.dst),
                child: widget.child,
              ),
            ),

            // 🔴 Red dot: show only if selected item ≠ clearSelectionItem
            if (_selectedItem != null &&
                (widget.clearSelectionItem == null ||
                    _selectedItem != widget.clearSelectionItem))
              PositionedDirectional(
                top: -0,
                start: 0,
                child: Container(
                  width: 10.w,
                  height: 10.h,
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
