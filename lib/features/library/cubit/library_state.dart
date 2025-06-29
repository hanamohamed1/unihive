import 'package:equatable/equatable.dart';

abstract class LibraryState extends Equatable {
  const LibraryState();

  @override
  List<Object?> get props => [];
}

class LibraryInitial extends LibraryState {}

class LibraryLoading extends LibraryState {}

class BooksLoaded extends LibraryState {
  final List<Map<String, dynamic>> books;
  final String category;

  const BooksLoaded({required this.books, required this.category});

  @override
  List<Object?> get props => [books, category];
}

class BookDetailsLoaded extends LibraryState {
  final Map<String, dynamic> bookDetails;

  const BookDetailsLoaded({required this.bookDetails});

  @override
  List<Object?> get props => [bookDetails];
}

class ExamsLoaded extends LibraryState {
  final List<Map<String, dynamic>> exams;
  final String subject;

  const ExamsLoaded({required this.exams, required this.subject});

  @override
  List<Object?> get props => [exams, subject];
}

class MaterialsLoaded extends LibraryState {
  final List<Map<String, dynamic>> materials;
  final String subject;

  const MaterialsLoaded({required this.materials, required this.subject});

  @override
  List<Object?> get props => [materials, subject];
}

class BookDownloaded extends LibraryState {
  final String bookTitle;
  final String filePath;

  const BookDownloaded({required this.bookTitle, required this.filePath});

  @override
  List<Object?> get props => [bookTitle, filePath];
}

class ExamDownloaded extends LibraryState {
  final String examTitle;
  final String filePath;

  const ExamDownloaded({required this.examTitle, required this.filePath});

  @override
  List<Object?> get props => [examTitle, filePath];
}

class MaterialDownloaded extends LibraryState {
  final String materialTitle;
  final String filePath;

  const MaterialDownloaded({
    required this.materialTitle,
    required this.filePath,
  });

  @override
  List<Object?> get props => [materialTitle, filePath];
}

class LibraryError extends LibraryState {
  final String message;

  const LibraryError(this.message);

  @override
  List<Object?> get props => [message];
}

class SearchResultsLoaded extends LibraryState {
  final List<Map<String, dynamic>> results;
  final String query;

  const SearchResultsLoaded({required this.results, required this.query});

  @override
  List<Object?> get props => [results, query];
}

class FavoritesLoaded extends LibraryState {
  final List<Map<String, dynamic>> favorites;

  const FavoritesLoaded({required this.favorites});

  @override
  List<Object?> get props => [favorites];
}

class ItemAddedToFavorites extends LibraryState {
  final String itemTitle;
  final String itemType;

  const ItemAddedToFavorites({required this.itemTitle, required this.itemType});

  @override
  List<Object?> get props => [itemTitle, itemType];
}

class ItemRemovedFromFavorites extends LibraryState {
  final String itemTitle;
  final String itemType;

  const ItemRemovedFromFavorites({
    required this.itemTitle,
    required this.itemType,
  });

  @override
  List<Object?> get props => [itemTitle, itemType];
}

