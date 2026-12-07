import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../core/app_theme.dart';

/// Pilihan jumlah baris per halaman.
const kPageSizes = [10, 25, 50, 100];

/// Jumlah halaman minimal 1 supaya tampilan kosong tetap valid.
int pageCount(int total, int size) => total == 0 ? 1 : (total + size - 1) ~/ size;

/// Potongan data untuk halaman [page] (mulai dari 1).
List<T> pageSlice<T>(List<T> all, int page, int size) {
  final start = math.min(math.max((page - 1) * size, 0), all.length);
  final end = math.min(start + size, all.length);
  return all.sublist(start, end);
}

/// Bar pagination di bawah tabel: info rentang data, pilihan baris per halaman,
/// dan navigasi halaman.
class PaginationBar extends StatelessWidget {
  final int total;
  final int page;
  final int pageSize;
  final ValueChanged<int> onPageChanged;
  final ValueChanged<int> onPageSizeChanged;

  const PaginationBar({
    super.key,
    required this.total,
    required this.page,
    required this.pageSize,
    required this.onPageChanged,
    required this.onPageSizeChanged,
  });

  List<int?> _pages(int cur, int last) {
    if (last <= 7) return [for (var i = 1; i <= last; i++) i];
    var from = math.max(2, cur - 1);
    var to = math.min(last - 1, cur + 1);
    if (cur <= 3) {
      from = 2;
      to = 4;
    }
    if (cur >= last - 2) {
      from = last - 3;
      to = last - 1;
    }
    return [
      1,
      if (from > 2) null,
      for (var i = from; i <= to; i++) i,
      if (to < last - 1) null,
      last,
    ];
  }

  @override
  Widget build(BuildContext context) {
    final last = pageCount(total, pageSize);
    final cur = math.min(math.max(page, 1), last);
    final start = total == 0 ? 0 : (cur - 1) * pageSize + 1;
    final end = math.min(cur * pageSize, total);

    final info = Wrap(
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 16,
      runSpacing: 8,
      children: [
        Text('Menampilkan $start–$end dari $total data',
            style: const TextStyle(fontSize: 13, color: AppTheme.muted)),
        Row(mainAxisSize: MainAxisSize.min, children: [
          const Text('Baris per halaman', style: TextStyle(fontSize: 13, color: AppTheme.muted)),
          const SizedBox(width: 8),
          Container(
            height: 34,
            padding: const EdgeInsets.symmetric(horizontal: 10),
            decoration: BoxDecoration(
              border: Border.all(color: AppTheme.border),
              borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<int>(
                value: pageSize,
                isDense: true,
                dropdownColor: AppTheme.surface,
                borderRadius: BorderRadius.circular(AppTheme.radiusControl),
                icon: const Icon(Icons.keyboard_arrow_down, size: 18, color: AppTheme.muted),
                style: const TextStyle(fontSize: 13, color: AppTheme.ink, fontWeight: FontWeight.w600),
                items: [for (final s in kPageSizes) DropdownMenuItem(value: s, child: Text('$s'))],
                onChanged: (v) {
                  if (v != null && v != pageSize) onPageSizeChanged(v);
                },
              ),
            ),
          ),
        ]),
      ],
    );

    final nav = Row(mainAxisSize: MainAxisSize.min, children: [
      _PageButton(
        icon: Icons.chevron_left,
        tooltip: 'Sebelumnya',
        onTap: cur > 1 ? () => onPageChanged(cur - 1) : null,
      ),
      for (final p in _pages(cur, last))
        p == null
            ? const SizedBox(
                width: 28,
                child: Center(child: Text('…', style: TextStyle(color: AppTheme.faint))),
              )
            : _PageButton(label: '$p', active: p == cur, onTap: p == cur ? null : () => onPageChanged(p)),
      _PageButton(
        icon: Icons.chevron_right,
        tooltip: 'Berikutnya',
        onTap: cur < last ? () => onPageChanged(cur + 1) : null,
      ),
    ]);

    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 16,
        runSpacing: 12,
        children: [info, nav],
      ),
    );
  }
}

class _PageButton extends StatelessWidget {
  final String? label;
  final IconData? icon;
  final String? tooltip;
  final bool active;
  final VoidCallback? onTap;

  const _PageButton({this.label, this.icon, this.tooltip, this.active = false, this.onTap});

  @override
  Widget build(BuildContext context) {
    final disabled = onTap == null && !active;
    final fg = active ? Colors.white : (disabled ? AppTheme.faint : AppTheme.body);
    final button = Padding(
      padding: const EdgeInsets.symmetric(horizontal: 2),
      child: Material(
        color: active ? AppTheme.primary : Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
          side: BorderSide(color: active ? AppTheme.primary : AppTheme.border),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: SizedBox(
            width: 34,
            height: 34,
            child: Center(
              child: icon != null
                  ? Icon(icon, size: 20, color: fg)
                  : Text(label!,
                      style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: fg)),
            ),
          ),
        ),
      ),
    );
    return tooltip == null ? button : Tooltip(message: tooltip!, child: button);
  }
}
