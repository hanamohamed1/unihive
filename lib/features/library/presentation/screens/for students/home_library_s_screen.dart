import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../cubit/library_cubit.dart';
import '../../../cubit/library_state.dart';
import 'package:unihive/features/library/presentation/screens/for%20students/book_details_s_screen.dart';
import 'package:unihive/features/library/presentation/widgets/book_card_student.dart';
import 'package:unihive/core/widgets/main_app_bar.dart';

class LibraryScreen extends StatefulWidget {
  const LibraryScreen({super.key});

  @override
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen> {
  @override
  void initState() {
    super.initState();
    // استدعاء تحميل الكتب من الكيوبت
    context.read<LibraryCubit>().loadBooks();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F6FA),
      body: Column(
        children: [
          MainAppBar(
            title: 'UniHive',
            onBackPressed: () {
              Navigator.pushNamedAndRemoveUntil(
                context,
                '/home',
                (route) => false,
              );
            },
          ),
          Expanded(
        child: SingleChildScrollView(
          child: Column(
            children: [
                  // Curved Gradient Header
              Stack(
                children: [
                      ClipPath(
                        clipper: TopCurveClipper(),
                        child: SizedBox(
                    width: double.infinity,
                    height: 200,
                          child: Stack(
                            children: [
                              Image.asset(
                      'assets/images/library.jpg',
                      fit: BoxFit.cover,
                      width: double.infinity,
                      height: double.infinity,
                    ),
                              Container(
                                width: double.infinity,
                                height: double.infinity,
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    colors: [
                                      Color(0xFF223A5E).withOpacity(0.7),
                                      Color(0xFF223A5E).withOpacity(0.3),
                                      Colors.transparent,
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                    ),
                  ),
                  const Positioned.fill(
                    child: Center(
                      child: Text(
                        "Library",
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          shadows: [
                            Shadow(
                              color: Colors.black26,
                              blurRadius: 6,
                              offset: Offset(0, 2),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              // Book Cards Grid
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                child: BlocBuilder<LibraryCubit, LibraryState>(
                  builder: (context, state) {
                    if (state is LibraryLoading) {
                          return const Center(
                              child: CircularProgressIndicator());
                    } else if (state is BooksLoaded) {
                      final books = state.books;
                      return GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              childAspectRatio: 1,
                              crossAxisSpacing: 16,
                              mainAxisSpacing: 16,
                            ),
                        itemCount: books.length,
                        itemBuilder: (context, index) {
                          final book = books[index];
                          return BookCard(
                            title: book['title']!,
                            imagePath: book['image']!,
                            onTap: () {
                              Navigator.push(
                                context,
                                    MaterialPageRoute(
                                      builder: (context) => BookDetailsScreen(
                                        title: book['title']!,
                                        imageUrl: book['image']!,
                                        bookTitle: book['title']!,
                                        bookUrl: book['url'] ?? '',
                                        examUrl: '',
                                        imagePath: book['image']!,
                                  ),
                                ),
                              );
                            },
                            onDownload: () {},
                          );
                        },
                      );
                    } else if (state is LibraryError) {
                      return Center(child: Text(state.message));
                    } else {
                      return const SizedBox.shrink();
                    }
                  },
                ),
              ),
              const SizedBox(height: 20), // Add some bottom padding
            ],
          ),
        ),
          ),
        ],
      ),
    );
  }
}

class TopCurveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    path.lineTo(0, size.height - 40);
    path.quadraticBezierTo(
      size.width / 2,
      size.height,
      size.width,
      size.height - 40,
    );
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
