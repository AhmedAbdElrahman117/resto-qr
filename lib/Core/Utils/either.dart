sealed class Either<L, R> {
  const Either();

  bool get isLeft => this is Left<L, R>;
  bool get isRight => this is Right<L, R>;

  /// Forces handling of both Left (failure) and Right (success).
  T fold<T>(T Function(L left) onLeft, T Function(R right) onRight) {
    return switch (this) {
      Left(:final value) => onLeft(value),
      Right(:final value) => onRight(value),
    };
  }

  /// Transforms the Right value while passing Left through unchanged.
  Either<L, T> map<T>(T Function(R value) transform) {
    return switch (this) {
      Left(:final value) => Left(value),
      Right(:final value) => Right(transform(value)),
    };
  }

  /// Chains another operation that also returns an Either.
  Either<L, T> flatMap<T>(Either<L, T> Function(R value) transform) {
    return switch (this) {
      Left(:final value) => Left(value),
      Right(:final value) => transform(value),
    };
  }

  /// Transforms the Left value while passing Right through unchanged.
  Either<T, R> mapLeft<T>(T Function(L value) transform) {
    return switch (this) {
      Left(:final value) => Left(transform(value)),
      Right(:final value) => Right(value),
    };
  }

  /// Returns the Right value or falls back to the result of [orElse].
  R getOrElse(R Function() orElse) {
    return switch (this) {
      Left() => orElse(),
      Right(:final value) => value,
    };
  }
}

final class Left<L, R> extends Either<L, R> {
  final L value;
  const Left(this.value);

  @override
  bool operator ==(Object other) =>
      identical(this, other) || (other is Left<L, R> && other.value == value);

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => 'Left($value)';
}

Either<L, R> left<L, R>(L value) => Left<L, R>(value);

Either<L, R> right<L, R>(R value) => Right<L, R>(value);

final class Right<L, R> extends Either<L, R> {
  final R value;
  const Right(this.value);

  @override
  bool operator ==(Object other) =>
      identical(this, other) || (other is Right<L, R> && other.value == value);

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => 'Right($value)';
}

final class Unit {
  const Unit._();

  @override
  String toString() => '';
}

const Unit unit = Unit._();
