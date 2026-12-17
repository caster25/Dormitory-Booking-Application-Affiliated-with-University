import 'package:dorm_app/core/base/base_view_model.dart';
import 'package:dorm_app/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:dorm_app/features/booking/data/datasources/booking_remote_datasource.dart';
import 'package:dorm_app/features/chat/data/datasources/chat_remote_datasource.dart';

class TenantListViewModel extends BaseViewModel {
  TenantListViewModel({
    required this.dormitoryId,
    BookingRemoteDataSource? bookingDataSource,
    ChatRemoteDataSource? chatDataSource,
    AuthService? authService,
  })  : _bookingDataSource = bookingDataSource ?? BookingRemoteDataSource(),
        _chatDataSource = chatDataSource ?? ChatRemoteDataSource(),
        _authService = authService ?? AuthService();

  final String dormitoryId;
  final BookingRemoteDataSource _bookingDataSource;
  final ChatRemoteDataSource _chatDataSource;
  final AuthService _authService;

  List<Map<String, dynamic>> _tenants = const [];
  List<Map<String, dynamic>> get tenants => _tenants;

  @override
  Future<void> onInit() async {
    subscribe(_bookingDataSource.watchTenants(dormitoryId),
        (tenants) => _tenants = tenants);
  }

  static String? avatarUrl(Map<String, dynamic> tenant) {
    final url = tenant['profilePictureURL'];
    return url is String && url.isNotEmpty ? url : null;
  }

  Future<bool> removeTenant(String tenantId, {required String password}) {
    return runBusy(() async {
      if (!await _authService.reauthenticate(password)) return false;
      await _bookingDataSource.removeTenant(
          dormitoryId: dormitoryId, tenantId: tenantId);
      return true;
    });
  }

  Future<String> findChatRoomId(String userId) =>
      _chatDataSource.findChatRoomId(userId: userId, dormitoryId: dormitoryId);
}
