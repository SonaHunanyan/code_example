import 'package:famville_app/common/util/app_url_launcher.dart';
import 'package:famville_app/events/domain/event_model.dart';
import 'package:famville_app/features/wallet/domain/model/wallet_connection_result/wallet_connection_result.dart';
import 'package:famville_app/features/wallet/domain/model/wallet_result/wallet_result.dart';
import 'package:famville_app/features/wallet/domain/repository/wallet_repository.dart';
import 'package:famville_app/features/wallet/presentation/cubit/wallet_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class WalletCubit extends Cubit<WalletState> {
  WalletCubit({required IWalletRepository walletRepository})
      : _walletRepository = walletRepository,
        super(const WalletStateInitial()) {
    getWalletAccount();
  }

  final IWalletRepository _walletRepository;

  Future<void> getWalletAccount() async {
    final result = await _walletRepository.getWalletAccount();
    if (isClosed) return;
    switch (result) {
      case WalletResultSuccess(data: final data):
        emit(WalletStateData(
            walletAccount: data, myCreatedInternalEvents: state.myCreatedInternalEvents, meta: state.meta));
      case WalletResultError():
        emit(WalletStateData(
            walletAccount: null, myCreatedInternalEvents: state.myCreatedInternalEvents, meta: state.meta));
    }
  }

  Future<void> connect() async {
    emit(WalletStateLoading(
        walletAccount: null, myCreatedInternalEvents: state.myCreatedInternalEvents, meta: state.meta));
    final result = await _walletRepository.connect();
    switch (result) {
      case WalletResultSuccess<WalletConnectionResult>(data: final data):
        AppUrlLauncher.launchExternalUrlString(data.url ?? '');
      case WalletResultError<WalletConnectionResult>():
        emit(WalletStateData(
            walletAccount: state.walletAccount,
            myCreatedInternalEvents: state.myCreatedInternalEvents,
            meta: state.meta));
    }
  }

  Future<void> getMyCreatedInternalEvents() async {
    if (state.meta.page != null) {
      emit(WalletStateProcessing(
          walletAccount: state.walletAccount,
          myCreatedInternalEvents: state.myCreatedInternalEvents,
          meta: state.meta));
    }

    final result = await _walletRepository.getMyCreatedInternalEvents(
        pagination: EventsPagination(page: state.meta.page ?? 1, perPage: state.meta.perPage ?? 10));
    switch (result) {
      case WalletResultSuccess(data: final data):
        emit(WalletStateData(
            walletAccount: state.walletAccount,
            myCreatedInternalEvents: [...state.myCreatedInternalEvents, ...data.data ?? []],
            meta: state.meta.copyWith(page: state.meta.page ?? 1 + 1)));
      case WalletResultError():
        emit(WalletStateData(
          walletAccount: state.walletAccount,
          myCreatedInternalEvents: state.myCreatedInternalEvents,
          meta: state.meta,
        ));
    }
  }
}
