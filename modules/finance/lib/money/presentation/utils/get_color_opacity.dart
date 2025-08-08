double getCategoryOpacity(String name) {
    final hash = name.hashCode.abs();
    return 0.45 + (hash % 50) / 100; // 0.45 ... 0.95
  }