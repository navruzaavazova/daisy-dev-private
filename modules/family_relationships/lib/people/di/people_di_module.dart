import 'package:common_base/common_base.dart';
import 'package:family_relationships/people/data/data_source/people_remote_data_source.dart';
import 'package:family_relationships/people/data/repository/people_repository_impl.dart';
import 'package:family_relationships/people/domain/repository/people_repository.dart';
import 'package:family_relationships/people/domain/use_case/add_member_use_case.dart';
import 'package:family_relationships/people/domain/use_case/get_people_use_case.dart';
import 'package:family_relationships/people/domain/use_case/get_person_detail_use_case.dart';
import 'package:family_relationships/people/domain/use_case/get_person_interactions_use_case.dart';
import 'package:family_relationships/people/presentation/bloc/create_person_bloc.dart';
import 'package:family_relationships/people/presentation/bloc/people_picker_bloc.dart';
import 'package:family_relationships/people/presentation/bloc/person_detail_bloc.dart';
import 'package:family_relationships/people/presentation/bloc/person_interactions_bloc.dart';
import 'package:network/network.dart';

class PeopleDiModule extends BaseDiModule {
  const PeopleDiModule();

  @override
  void initModule(GetIt getIt) {
    getIt.registerFactory<PeopleRemoteDataSource>(
      () => PeopleRemoteDataSource(apiService: getIt<ApiService>()),
    );

    getIt.registerFactory<PeopleRepository>(
      () => PeopleRepositoryImpl(
        remoteDataSource: getIt<PeopleRemoteDataSource>(),
      ),
    );

    getIt.registerFactory<AddMemberUseCase>(
      () => AddMemberUseCase(repository: getIt<PeopleRepository>()),
    );

    getIt.registerFactory<GetPeopleUseCase>(
      () => GetPeopleUseCase(repository: getIt<PeopleRepository>()),
    );

    getIt.registerFactory<GetPersonDetailUseCase>(
      () => GetPersonDetailUseCase(repository: getIt<PeopleRepository>()),
    );

    getIt.registerFactory<GetPersonInteractionsUseCase>(
      () => GetPersonInteractionsUseCase(repository: getIt<PeopleRepository>()),
    );

    getIt.registerFactory<CreatePersonBloc>(
      () => CreatePersonBloc(
        addMemberUseCase: getIt<AddMemberUseCase>(),
      ),
    );

    getIt.registerFactory<PeoplePickerBloc>(
      () => PeoplePickerBloc(
        getPeopleUseCase: getIt<GetPeopleUseCase>(),
      ),
    );

    getIt.registerFactory<PersonDetailBloc>(
      () => PersonDetailBloc(
        getPersonDetailUseCase: getIt<GetPersonDetailUseCase>(),
      ),
    );

    getIt.registerFactory<PersonInteractionsBloc>(
      () => PersonInteractionsBloc(
        getPersonInteractionsUseCase: getIt<GetPersonInteractionsUseCase>(),
      ),
    );
  }
}
