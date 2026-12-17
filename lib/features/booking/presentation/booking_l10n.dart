import 'package:dorm_app/core/l10n/l10n.dart';
import 'package:dorm_app/features/booking/data/datasources/booking_remote_datasource.dart';

extension BookingL10n on AppLocalizations {
  String bookingErrorMessage(BookingException e) => switch (e.reason) {
        BookingError.dormitoryNotFound => bookingErrorDormNotFound,
        BookingError.userNotInBookings => bookingErrorUserNotInBookings,
      };
}
