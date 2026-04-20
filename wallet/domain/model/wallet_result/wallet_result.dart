sealed class WalletResult<T> {}

class WalletResultSuccess<T> extends WalletResult<T> {
  final T data;

  WalletResultSuccess({required this.data});
}

class WalletResultError<T> extends WalletResult<T> {
  final String message;

  WalletResultError({required this.message});
}
