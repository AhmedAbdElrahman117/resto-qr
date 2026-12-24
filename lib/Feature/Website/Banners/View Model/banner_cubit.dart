import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:resto_qr/Core/Cubit/safe_cubit.dart';
import 'package:resto_qr/Core/Models/app_exception.dart';
import 'package:resto_qr/Feature/Website/Banners/Models/banner_model.dart';
import 'package:resto_qr/Feature/Website/Banners/Repo/banner_repo.dart';
import 'package:resto_qr/Feature/Website/Banners/View%20Model/banner_state.dart';

class BannerCubit extends Cubit<BannerState> with SafeCubit {
  final String menuID;

  final BannerRepo _repo = BannerRepo();

  int activeCount = 0;

  StreamSubscription? _bannersSubscription;

  BannerCubit({required this.menuID}) : super(BannerInitialState()) {
    getBanners();
  }

  Future<void> getBanners({bool forceRefresh = false}) async {
    safeEmit(BannerLoadingState());

    await _bannersSubscription?.cancel();

    _bannersSubscription = _repo.stream.listen(
      (banners) {
        final now = DateTime.now();
        activeCount = banners
            .where((b) => b.expiresAt == null || b.expiresAt!.isAfter(now))
            .length;
        if (banners.isEmpty) {
          safeEmit(BannerEmptyState());
        } else {
          safeEmit(BannerLoadedState(banners: banners));
        }
      },

      onError: (error, stackTrace) => safeEmit(
        BannerErrorState(
          message: ExceptionHandler.handle(
            error: error,
            stackTrace: stackTrace,
          ).message,
        ),
      ),
    );

    final res = await _repo.getBanners(
      menuID: menuID,
      forceRefresh: forceRefresh,
    );
    res.fold((l) => safeEmit(BannerErrorState(message: l.message)), (_) {});
  }

  Future<void> getMenuItems({
    required String restaurantId,
    bool forceRefresh = false,
  }) async {
    safeEmit(BannerItemsLoadingState());

    final res = await _repo.getMenuItems(
      restaurantId: restaurantId,
      forceRefresh: forceRefresh,
    );

    res.fold(
      (l) => safeEmit(BannerErrorState(message: l.message)),
      (r) => safeEmit(BannerItemsLoadedState(items: r)),
    );
  }

  void addBanner({required BannerModel banner, required String image}) async {
    safeEmit(BannerDialogLoadingState());

    final res = await _repo.addBanner(banner: banner, image: image);

    res.fold(
      (l) => safeEmit(BannerErrorState(message: l.message)),
      (r) => safeEmit(BannerAddedSuccess()),
    );
  }

  void updateBanner({required BannerModel banner, String? image}) async {
    safeEmit(BannerDialogLoadingState());

    final res = await _repo.updateBanner(banner: banner, image: image);

    res.fold(
      (l) => safeEmit(BannerErrorState(message: l.message)),
      (r) => safeEmit(BannerUpdatedSuccess()),
    );
  }

  void deleteBanner({required BannerModel banner}) async {
    safeEmit(BannerDeleteLoadingState(bannerId: banner.id));

    final res = await _repo.deleteBanner(banner: banner);

    res.fold(
      (l) => safeEmit(BannerErrorState(message: l.message)),
      (r) => safeEmit(BannerDeletedSuccess()),
    );
  }

  Future<void> toggleBannerActive(BannerModel banner) async {
    final res = await _repo.toggleBannerActive(banner: banner);

    res.fold(
      (l) => safeEmit(BannerErrorState(message: l.message)),
      (r) => safeEmit(BannerToggleSuccess()),
    );
  }

  @override
  Future<void> close() {
    _bannersSubscription?.cancel();
    return super.close();
  }
}
