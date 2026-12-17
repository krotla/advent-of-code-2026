from std.pathlib import Path

comptime missing = UInt8(ord("?"))
# comptime empty_plot = UInt8(ord("."))
# comptime Vec2 = SIMD[DType.int, 2]

def main() raises:
    # var input = Path("input.txt")
    # var lines = input.read_text().splitlines()

    var input = """rgbrgbrgbgr"""

# """rgbrgbrgbr
# ?rv
# o??v???y
# ??bg?v??
# ??b?????
# ???"""

# Tested OK
# ----------------------------------------
# rgbrgbrgbr    ful repetition -> 3
# rgbgrbrgbgr   2 repetition with sub -> 6
# rgbrgbrgbgr   3 repetitions + change -> 10
# ?rv           -> 2
# ??b?????      -> 1
# ???           -> 1

    var lines = input.splitlines()

    var barcodes = [line.strip("?").as_bytes() for line in lines]
    var count = 0
    
    for barcode in barcodes:
        var segment = List[UInt8]()
        var instructions = List[UInt8]()
        var repetition_count = 0
        var i = 0
        while i < len(barcode):
            var symbol = barcode[i]
            # if symbol == missing and not instructions:
            #     i += 1
            #     continue
            if instructions and symbol == instructions[len(segment)]:
                    segment.append(symbol)
            else:           
                if repetition_count:
                    instructions.extend(instructions * repetition_count)            
                instructions.extend(segment[:])
                instructions.append(symbol) 
                segment.clear()     
                repetition_count = 0

            if len(segment) == len(instructions):
                segment.clear()
                repetition_count += 1          
                
            print(t"I: {String(from_utf8=instructions)}")
            print(t"S: {String(from_utf8=segment)}")

            i += 1
        
        if not instructions:
            count =+ 1
        count += len(instructions)
    
    print(t"Answer1(Instructions min count): {count}")

# def is_segment_alike(instr: List[UInt8], segment: Span(List[UInt8]):
#     for 


