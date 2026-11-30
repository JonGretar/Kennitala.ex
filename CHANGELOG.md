# Changelog

## 1.0.1

- `Kennitala.valid?/1` now accepts kennitölur issued without a calculated check digit. It checks only that ten digits remain after non-numeric characters are removed. A `true` result does not verify the encoded date or confirm that the number was issued. If your application needs proof of issuance, use a registry lookup rather than a checksum.
- `Kennitala.get_birthdate/1` returns `:invalid` instead of raising when the digit count is wrong or the century digit is unsupported. It still extracts the encoded date without checking calendar validity.
