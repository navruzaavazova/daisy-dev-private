/// Что человек выбрал в шите экспорта.
enum ExportAction {
  /// Системный диалог «Сохранить как»: SAF на Android, «Файлы» на iOS.
  download,

  /// Системный share sheet.
  share,
}
