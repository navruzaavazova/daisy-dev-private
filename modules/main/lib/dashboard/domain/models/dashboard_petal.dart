/// The five petals of the flower, in the order they sit on the rim.
///
/// This enum is the identity the rest of the dashboard keys off. Before it, a
/// petal was addressed by its integer index into two separately maintained
/// lists (`DashboardCategory.all` and `DashboardScreen._petals`), which had to
/// be kept in the same order by hand. The index still exists at the widget
/// boundary because [PetalFlower] speaks integers, but it is converted once,
/// here, instead of being carried through the whole feature.
enum DashboardPetal {
  work,
  health,
  relax,
  family,
  finance;

  /// Order on the rim == declaration order == the index `PetalFlower` reports.
  static DashboardPetal fromIndex(int index) => values[index % values.length];

  /// The petals either side of this one on the rim.
  ///
  /// Rotation brings one of these to the top next, so they are pre-warmed
  /// while this petal is showing. Wraps, because the flower does.
  List<DashboardPetal> get neighbours {
    final count = values.length;
    return [
      values[(index - 1 + count) % count],
      values[(index + 1) % count],
    ];
  }
}
