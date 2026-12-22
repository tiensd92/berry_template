import '../../berry_template.dart';
import 'package:material_ui/material_ui.dart';

import '../resources/resources.dart';

class BerryMainLayout extends StatefulWidget {
  final Widget sideBar;
  final Widget body;
  final Widget? logo;
  final Widget? breadCrumb;
  final double minWidthToShowRight;

  const BerryMainLayout({
    super.key,
    required this.sideBar,
    required this.body,
    this.logo,
    this.breadCrumb,
    this.minWidthToShowRight = 900,
  });

  @override
  State<BerryMainLayout> createState() => _BerryMainLayoutState();
}

class _BerryMainLayoutState extends State<BerryMainLayout> {
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final showRight =
        MediaQuery.sizeOf(context).width >= widget.minWidthToShowRight;
    final colors = context.colors;

    return SelectionArea(
      child: Scrollbar(
        controller: _scrollController,
        child: Scaffold(
          endDrawer: showRight
              ? null
              : SizedBox(
                  width: MediaQuery.sizeOf(context).width * 0.7,
                  child: widget.sideBar,
                ),
          appBar: AppBar(
            leading: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 20),
                  child: widget.logo ?? SizedBox.shrink(),
                ),
              ],
            ),
            actions: [
              Visibility(
                visible: !showRight,
                child: Builder(
                  builder: (context) {
                    return Padding(
                      padding: const EdgeInsets.all(16),
                      child: IconButton(
                        iconSize: 16,
                        style: IconButton.styleFrom(
                          padding: EdgeInsets.all(8),
                          backgroundColor: colors?.secondry50,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        onPressed: () {
                          Scaffold.of(context).openEndDrawer();
                        },
                        icon: Assets.icons.navigation.svg(),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
          body: showRight
              ? Row(
                  children: [
                    SizedBox(width: 244, child: widget.sideBar),
                    Expanded(child: _buildBody(context, _scrollController)),
                  ],
                )
              : _buildBody(context, _scrollController),
        ),
      ),
    );
  }

  Widget _buildBody(BuildContext context, ScrollController? scrollController) {
    return Container(
      color: context.colors?.bgFrameBG,
      child: Container(
        alignment: Alignment.topCenter,
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: context.colors?.bgBackground,
          borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
        ),
        child: ScrollConfiguration(
          behavior: ScrollConfiguration.of(context).copyWith(scrollbars: false),
          child: SingleChildScrollView(
            controller: scrollController,
            child: Column(
              spacing: 16,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [?widget.breadCrumb, widget.body],
            ),
          ),
        ),
      ),
    );
  }
}
