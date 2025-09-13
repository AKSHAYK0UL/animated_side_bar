import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

///ignore: must_be_immutable
class SideBarAnimated extends StatefulWidget {
  final ValueChanged<int>? onTap;
  Color sideBarColor;
  Duration sideBarAnimationDuration;
  Duration floatingAnimationDuration;
  Color animatedContainerColor;
  Color selectedIconColor;
  Color unselectedIconColor;
  Color dividerColor;
  Color hoverColor;
  Color splashColor;
  Color highlightColor;
  Color unSelectedTextColor;
  double widthSwitch;
  double borderRadius;
  double sideBarWidth;
  double sideBarSmallWidth;
  String mainLogoImage;
  List<SideBarItem> sidebarItems;
  bool settingsDivider;
  Curve curve;
  TextStyle textStyle;

  SideBarAnimated({
    super.key,
    this.sideBarColor = const Color(0xff1D1D1D),
    this.animatedContainerColor = const Color(0xff323232),
    this.unSelectedTextColor = const Color(0xffA0A5A9),
    this.selectedIconColor = Colors.white,
    this.unselectedIconColor = const Color(0xffA0A5A9),
    this.hoverColor = Colors.black38,
    this.splashColor = Colors.black87,
    this.highlightColor = Colors.black,
    this.borderRadius = 20,
    this.sideBarWidth = 260,
    this.sideBarSmallWidth = 84,
    this.settingsDivider = true,
    this.curve = Curves.easeOut,
    this.sideBarAnimationDuration = const Duration(milliseconds: 700),
    this.floatingAnimationDuration = const Duration(milliseconds: 500),
    this.dividerColor = const Color(0xff929292),
    this.textStyle = const TextStyle(
      fontFamily: "SFPro",
      fontSize: 16,
      color: Colors.white,
    ),
    required this.mainLogoImage,
    required this.sidebarItems,
    required this.widthSwitch,
    required this.onTap,
  });

  @override
  State<SideBarAnimated> createState() => _SideBarAnimatedState();
}

class _SideBarAnimatedState extends State<SideBarAnimated>
    with SingleTickerProviderStateMixin {
  late double _width;
  late double _height;
  late double sideBarItemHeight = 48;
  int _itemIndex = 0;
  bool _minimize = false;

  @override
  void initState() {
    if (widget.sidebarItems.isEmpty) {
      throw "Side bar Items Can't be empty";
    }
    super.initState();
  }

  /// Change selected index
  void moveToNewIndex(int index) {
    setState(() {
      _itemIndex = index;
    });
    widget.onTap?.call(index);
  }

  @override
  Widget build(BuildContext context) {
    _height = MediaQuery.sizeOf(context).height;
    _width = MediaQuery.sizeOf(context).width;

    return AnimatedContainer(
      curve: widget.curve,
      height: _height,
      margin: const EdgeInsets.all(20),
      width: _width >= widget.widthSwitch && !_minimize
          ? widget.sideBarWidth
          : widget.sideBarSmallWidth,
      decoration: BoxDecoration(
        color: widget.sideBarColor,
        borderRadius: BorderRadius.circular(widget.borderRadius),
      ),
      duration: widget.sideBarAnimationDuration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Logo
          Padding(
            padding: EdgeInsets.only(
              left: _width >= widget.widthSwitch && !_minimize ? 20 : 18,
              top: 24,
            ),
            child: Image.asset(widget.mainLogoImage, width: 48, height: 48),
          ),

          /// Sidebar Items
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.only(
                top: 40,
                left: _width >= widget.widthSwitch && !_minimize ? 20 : 18,
                right: _width >= widget.widthSwitch && !_minimize ? 20 : 18,
                bottom: 24,
              ),
              child: ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  bool isSelected = index == _itemIndex;
                  return sideBarItem(
                    textStyle: widget.textStyle,
                    unSelectedTextColor: widget.unSelectedTextColor,
                    widthSwitch: widget.widthSwitch,
                    minimize: _minimize,
                    height: sideBarItemHeight,
                    hoverColor: widget.hoverColor,
                    splashColor: widget.splashColor,
                    highlightColor: widget.highlightColor,
                    width: _width,
                    icon: isSelected
                        ? widget.sidebarItems[index].iconSelected
                        : (widget.sidebarItems[index].iconUnselected ??
                            widget.sidebarItems[index].iconSelected),
                    text: widget.sidebarItems[index].text,
                    isSelected: isSelected,
                    onTap: () => moveToNewIndex(index),
                  );
                },
                separatorBuilder: (context, index) {
                  if (index == widget.sidebarItems.length - 2 &&
                      widget.settingsDivider) {
                    return Divider(
                      height: 12,
                      thickness: 0.2,
                      color: widget.dividerColor,
                    );
                  } else {
                    return const SizedBox(height: 8);
                  }
                },
                itemCount: widget.sidebarItems.length,
              ),
            ),
          ),

          /// Collapse/Expand button
          if (_width >= widget.widthSwitch)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
              child: IconButton(
                hoverColor: Colors.black38,
                splashColor: Colors.black87,
                highlightColor: Colors.black,
                onPressed: () {
                  setState(() => _minimize = !_minimize);
                },
                icon: Icon(
                  _width >= widget.widthSwitch && _minimize
                      ? CupertinoIcons.arrow_right
                      : Icons.space_dashboard_outlined,
                  color: widget.selectedIconColor,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Sidebar item widget
Widget sideBarItem({
  required Widget icon,
  required String text,
  required double width,
  required double widthSwitch,
  required bool minimize,
  required double height,
  required Color hoverColor,
  required Color splashColor,
  required Color highlightColor,
  required Color unSelectedTextColor,
  required TextStyle textStyle,
  required Function() onTap,
  required bool isSelected,
}) {
  return Material(
    color: Colors.transparent,
    borderRadius: BorderRadius.circular(12),
    clipBehavior: Clip.antiAliasWithSaveLayer,
    child: InkWell(
      onTap: onTap,
      hoverColor: hoverColor,
      splashColor: splashColor,
      highlightColor: highlightColor,
      child: Container(
        height: height,
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xff323232) : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            icon,
            if (width >= widthSwitch && !minimize)
              Padding(
                padding: const EdgeInsets.only(left: 12.0),
                child: Text(
                  text,
                  overflow: TextOverflow.clip,
                  style: textStyle.copyWith(
                    color: isSelected ? Colors.white : unSelectedTextColor,
                  ),
                  textAlign: TextAlign.left,
                ),
              ),
          ],
        ),
      ),
    ),
  );
}

/// Sidebar model
class SideBarItem {
  final Widget iconSelected;
  final Widget? iconUnselected;
  final String text;

  SideBarItem({
    required this.iconSelected,
    this.iconUnselected,
    required this.text,
  });
}
