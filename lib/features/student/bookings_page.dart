import 'package:campuslab/app/theme.dart';
import 'package:campuslab/data/mock_data.dart';
import 'package:campuslab/widgets/common.dart';
import 'package:flutter/material.dart';

enum BookingFilter {
  all('全部'),
  pending('待签到'),
  done('已完成'),
  cancelled('已取消');

  const BookingFilter(this.label);

  final String label;
}

class BookingsPage extends StatefulWidget {
  const BookingsPage({
    super.key,
    required this.onOpenScan,
    required this.onOpenInUse,
    required this.onOpenBooking,
  });

  final VoidCallback onOpenScan;
  final VoidCallback onOpenInUse;
  final ValueChanged<Lab> onOpenBooking;

  @override
  State<BookingsPage> createState() => _BookingsPageState();
}

class _BookingsPageState extends State<BookingsPage> {
  BookingFilter _filter = BookingFilter.all;

  List<Booking> get _visibleBookings {
    return bookings.where((booking) {
      return switch (_filter) {
        BookingFilter.all => true,
        BookingFilter.pending =>
          booking.status == BookingStatus.pending ||
              booking.status == BookingStatus.inUse ||
              booking.status == BookingStatus.reviewing,
        BookingFilter.done => booking.status == BookingStatus.done,
        BookingFilter.cancelled =>
          booking.status == BookingStatus.cancelled ||
              booking.status == BookingStatus.rejected,
      };
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Container(
            color: Colors.white,
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  '我的预约',
                  style: TextStyle(
                    color: AppColors.ink1,
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 16),
                _BookingTabs(
                  selected: _filter,
                  onSelected: (filter) => setState(() => _filter = filter),
                ),
              ],
            ),
          ),
          Expanded(
            child: _visibleBookings.isEmpty
                ? const _EmptyBookings()
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
                    itemCount: _visibleBookings.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final booking = _visibleBookings[index];
                      return BookingCard(
                        booking: booking,
                        onAction: () => _handleAction(context, booking),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  void _handleAction(BuildContext context, Booking booking) {
    switch (booking.status) {
      case BookingStatus.pending:
        widget.onOpenScan();
        return;
      case BookingStatus.inUse:
        widget.onOpenInUse();
        return;
      case BookingStatus.reviewing:
        _showCancelSheet(context);
        return;
      case BookingStatus.done:
      case BookingStatus.rejected:
      case BookingStatus.cancelled:
        widget.onOpenBooking(labs.first);
        return;
    }
  }

  void _showCancelSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  '取消预约',
                  style: TextStyle(
                    color: AppColors.ink1,
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  '确认取消该预约申请吗？取消后该时段将释放。',
                  style: TextStyle(color: AppColors.ink3, fontSize: 13),
                ),
                const SizedBox(height: 18),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: const Text('暂不取消'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: FilledButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                          showTodoSnack(context, '预约已取消');
                        },
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColors.danger,
                          foregroundColor: Colors.white,
                        ),
                        child: const Text('确认取消'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _BookingTabs extends StatelessWidget {
  const _BookingTabs({required this.selected, required this.onSelected});

  final BookingFilter selected;
  final ValueChanged<BookingFilter> onSelected;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: BookingFilter.values.map((filter) {
        final active = selected == filter;
        return Expanded(
          child: InkWell(
            onTap: () => onSelected(filter),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 140),
              padding: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: active ? AppColors.primary : Colors.transparent,
                    width: 2,
                  ),
                ),
              ),
              alignment: Alignment.center,
              child: Text(
                filter.label,
                style: TextStyle(
                  color: active ? AppColors.primary : AppColors.ink4,
                  fontSize: 14,
                  fontWeight: active ? FontWeight.w800 : FontWeight.w600,
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}

class BookingCard extends StatelessWidget {
  const BookingCard({super.key, required this.booking, required this.onAction});

  final Booking booking;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) {
    final isMuted =
        booking.status == BookingStatus.cancelled ||
        booking.status == BookingStatus.rejected;
    return SoftCard(
      opacity: isMuted ? 0.72 : 1,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  booking.labName,
                  style: const TextStyle(
                    color: AppColors.ink1,
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              StatusChip.booking(booking.status),
            ],
          ),
          const SizedBox(height: 12),
          _MetaLine(icon: Icons.calendar_today_rounded, text: booking.date),
          const SizedBox(height: 5),
          _MetaLine(icon: Icons.schedule_rounded, text: booking.time),
          const SizedBox(height: 15),
          Row(
            children: [
              Expanded(
                child: Text(
                  booking.note,
                  style: TextStyle(
                    color: _noteColor(booking.status),
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              _ActionButton(booking: booking, onPressed: onAction),
            ],
          ),
        ],
      ),
    );
  }

  Color _noteColor(BookingStatus status) {
    return switch (status) {
      BookingStatus.pending => AppColors.warning,
      BookingStatus.inUse => AppColors.success,
      BookingStatus.reviewing => AppColors.ink3,
      BookingStatus.done => AppColors.ink3,
      BookingStatus.rejected => AppColors.danger,
      BookingStatus.cancelled => AppColors.ink3,
    };
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({required this.booking, required this.onPressed});

  final Booking booking;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final color = switch (booking.status) {
      BookingStatus.pending => AppColors.primary,
      BookingStatus.inUse => AppColors.success,
      BookingStatus.reviewing => const Color(0xFFF1F5F9),
      BookingStatus.done => AppColors.primary,
      BookingStatus.rejected => AppColors.primary,
      BookingStatus.cancelled => const Color(0xFFF1F5F9),
    };
    final textColor =
        booking.status == BookingStatus.reviewing ||
            booking.status == BookingStatus.cancelled
        ? AppColors.ink3
        : Colors.white;

    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        backgroundColor: color,
        foregroundColor: textColor,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
        minimumSize: Size.zero,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        textStyle: const TextStyle(fontSize: 10, fontWeight: FontWeight.w800),
      ),
      child: Text(booking.action),
    );
  }
}

class _MetaLine extends StatelessWidget {
  const _MetaLine({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 13, color: AppColors.ink4),
        const SizedBox(width: 5),
        Text(text, style: const TextStyle(color: AppColors.ink3, fontSize: 10)),
      ],
    );
  }
}

class _EmptyBookings extends StatelessWidget {
  const _EmptyBookings();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.event_busy_rounded, size: 52, color: AppColors.ink4),
          SizedBox(height: 10),
          Text('暂无预约记录', style: TextStyle(color: AppColors.ink3)),
        ],
      ),
    );
  }
}
