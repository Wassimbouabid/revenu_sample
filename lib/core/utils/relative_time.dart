String relativeTime(DateTime date, {DateTime? reference}) {
  final now = reference ?? DateTime.now();
  final diff = now.difference(date);

  if (diff.inMinutes < 1) return 'À l’instant';
  if (diff.inMinutes < 60) return 'il y a ${diff.inMinutes} min';
  if (diff.inHours < 24) return 'il y a ${diff.inHours} h';
  if (diff.inDays == 1) return 'Hier';
  return 'il y a ${diff.inDays} j';
}
