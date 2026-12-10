from std.pathlib import Path

comptime tree_plot = UInt8(ord("#"))
comptime empty_plot = UInt8(ord("."))

def main() raises:
    var input = Path("input.txt")
    var lines = input.read_text().splitlines()

#     var linesA = """"""
#     var lines = linesA.splitlines()
#     print(lines)

    var forest = [line.as_bytes() for line in lines]

    var tree_squares = 0
    var max_y = len(forest) - 1

    for y1, row in enumerate(forest):
        if y1 == max_y:
            break
        var found_trees = List[Int]()
        for x2, plot in enumerate(row):
            if plot == tree_plot:
                if len(found_trees) >= 1:
                    for x1 in found_trees:
                        var side = x2 - x1
                        var y2 = y1 + side
                        if y2 > max_y:
                            continue
                        if forest[y2][x1] == tree_plot and \
                            forest[y2][x2] == tree_plot:
                                tree_squares += 1
                found_trees.append(x2)
    
    print(t"Answer1: {tree_squares}")