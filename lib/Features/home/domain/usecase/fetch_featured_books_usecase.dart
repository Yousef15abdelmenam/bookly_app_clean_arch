import 'package:bookly/Features/home/domain/entities/book_entity.dart';
import 'package:bookly/Features/home/domain/repos/home_repo.dart';
import 'package:bookly/core/errors/failure.dart';
import 'package:bookly/core/use_cases/use_case.dart';
import 'package:dartz/dartz.dart';

class FetchFeaturedBooksUsecase {
  final HomeRepo homeRepo;
  FetchFeaturedBooksUsecase(this.homeRepo);

  Future<Either<Failure, List<BookEntity>>> call([Noparam? param] ) async{
    //chech permission
    return await homeRepo.fetchFeaturedBooks();
  }
}
