/// Perlu catat cuaca lagi? (belum pernah, atau lewat [remindMin] menit).
bool weatherStale(DateTime? lastLog, DateTime now, int remindMin) =>
    lastLog == null || now.difference(lastLog) > Duration(minutes: remindMin);
