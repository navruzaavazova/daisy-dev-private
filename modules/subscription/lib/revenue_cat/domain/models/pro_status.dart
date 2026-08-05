/// Уровень доступа пользователя.
///
/// Триал — отдельное состояние, а не разновидность [pro]: доступ тот же, но
/// UI показывает срок, а по его истечении — призыв оплатить.
enum PlanTier { free, trial, pro }

/// Полный статус подписки. Заменяет прежний `bool isPro`: одного флага не
/// хватает, чтобы показать «осталось 5 дней триала» и отличить «триал был и
/// сгорел» от «никогда не платил».
class ProStatus {
  const ProStatus({
    this.tier = PlanTier.free,
    this.expiresAt,
    this.willRenew = false,
    this.trialExpired = false,
    this.hadAccess = false,
    this.billingIssue = false,
  });

  static const ProStatus free = ProStatus();

  final PlanTier tier;

  /// Окончание триала или дата следующего списания. null — бессрочный доступ
  /// либо подписки никогда не было.
  final DateTime? expiresAt;

  /// Продлится автоматически по окончании текущего периода (после триала —
  /// спишут деньги).
  final bool willRenew;

  /// Триал был и закончился без оплаты. Актуально только при [PlanTier.free].
  final bool trialExpired;

  /// Доступ когда-то был — триал или платная подписка — и сейчас его нет.
  /// Отличает «отвалившегося» от того, кто вообще ни разу не подписывался.
  final bool hadAccess;

  /// Apple не смогла списать деньги. Доступ ещё есть (grace period), но если
  /// пользователь не поправит способ оплаты — подписка оборвётся.
  final bool billingIssue;

  bool get isPro => tier != PlanTier.free;

  bool get isTrial => tier == PlanTier.trial;

  /// Дней до [expiresAt], считается на лету — хранить нельзя, протухнет к
  /// следующему дню. Округление вверх: пока остаток больше нуля, показываем
  /// минимум «1», а не «0».
  int? get daysLeft {
    final expiresAt = this.expiresAt;
    if (expiresAt == null) return null;
    final hours = expiresAt.difference(DateTime.now()).inHours;
    if (hours <= 0) return 0;
    return (hours / 24).ceil();
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ProStatus &&
          other.tier == tier &&
          other.expiresAt == expiresAt &&
          other.willRenew == willRenew &&
          other.trialExpired == trialExpired &&
          other.hadAccess == hadAccess &&
          other.billingIssue == billingIssue;

  @override
  int get hashCode => Object.hash(tier, expiresAt, willRenew, trialExpired, hadAccess, billingIssue);

  @override
  String toString() => 'ProStatus(tier: $tier, expiresAt: $expiresAt, '
      'willRenew: $willRenew, trialExpired: $trialExpired, '
      'hadAccess: $hadAccess, billingIssue: $billingIssue)';
}
