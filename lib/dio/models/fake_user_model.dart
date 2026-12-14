import 'package:equatable/equatable.dart';

/// Latitude/longitude coordinates nested under [UserAddressModel].
class GeolocationModel extends Equatable {
  /// Creates a [GeolocationModel].
  const GeolocationModel({
    required this.lat,
    required this.long,
  });

  /// Creates a [GeolocationModel] from JSON.
  factory GeolocationModel.fromJson(Map<String, dynamic> json) {
    return GeolocationModel(
      lat: json['lat']?.toString() ?? '',
      long: json['long']?.toString() ?? '',
    );
  }

  /// Latitude string.
  final String lat;

  /// Longitude string.
  final String long;

  /// Serializes this model to JSON.
  Map<String, dynamic> toJson() => {
    'lat': lat,
    'long': long,
  };

  @override
  List<Object?> get props => [lat, long];
}

/// Street address nested under [FakeUserModel].
class UserAddressModel extends Equatable {
  /// Creates a [UserAddressModel].
  const UserAddressModel({
    required this.geolocation,
    required this.city,
    required this.street,
    required this.number,
    required this.zipcode,
  });

  /// Creates a [UserAddressModel] from JSON.
  factory UserAddressModel.fromJson(Map<String, dynamic> json) {
    return UserAddressModel(
      geolocation: GeolocationModel.fromJson(
        Map<String, dynamic>.from(json['geolocation'] as Map? ?? const {}),
      ),
      city: json['city']?.toString() ?? '',
      street: json['street']?.toString() ?? '',
      number: (json['number'] as num?)?.toInt() ?? 0,
      zipcode: json['zipcode']?.toString() ?? '',
    );
  }

  /// Geographic coordinates.
  final GeolocationModel geolocation;

  /// City name.
  final String city;

  /// Street name.
  final String street;

  /// Street number.
  final int number;

  /// Postal/ZIP code.
  final String zipcode;

  /// Serializes this model to JSON.
  Map<String, dynamic> toJson() => {
    'geolocation': geolocation.toJson(),
    'city': city,
    'street': street,
    'number': number,
    'zipcode': zipcode,
  };

  @override
  List<Object?> get props => [geolocation, city, street, number, zipcode];
}

/// First and last name nested under [FakeUserModel].
class UserNameModel extends Equatable {
  /// Creates a [UserNameModel].
  const UserNameModel({
    required this.firstname,
    required this.lastname,
  });

  /// Creates a [UserNameModel] from JSON.
  factory UserNameModel.fromJson(Map<String, dynamic> json) {
    return UserNameModel(
      firstname: json['firstname']?.toString() ?? '',
      lastname: json['lastname']?.toString() ?? '',
    );
  }

  /// First name.
  final String firstname;

  /// Last name.
  final String lastname;

  /// Full formatted name.
  String get fullName => '$firstname $lastname'.trim();

  /// Serializes this model to JSON.
  Map<String, dynamic> toJson() => {
    'firstname': firstname,
    'lastname': lastname,
  };

  @override
  List<Object?> get props => [firstname, lastname];
}

/// User model matching `https://fakestoreapi.com/users/{id}`.
class FakeUserModel extends Equatable {
  /// Creates a [FakeUserModel].
  const FakeUserModel({
    required this.id,
    required this.email,
    required this.username,
    required this.password,
    required this.name,
    required this.address,
    required this.phone,
    this.version = 0,
  });

  /// Creates a [FakeUserModel] from JSON.
  factory FakeUserModel.fromJson(Map<String, dynamic> json) {
    return FakeUserModel(
      id: (json['id'] as num?)?.toInt() ?? 0,
      email: json['email']?.toString() ?? '',
      username: json['username']?.toString() ?? '',
      password: json['password']?.toString() ?? '',
      name: UserNameModel.fromJson(
        Map<String, dynamic>.from(json['name'] as Map? ?? const {}),
      ),
      address: UserAddressModel.fromJson(
        Map<String, dynamic>.from(json['address'] as Map? ?? const {}),
      ),
      phone: json['phone']?.toString() ?? '',
      version: (json['__v'] as num?)?.toInt() ?? 0,
    );
  }

  /// User ID.
  final int id;

  /// Email address.
  final String email;

  /// Username.
  final String username;

  /// Password string returned by FakeStoreAPI.
  final String password;

  /// Structured name.
  final UserNameModel name;

  /// Structured address.
  final UserAddressModel address;

  /// Phone number.
  final String phone;

  /// Document version (`__v`).
  final int version;

  /// Serializes this model to JSON.
  Map<String, dynamic> toJson() => {
    'address': address.toJson(),
    'id': id,
    'email': email,
    'username': username,
    'password': password,
    'name': name.toJson(),
    'phone': phone,
    '__v': version,
  };

  @override
  List<Object?> get props => [
    id,
    email,
    username,
    password,
    name,
    address,
    phone,
    version,
  ];
}
