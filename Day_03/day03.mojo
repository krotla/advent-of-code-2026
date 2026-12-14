from std.pathlib import Path

comptime tree_plot = UInt8(ord("#"))
comptime empty_plot = UInt8(ord("."))
comptime Vec2 = SIMD[DType.int, 2]

def main() raises:
    var input = Path("input.txt")
    var lines = input.read_text().splitlines()

    var forest = [line.as_bytes() for line in lines]

    var tree_squares = 0
    var max_y = len(forest) - 1
    var max_x = len(forest[0]) - 1
    var max_vector = min(max_x, max_y)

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

    var tree_squares2 = 0
    var found_trees2 = find_trees(forest)

    for tree in found_trees2:
        for tree2 in found_trees2:
            if tree == tree2:
                continue
            var vector = tree2 - tree
            if vector[0] <= 0 or vector[1] < 0:
                continue
            if abs(vector[0]) + abs(vector[1]) > max_vector:
                continue

            # print(vector)
            var can_walk = walk_square(found_trees2, tree, vector)
            if can_walk:
                tree_squares2 += 1
    
    print(t"Answer2: {tree_squares2}")


def find_trees(forest:List[Span[UInt8, _]]) -> List[Vec2]:
    var found_trees = List[Vec2]()
    for y, row in enumerate(forest):
        for x, plot in enumerate(row):
            if plot == tree_plot:
                found_trees.append(Vec2(x, y))
    return found_trees^

def walk_square(found_trees: List[Vec2], tree: Vec2, var vector: Vec2) raises -> Bool:
    var current_tree = tree
    var next_tree: Vec2
    for _ in range(4):        
        next_tree = current_tree + vector
        if next_tree not in found_trees:
            return False
        vector = rot_right(vector)
        #print(t"{current_tree} ", end="")
        current_tree = next_tree
    #print("")
    return True

def rot_right(v: Vec2) raises -> Vec2:
    var rot_vec = Vec2(-v[1], v[0])
    return rot_vec
