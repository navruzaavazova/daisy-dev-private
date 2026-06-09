/// A relationship group offered as a subcategory in the social/meet-up flow.
///
/// Only [name] (displayed) and [id] (carried to later steps) are needed — the
/// API's icon/color/counts are intentionally ignored here.
class SocialGroup {
  const SocialGroup({required this.id, required this.name});

  final int id;
  final String name;
}
