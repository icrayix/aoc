import "day02.txt" as input : Str

distance_from_program : List(I32) -> I32
distance_from_program = |program| program.fold(
	(0, 0),
	|(current, distance), waypoint| {
		(waypoint, distance + (waypoint - current + 5) % 6 + 1)
	},
).1

main! = |_| {
	program = input.trim().iter_utf8().map(
		|waypoint| match waypoint {
			'r' => 0
			'o' => 1
			'y' => 2
			'g' => 3
			'b' => 4
			'v' => 5
			_ => crash ""
		},
	).collect()

	# part one
	echo!(distance_from_program(program).to_str().concat("\n"))
	# part two
	echo!((program.sort_by_reversed(|x| (x + 5) % 6) |> distance_from_program).to_str())

	Ok({})
}
