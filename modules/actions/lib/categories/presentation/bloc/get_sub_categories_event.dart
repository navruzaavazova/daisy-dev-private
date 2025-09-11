part of 'get_sub_categories_bloc.dart';

@immutable
abstract class GetSubCategoriesEvent {
  const GetSubCategoriesEvent();
}

class SetGetSubCategoriesEvent extends GetSubCategoriesEvent {
  const SetGetSubCategoriesEvent();
}
