from std.pathlib import Path
from std.builtin.sort import sort

comptime waypoints = "roygbv"
comptime longest_waypoints = "rvbgyo"

def main() raises:
    var input = Path("input.txt")
    var program = input.read_text().strip()
    print(t"Input length: {len(program.as_bytes())}")

    var distances = {c:i for i, c in enumerate(waypoints.as_bytes())}

    var final_distance = count_final_distance(program, distances)        
    print(t"Answer1: {final_distance}")

    var program2 = rearange_program(program)
    var final_distance2 = count_final_distance(program2, distances)        
    print(t"Answer2: {final_distance2}")

def count_final_distance(program: StringSpan, distances: Dict[UInt8, Int]) raises -> Int:
    var pos = "r".as_bytes()[0]
    var pos_idx = distances[pos]

    var final_distance = 0
    for step in program.as_bytes():       
        var step_idx = distances[step]        
        var step_distance = step_idx - pos_idx
        if pos_idx >= step_idx:
            step_distance += 6
        final_distance += step_distance
        pos_idx = step_idx
    return final_distance

def rearange_program(program: StringSpan) -> String:
    def descending(a: Tuple[UInt8, Int], b: Tuple[UInt8, Int]) -> Bool:
        return a[1] > b[1]

    var waypoints_count = Dict[UInt8, Int]()
    for step in program.as_bytes(): 
        waypoints_count[step] = waypoints_count.get(step, 0) + 1  

    var new_program = String()
    for waypoint in longest_waypoints.as_bytes():
        new_program += chr(Int(waypoint)) * waypoints_count.get(waypoint, 0)
    print(new_program)
    return new_program