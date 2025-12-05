import 'dart:async';
import 'package:flutter/material.dart';
import 'package:ukl_dart/MODEL/model.dart';

class CarouselWidget extends StatefulWidget {
  final List<BookModel> books;
  CarouselWidget({required this.books});

  @override
  _CarouselWidgetState createState() => _CarouselWidgetState();
}

class _CarouselWidgetState extends State<CarouselWidget> {
  late PageController controller;
  int currentPage = 0;
  Timer? autoTimer;

  @override
  void initState() {
    super.initState();
    controller = PageController(viewportFraction: 0.9);

    autoTimer = Timer.periodic(Duration(seconds: 3), (_) {
      if (controller.hasClients) {
        currentPage++;

        if (currentPage >= widget.books.length) {
          currentPage = 0;
        }

        controller.animateToPage(
          currentPage,
          duration: Duration(milliseconds: 400),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  @override
  void dispose() {
    autoTimer?.cancel();
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final green = Color(0xFF0B3D2E);

    return SizedBox(
      height: 180,
      child: PageView.builder(
        controller: controller,
        itemCount: widget.books.length,
        itemBuilder: (context, i) {
          final b = widget.books[i];

          return Card(
            color: Color(0xFFE9C4A8),
            elevation: 3,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                ///gambar
                ClipRRect(
                  borderRadius:
                      BorderRadius.horizontal(left: Radius.circular(12)),
                  child: Image.asset(
                    b.posterPath,
                    width: 120,
                    fit: BoxFit.cover,
                  ),
                ),

                ///detail
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          b.title,
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                        SizedBox(height: 8),
                        Text(
                          b.overview,
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                        ),
                        SizedBox(height: 8),
                        Row(
                          children: [
                            Icon(Icons.star, size: 16, color: green),
                            SizedBox(width: 4),
                            Text(b.voteAverage.toString()),
                          ],
                        )
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
