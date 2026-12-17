import 'package:dorm_app/core/base/base_view_model.dart';
import 'package:dorm_app/core/security/field_cipher.dart';
import 'package:dorm_app/features/booking/data/datasources/booking_remote_datasource.dart';
import 'package:dorm_app/features/chat/data/datasources/chat_remote_datasource.dart';

class BookingListViewModel extends BaseViewModel {
  BookingListViewModel({
    required this.dormitoryId,
    required this.ownerId,
    BookingRemoteDataSource? bookingDataSource,
    ChatRemoteDataSource? chatDataSource,
  })  : _bookingDataSource = bookingDataSource ?? BookingRemoteDataSource(),
        _chatDataSource = chatDataSource ?? ChatRemoteDataSource();

  final String dormitoryId;
  final String ownerId;
  final BookingRemoteDataSource _bookingDataSource;
  final ChatRemoteDataSource _chatDataSource;

  List<Map<String, dynamic>> _bookings = const [];
  List<Map<String, dynamic>> get bookings => _bookings;

  @override
  Future<void> onInit() async {
    subscribe(_bookingDataSource.watchBookedUsers(dormitoryId),
        (bookings) => _bookings = bookings);
  }

  String? phoneOf(Map<String, dynamic> booking) => FieldCipher.instance
      .decrypt(booking['numphone'], field: EncryptedFields.phone);

  Future<void> confirmBooking(String userId) => runBusy(() => _bookingDataSource
      .confirmBooking(dormitoryId: dormitoryId, userId: userId));

  Future<void> rejectBooking(String userId) => runBusy(() =>
      _bookingDataSource.rejectBooking(dormitoryId: dormitoryId, userId: userId));

  Future<String> findChatRoomId(String userId) =>
      _chatDataSource.findChatRoomId(userId: userId, dormitoryId: dormitoryId);
}
