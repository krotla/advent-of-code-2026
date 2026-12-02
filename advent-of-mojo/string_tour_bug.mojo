from std.pathlib import Path

def main():
    var hello: String = "Hello"
    # var result = List[StringSpan[origin_of(hello["bytes"])]]()

    # simple loop test to consume codepoint slices
    # for slice in hello.codepoint_slices():
    #     result.append(slice)


    # added to avoid error when used directly in list comprehention
    # even iterator is not used it stops from generating error
    #hello.codepoint_slices()
    var joined = ", ".join([String(slice) for slice in hello.codepoint_slices()])
    print(t"'{joined}'")

    joined = ", ".join([slice for slice in hello.codepoint_slices()])
    print(t"'{joined}'")
