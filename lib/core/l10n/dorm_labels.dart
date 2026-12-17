import 'package:dorm_app/l10n/app_localizations.dart';

abstract final class DormValues {
  static const roomFan = 'ห้องพัดลม';
  static const roomAir = 'ห้องแอร์';
  static const roomTypes = [roomFan, roomAir];

  static const dormMale = 'หอชาย';
  static const dormFemale = 'หอหญิง';
  static const dormMixed = 'หอรวม';
  static const dormTypes = [dormMale, dormFemale, dormMixed];
}

String formatRating(num rating) =>
    rating % 1 == 0 ? rating.toStringAsFixed(0) : rating.toStringAsFixed(1);

extension DormLabels on AppLocalizations {
  String roomTypeName(Object? value) => switch (value) {
        DormValues.roomFan => roomTypeFan,
        DormValues.roomAir => roomTypeAir,
        null => commonNoData,
        _ => '$value',
      };

  String dormTypeName(Object? value) => switch (value) {
        DormValues.dormMale => dormTypeMale,
        DormValues.dormFemale => dormTypeFemale,
        DormValues.dormMixed => dormTypeMixed,
        null => commonNoData,
        _ => '$value',
      };

  String dormTitle(Map<String, dynamic> dorm) =>
      '${dorm['name']} (${dormTypeName(dorm['dormType'])} ${roomTypeName(dorm['roomType'])})';

  String ratingText(Object? rating) => rating is num && rating > 0
      ? ratingOutOf5(formatRating(rating))
      : noReviewsYet;
}
