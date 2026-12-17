import 'package:carousel_slider/carousel_slider.dart';
import 'package:dorm_app/core/base/base_page.dart';
import 'package:dorm_app/core/l10n/dorm_labels.dart';
import 'package:dorm_app/core/l10n/l10n.dart';
import 'package:dorm_app/core/widgets/app_bar_widget.dart';
import 'package:dorm_app/core/widgets/full_screen_image.dart';
import 'package:dorm_app/core/widgets/text_widget.dart';
import 'package:dorm_app/features/dormitory/presentation/viewmodels/dorm_detail_vm.dart';
import 'package:dorm_app/features/dormitory/presentation/widgets/rating_stars.dart';
import 'package:dorm_app/features/profile/data/datasources/user_remote_datasource.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class DormallDetailScreen extends BasePage<DormDetailViewModel> {
  const DormallDetailScreen({super.key, required this.dormId});

  final String dormId;

  @override
  DormDetailViewModel createViewModel(BuildContext context) =>
      DormDetailViewModel(dormId);

  @override
  Widget buildContent(BuildContext context, DormDetailViewModel vm) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: buildAppBar(title: l10n.dormDetailTitle, context: context),
      body: ViewStateBuilder(
        viewModel: vm,
        builder: (context) {
          final dormitory = vm.dormitory;
          if (dormitory == null) {
            return Center(child: Text(l10n.dormNotFound));
          }
          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _DormImages(
                    urls: List<String>.from(dormitory['imageUrl'] ?? const [])),
                Padding(
                  padding: const EdgeInsets.all(32),
                  child: _DormInfo(vm: vm, dormitory: dormitory),
                ),
                _DormMap(dormitory: dormitory),
                const SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.all(10),
                  child: Text(l10n.reviewsTitle,
                      style: const TextStyle(fontSize: 24)),
                ),
                for (final review in vm.reviews)
                  ListTile(
                    title: Text(vm.nameOf(review['userId']) ??
                        (vm.isNameLoaded(review['userId'])
                            ? l10n.anonymousUser
                            : l10n.loadingUsername)),
                    subtitle: Text(review['reviewText'] ?? ''),
                    trailing: RatingStars(rating: review['rating']),
                  ),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: vm.isBusy ? null : () => _book(context, vm),
        child: const Icon(Icons.book),
      ),
    );
  }

  Future<void> _book(BuildContext context, DormDetailViewModel vm) async {
    final l10n = context.l10n;
    final messenger = ScaffoldMessenger.of(context);
    void snack(String text) =>
        messenger.showSnackBar(SnackBar(content: Text(text)));

    final BookingEligibility eligibility;
    try {
      eligibility = await vm.checkEligibility();
    } catch (e) {
      debugPrint('checkEligibility: $e');
      snack(l10n.bookingError);
      return;
    }
    if (!context.mounted) return;

    switch (eligibility) {
      case BookingEligibility.notLoggedIn:
        snack(l10n.commonLoginRequired);
        return;
      case BookingEligibility.dormNotFound:
        snack(l10n.dormNotFound);
        return;
      case BookingEligibility.userNotFound:
        snack(l10n.userNotFound);
        return;
      case BookingEligibility.roomsFull:
        await _alert(context, l10n.bookingRoomsFullTitle,
            l10n.bookingRoomsFullMessage);
        return;
      case BookingEligibility.alreadyBooked:
        await _alert(context, l10n.commonNotice, l10n.bookingAlreadyBooked);
        return;
      case BookingEligibility.alreadyStaying:
        await _alert(context, l10n.commonNotice, l10n.bookingAlreadyStaying);
        return;
      case BookingEligibility.ok:
        break;
    }

    if (!context.mounted) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.bookingConfirmTitle),
        content: Text(l10n.bookingConfirmMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.commonCancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.commonConfirm),
          ),
        ],
      ),
    );
    if (confirmed != true) return;

    try {
      await vm.book();
    } on NoRoomsAvailableException {
      snack(l10n.bookingRoomJustFilled);
      return;
    } catch (e) {
      debugPrint('book: $e');
      snack(l10n.bookingError);
      return;
    }
    if (!context.mounted) return;
    await _alert(
        context, l10n.bookingSuccessTitle, l10n.bookingSuccessMessage);
  }

  Future<void> _alert(BuildContext context, String title, String message) {
    return showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(context.l10n.commonOk),
          ),
        ],
      ),
    );
  }
}

class _DormImages extends StatelessWidget {
  const _DormImages({required this.urls});

  final List<String> urls;

