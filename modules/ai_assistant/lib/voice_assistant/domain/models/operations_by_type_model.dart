class OperationsByTypeModel {
  OperationsByTypeModel({
    required this.create,
    required this.update,
    required this.delete,
  });

  final int create;
  final int update;
  final int delete;
}
