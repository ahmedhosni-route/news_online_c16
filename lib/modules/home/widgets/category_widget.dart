import 'package:flutter/material.dart';
import 'package:news_online_c16/core/constant/category_data.dart';

import '../../../core/theme/app_colors.dart';

class CategoryWidget extends StatefulWidget {
  final CategoryData category;
  final bool isLeft;
  final Function(CategoryData value) onNavigate;
  const CategoryWidget(
      {super.key, required this.category, required this.isLeft,required this.onNavigate});

  @override
  State<CategoryWidget> createState() => _CategoryWidgetState();
}

class _CategoryWidgetState extends State<CategoryWidget> {
  Offset offset = const Offset(0, 0);
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200,
      margin: const EdgeInsets.all(8),
      decoration: BoxDecoration(
          color: AppColors.white, borderRadius: BorderRadius.circular(16)),
      child: Row(
        textDirection: widget.isLeft ? TextDirection.ltr : TextDirection.rtl,
        children: [
          ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(widget.category.image)),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text(
                  widget.category.name,
                  style: const TextStyle(
                      fontSize: 26, fontWeight: FontWeight.bold),
                ),
                GestureDetector(
                  onHorizontalDragUpdate: (details) {
                    if (widget.isLeft) {
                      if (offset.dx > 0) {
                        offset = const Offset(0, 0);
                        setState(() {});
                        return;
                      }
                      if (offset.dx >= -70) {
                        offset += details.delta;
                      } else {
                        offset = const Offset(-70, 0);
                      }
                    } else {
                      if (offset.dx < 0) {
                        offset = const Offset(0, 0);
                        setState(() {});
                        return;
                      }
                      if (offset.dx <= 70) {
                        offset += details.delta;
                      } else {
                        offset = const Offset(70, 0);
                      }
                    }
                    setState(() {});
                  },
                  onHorizontalDragEnd: (details) {
                    offset = const Offset(0, 0);
                    widget.onNavigate(widget.category);
                    setState(() {});
                  },
                  child: Container(
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(360),
                        color: AppColors.black.withOpacity(0.4)),
                    child: Row(
                      textDirection:
                          widget.isLeft ? TextDirection.ltr : TextDirection.rtl,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Padding(
                          padding: EdgeInsets.all(8.0),
                          child: Text(
                            "View All",
                            style: TextStyle(color: AppColors.white),
                          ),
                        ),
                        const SizedBox(
                          width: 8,
                        ),
                        Transform.translate(
                          offset: offset,
                          child: CircleAvatar(
                            radius: 24,
                            backgroundColor: AppColors.black,
                            child: Icon(
                              widget.isLeft
                                  ? Icons.arrow_back_ios_new_rounded
                                  : Icons.arrow_forward_ios_rounded,
                              color: AppColors.white,
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
