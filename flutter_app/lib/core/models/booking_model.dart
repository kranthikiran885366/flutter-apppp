import 'package:event_hub/config/app_constants.dart';

class BookingModel {
  final String id;
  final String userId;
  final String eventId;
  final String eventTitle;
  final List<String> ticketIds;
  final int numberOfTickets;
  final double totalPrice;
  final double discountAmount;
  final double finalPrice;
  final String? couponCode;
  final BookingStatus status;
  final String paymentId;
  final String paymentMethod;
  final bool isPaid;
  final DateTime bookedAt;
  final DateTime? paidAt;
  final DateTime? cancelledAt;
  final String? cancellationReason;
  final String? notes;
  final List<String> seatNumbers;

  BookingModel({
    required this.id,
    required this.userId,
    required this.eventId,
    required this.eventTitle,
    required this.ticketIds,
    required this.numberOfTickets,
    required this.totalPrice,
    this.discountAmount = 0.0,
    required this.finalPrice,
    this.couponCode,
    this.status = BookingStatus.pending,
    this.paymentId = '',
    this.paymentMethod = 'card',
    this.isPaid = false,
    required this.bookedAt,
    this.paidAt,
    this.cancelledAt,
    this.cancellationReason,
    this.notes,
    this.seatNumbers = const [],
  });

  bool get isPending => status == BookingStatus.pending;
  bool get isConfirmed => status == BookingStatus.confirmed;
  bool get isCancelled => status == BookingStatus.cancelled;
  bool get isCompleted => status == BookingStatus.completed;

  BookingModel copyWith({
    String? id,
    String? userId,
    String? eventId,
    String? eventTitle,
    List<String>? ticketIds,
    int? numberOfTickets,
    double? totalPrice,
    double? discountAmount,
    double? finalPrice,
    String? couponCode,
    BookingStatus? status,
    String? paymentId,
    String? paymentMethod,
    bool? isPaid,
    DateTime? bookedAt,
    DateTime? paidAt,
    DateTime? cancelledAt,
    String? cancellationReason,
    String? notes,
    List<String>? seatNumbers,
  }) {
    return BookingModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      eventId: eventId ?? this.eventId,
      eventTitle: eventTitle ?? this.eventTitle,
      ticketIds: ticketIds ?? this.ticketIds,
      numberOfTickets: numberOfTickets ?? this.numberOfTickets,
      totalPrice: totalPrice ?? this.totalPrice,
      discountAmount: discountAmount ?? this.discountAmount,
      finalPrice: finalPrice ?? this.finalPrice,
      couponCode: couponCode ?? this.couponCode,
      status: status ?? this.status,
      paymentId: paymentId ?? this.paymentId,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      isPaid: isPaid ?? this.isPaid,
      bookedAt: bookedAt ?? this.bookedAt,
      paidAt: paidAt ?? this.paidAt,
      cancelledAt: cancelledAt ?? this.cancelledAt,
      cancellationReason: cancellationReason ?? this.cancellationReason,
      notes: notes ?? this.notes,
      seatNumbers: seatNumbers ?? this.seatNumbers,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'eventId': eventId,
      'eventTitle': eventTitle,
      'ticketIds': ticketIds,
      'numberOfTickets': numberOfTickets,
      'totalPrice': totalPrice,
      'discountAmount': discountAmount,
      'finalPrice': finalPrice,
      'couponCode': couponCode,
      'status': status.name,
      'paymentId': paymentId,
      'paymentMethod': paymentMethod,
      'isPaid': isPaid,
      'bookedAt': bookedAt.toIso8601String(),
      'paidAt': paidAt?.toIso8601String(),
      'cancelledAt': cancelledAt?.toIso8601String(),
      'cancellationReason': cancellationReason,
      'notes': notes,
      'seatNumbers': seatNumbers,
    };
  }

  factory BookingModel.fromMap(Map<String, dynamic> map) {
    return BookingModel(
      id: map['id'] ?? '',
      userId: map['userId'] ?? '',
      eventId: map['eventId'] ?? '',
      eventTitle: map['eventTitle'] ?? '',
      ticketIds: List<String>.from(map['ticketIds'] ?? []),
      numberOfTickets: map['numberOfTickets'] ?? 1,
      totalPrice: (map['totalPrice'] ?? 0.0).toDouble(),
      discountAmount: (map['discountAmount'] ?? 0.0).toDouble(),
      finalPrice: (map['finalPrice'] ?? 0.0).toDouble(),
      couponCode: map['couponCode'],
      status: _parseBookingStatus(map['status']),
      paymentId: map['paymentId'] ?? '',
      paymentMethod: map['paymentMethod'] ?? 'card',
      isPaid: map['isPaid'] ?? false,
      bookedAt: DateTime.parse(map['bookedAt'] ?? DateTime.now().toIso8601String()),
      paidAt: map['paidAt'] != null ? DateTime.parse(map['paidAt']) : null,
      cancelledAt: map['cancelledAt'] != null ? DateTime.parse(map['cancelledAt']) : null,
      cancellationReason: map['cancellationReason'],
      notes: map['notes'],
      seatNumbers: List<String>.from(map['seatNumbers'] ?? []),
    );
  }

  static BookingStatus _parseBookingStatus(String? value) {
    for (var status in BookingStatus.values) {
      if (status.name == value) return status;
    }
    return BookingStatus.pending;
  }

  @override
  String toString() => 'BookingModel(id: $id, eventId: $eventId, status: $status)';
}
