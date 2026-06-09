/// Request payload for `POST /relationships/people/` (multipart/form-data).
///
/// [avatarPath] is a local file path (picked from the gallery) uploaded as the
/// binary `avatar` part; the rest are plain text fields. Hand-written (no
/// codegen) so the data source can split the file out of the form.
class CreatePersonRequestDto {
  const CreatePersonRequestDto({
    this.firstName,
    this.lastName,
    this.email,
    this.phone,
    this.avatarPath,
    this.birthday,
    this.location,
    this.notes,
  });

  final String? firstName;
  final String? lastName;
  final String? email;
  final String? phone;

  /// Local file path of the chosen avatar image (uploaded as a file part).
  final String? avatarPath;

  /// ISO date string, `YYYY-MM-DD`.
  final String? birthday;
  final String? location;
  final String? notes;

  /// Text fields for the multipart body (snake_case), omitting empty values.
  /// The avatar file is added separately by the data source.
  Map<String, dynamic> toFields() {
    final fields = <String, dynamic>{};
    void put(String key, String? value) {
      if (value != null && value.trim().isNotEmpty) fields[key] = value.trim();
    }

    put('first_name', firstName);
    put('last_name', lastName);
    put('email', email);
    put('phone', phone);
    put('birthday', birthday);
    put('location', location);
    put('notes', notes);
    return fields;
  }
}
