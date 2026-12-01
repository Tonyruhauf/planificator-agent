class_name UUID
extends RefCounted
## Static UUID helper.
## Usage: var id: String = UUID.v4()

const NIL := "00000000-0000-0000-0000-000000000000"

static var _crypto := Crypto.new()
static var _rng := RandomNumberGenerator.new()
static var _regex: RegEx


## Random UUID (RFC 9562 version 4), e.g. "3f2b8c1e-9a4d-4e7b-8c21-5d6f0a1b2c3d".
static func v4() -> String:
	var b := _random_bytes(16)
	b[6] = (b[6] & 0x0F) | 0x40  # version 4
	b[8] = (b[8] & 0x3F) | 0x80  # RFC variant
	return _format(b)


## Time-ordered UUID (version 7). Sortable by creation time, which is good for
## database keys and save files.
static func v7() -> String:
	var b := _random_bytes(16)
	var ms := int(Time.get_unix_time_from_system() * 1000.0)
	for i in 6:  # 48-bit big-endian millisecond timestamp
		b[i] = (ms >> (8 * (5 - i))) & 0xFF
	b[6] = (b[6] & 0x0F) | 0x70  # version 7
	b[8] = (b[8] & 0x3F) | 0x80  # RFC variant
	return _format(b)


## True if `value` is a well-formed UUID string (any version, case-insensitive).
static func is_valid(value: String) -> bool:
	if _regex == null:
		_regex = RegEx.create_from_string(
			"^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$"
		)
	return _regex.search(value) != null


static func is_nil(value: String) -> bool:
	return value == NIL


# --- internals ---------------------------------------------------------------

static func _random_bytes(count: int) -> PackedByteArray:
	# Prefer the OS cryptographic RNG.
	var bytes := _crypto.generate_random_bytes(count)
	if bytes.size() == count:
		return bytes
	# Fallback if the crypto source is unavailable on a platform.
	_rng.randomize()
	bytes = PackedByteArray()
	bytes.resize(count)
	for i in count:
		bytes[i] = _rng.randi() & 0xFF
	return bytes


static func _format(b: PackedByteArray) -> String:
	var h := b.hex_encode()
	return "%s-%s-%s-%s-%s" % [
		h.substr(0, 8), h.substr(8, 4), h.substr(12, 4),
		h.substr(16, 4), h.substr(20, 12),
	]
