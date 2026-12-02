from std.pathlib import Path

def main() raises:
    var log = Path("temp_log.txt")
    var string: String = String(log.read_text().splitlines()[0])
    print(t"string: '{string}'")

    var length = string.byte_length()
    print(t"{string} length: {length}")

    print([String(t"'{slice}'") for slice in string.codepoint_slices()])

    var joined = "".join([slice for slice in string.codepoint_slices()])
    print(t"'{joined}'") 

    joined = "".join(
        [slice for slice in string.codepoint_slices() if " " not in slice]
    )
    print(t"'{joined}'")

    var hello: String = "Hello"
    # added to avoid error when used directly in list comprehention
    # calling cedepoint_slices before stops from generating error
    _ = hello.codepoint_slices()
    joined = ", ".join([slice for slice in hello.codepoint_slices()])
    print(t"'{joined}'")

    var cleaned = string.strip()
    print(t"cleaned: '{cleaned}', bytes: {cleaned.byte_length()}")

    # Chiller flags critical readings with asterisks
    var flagged = "**" + cleaned + "**"
    print(t"'{flagged.strip("*")}'")  # 'Day 1: -20.5C, Partly Cloudy'


    var s: String = ""

    # construct and reverse the non-inclusive range
    for index in reversed(range(cleaned.byte_length())):
        s = s + String(cleaned[byte=index])
    print(t"Reversed bytes: '{s}'")

    # use the reversed iterator
    s = ""
    for slice in cleaned.codepoint_slices_reversed():
        s += String(slice)
    print(t"'{s}'")  # 'yduolC yltraP ,C5.02- :1 yaD'


    # O(1) byte slicing to a view
    print(t"byte prefix:     '{cleaned[byte=:5]}'")  # 'Day 1'
    print(
        t"byte suffix:     '{cleaned[byte=cleaned.byte_length() - 5:]}'"
    )  # 'loudy'
    print(t"byte substring:  '{cleaned[byte=2:10]}'")  # 'y 1: -20'

    # Contains
    print(t"contains 'Day': {'Day' in cleaned}")  # True

    # Position
    print(t"position of ':': {cleaned.find(':')}")  # 5
    print(t"position of '!': {cleaned.find('!')}")  # None, not found

    # Start and end
    print(t"starts with 'Day': {cleaned.startswith('Day')}")  # True
    print(t"ends with 'Cloudy': {cleaned.endswith('Cloudy')}")  # True

    if case .Some(pos) = cleaned.find(":"):
        print(t"label: '{cleaned[byte=:pos]}'")  # 'Day 1'
    else:
        print("No label")

    if "!" in cleaned:
        print("Found")
    else:
        print("Not found")  # This prints

    if "":
        print("Won't be printed")
    elif "🔥":
        print("This is printed")

    if cleaned:
        # There's something to process.
        print(t"Processing: '{cleaned}'")

    var standardized = cleaned.replace("Partly Cloudy", "Cloudy")
    var no_units = standardized.replace("C", "")
    print(standardized)
    print(no_units)  # loudy! Maybe not a great idea

    var parts = cleaned.split(", ")
    print(t"split on ', ': {parts}")  # [Day 1: -20.5C, Partly Cloudy]
    print(t"count: {len(parts)}")  # 2

    print(parts[1].lower())  # partly cloudy
    print(parts[1].upper())  # PARTLY CLOUDY

    print(t"'cloudy' matches: {'cloudy' in cleaned.lower()}")  # True
