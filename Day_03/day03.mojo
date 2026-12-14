from std.pathlib import Path

comptime tree_plot = UInt8(ord("#"))
comptime empty_plot = UInt8(ord("."))
comptime Vec2 = SIMD[DType.int, 2]

def main() raises:
    var input = Path("input.txt")
    var lines = input.read_text().splitlines()

    var forest = [line.as_bytes() for line in lines]

    var max_y = len(forest) - 1
    var max_x = len(forest[0]) - 1
    var max_vector = min(max_x, max_y)

    var found_trees = find_trees(forest)

    var tree_aligned_squares_count = count_tree_squares(found_trees, max_vector)
    print(t"Answer1 (nr of aligned squares): {tree_aligned_squares_count}")    
    
    var tree_rotated_squares_count = count_tree_squares(found_trees, max_vector, True)
    print(t"Answer2 (nr of aligned and rotated squares): {tree_rotated_squares_count}")

def find_trees(forest:List[Span[UInt8, _]]) -> List[Vec2]:
    var found_trees = List[Vec2]()
    for y, row in enumerate(forest):
        for x, plot in enumerate(row):
            if plot == tree_plot:
                found_trees.append(Vec2(x, y))
    return found_trees^

def count_tree_squares(trees: List[Vec2], max_vector: Int, count_rotated: Bool = False) raises -> Int:
    var tree_squares = 0
    for tree in trees:
        for tree2 in trees:
            if tree == tree2:
                continue
            var vector = tree2 - tree
            if not count_rotated and vector[1] > 0:
                continue
            if vector[0] <= 0 or vector[1] < 0:
                continue
            if abs(vector[0]) + abs(vector[1]) > max_vector:
                continue

            var can_walk = walk_square(trees, tree, vector)
            if can_walk:
                tree_squares += 1
    return tree_squares  
    
def walk_square(found_trees: List[Vec2], tree: Vec2, var vector: Vec2) raises -> Bool:
    var current_tree = tree
    var next_tree: Vec2
    for _ in range(4):        
        next_tree = current_tree + vector
        if next_tree not in found_trees:
            return False
        vector = rot_right(vector)
        current_tree = next_tree
    return True

def rot_right(v: Vec2) raises -> Vec2:
    var rot_vec = Vec2(-v[1], v[0])
    return rot_vec
