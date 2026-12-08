from std.pathlib import Path
from std.builtin.sort import sort


def main() raises:
    var input = Path("input.txt")
    var values = [Int(value) for value in input.read_text().splitlines()]
    var ids_count = Dict[Int, Int]()

    for id in values:
        ids_count[id] = ids_count.get(id, 0) + 1    

    var counts = [(item.key, item.value) for item in ids_count.items()]
    sort(counts, descending)

    var top3 = counts[:3]
    print(top3)
    var answer1 = top3[0][0] * top3[1][0] * top3[2][0]
    print(t"Answer1: {answer1}")

    var bottom3 = counts[len(counts) - 3:]
    print(bottom3)
    var answer2 = bottom3[0][0] * bottom3[1][0] * bottom3[2][0]
    print(t"Answer2: {answer2}")

def descending(a: Tuple[Int, Int], b: Tuple[Int, Int]) -> Bool:
    return a[1] > b[1]