  @override
  Widget build(BuildContext context) {
    if (urls.isEmpty) {
      return SizedBox(
        height: 200,
        child: Center(child: Text(context.l10n.noImages)),
      );
    }
    if (urls.length == 1) {
      return Image.network(urls.first,
          height: 200, width: double.infinity, fit: BoxFit.cover);
    }
    return CarouselSlider(
      options: CarouselOptions(height: 200, autoPlay: true),
      items: [
        for (final url in urls)
          GestureDetector(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => FullScreenImage(imageUrl: url)),
            ),
            child: Container(
              width: MediaQuery.of(context).size.width,
              margin: const EdgeInsets.symmetric(horizontal: 5),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(url, fit: BoxFit.cover),
              ),
            ),
          ),
      ],
    );
  }
}

class _DormInfo extends StatelessWidget {
  const _DormInfo({required this.vm, required this.dormitory});

  final DormDetailViewModel vm;
  final Map<String, dynamic> dormitory;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final noData = l10n.commonNoData;
    String line(String label, Object? value) =>
        l10n.labelValue(label, value ?? noData);
    Widget text(String value, {bool big = false}) => TextWidget.buildText(
        text: value, fontSize: big ? 24 : null, isBold: big);
    const divider = Divider(height: 20, thickness: 2);
    const gap = SizedBox(height: 10);

    final equipment = dormitory['equipment'] as String? ?? '';
    final rooms = dormitory['availableRooms'];
    final total = dormitory['totalRooms'];
    final occupants = dormitory['occupants'];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        text(dormitory['name'] ?? l10n.commonNoName, big: true),
        gap,
        text(line(l10n.labelAvailableRooms,
            rooms == null ? null : l10n.unitRooms(rooms))),
        text(line(l10n.labelTotalRooms,
            total == null ? null : l10n.unitRooms(total))),
        divider,
        text(
            line(l10n.labelPrice,
                l10n.unitBahtPerTerm(context.formatNumber(dormitory['price']))),
            big: true),
        gap,
        text(line(l10n.labelDormType,
            l10n.dormTypeName(dormitory['dormType']))),
        gap,
        text(line(l10n.labelRoomType,
            l10n.roomTypeName(dormitory['roomType']))),
        gap,
        text(line(l10n.labelOccupants,
            occupants == null ? null : l10n.unitPeople(occupants))),
        divider,
        text(line(
            l10n.labelElectricity,
            dormitory['electricityRate'] == null
                ? null
                : l10n.unitBahtPerUnit(dormitory['electricityRate']))),
        gap,
        text(line(
            l10n.labelWater,
            dormitory['waterRate'] == null
                ? null
                : l10n.unitBahtPerUnit(dormitory['waterRate']))),
        divider,
        text(
            line(
                l10n.labelSecurityDeposit,
                l10n.unitBaht(
                    context.formatNumber(dormitory['securityDeposit']))),
            big: true),
        gap,
        text('${l10n.labelRules}:', big: true),
        text(dormitory['rule'] ?? noData),
        divider,
        text('${l10n.labelEquipment}:', big: true),
        const SizedBox(height: 5),
        text(equipment.isEmpty
            ? noData
            : equipment.split('\n').map((e) => '• $e').join('\n')),
        divider,
        text('${l10n.labelContact}:', big: true),
        const SizedBox(height: 8),
        if (!vm.ownerLoaded)
          const CircularProgressIndicator()
        else ...[
          text(line(l10n.labelEmail, vm.ownerEmail ?? l10n.commonNotFound)),
          text(line(l10n.labelPhone, vm.ownerPhone ?? l10n.commonNotFound)),
        ],
        Row(
          children: [
            RatingStars(rating: dormitory['rating']),
            const SizedBox(width: 8),
            text(((dormitory['rating'] as num?) ?? 0).toStringAsFixed(1),
                big: true),
            text(' ${l10n.reviewCount(dormitory['reviewCount'] ?? 0)}',
                big: true),
          ],
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}

class _DormMap extends StatelessWidget {
  const _DormMap({required this.dormitory});

  final Map<String, dynamic> dormitory;

  @override
  Widget build(BuildContext context) {
    final lat = (dormitory['latitude'] as num?)?.toDouble();
    final lon = (dormitory['longitude'] as num?)?.toDouble();
    if (lat == null || lon == null) {
      return Padding(
        padding: const EdgeInsets.all(16),
        child: TextWidget.buildText(text: context.l10n.dormLocationIncomplete),
      );
    }
    final position = LatLng(lat, lon);
    return SizedBox(
      height: 300,
      child: GoogleMap(
        initialCameraPosition: CameraPosition(target: position, zoom: 14),
        markers: {
          Marker(
            markerId: const MarkerId('dormitory'),
            position: position,
            infoWindow: InfoWindow(
                title: dormitory['name'] ?? context.l10n.commonNoName),
          ),
        },
      ),
    );
  }
}
