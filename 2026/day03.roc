import "day03.txt" as input : Str

main! = |_args| {
	lines = input.trim().split_on("\n")
	x_max = lines.first()?.count_utf8_bytes()
	y_max = lines.len()
	var $trees = Set.empty()
	for (y, line) in lines.iter().with_index() {
		for (x, _c) in line.iter_utf8().with_index().keep_if(|(_x, c)| c == '#') {
			$trees = $trees.insert((x, y))
		}
	}

	var $aligned = 0
	var $rotated = 0
	for (x, y) in $trees {
		for dx in 1..=U64.min(x_max - x, y_max - y) {
			for dy in 0..=U64.min(y_max - y, x) {
				if $trees.contains((x + dx, y + dy))
					and $trees.contains((x + dx - dy, y + dx + dy))
					and $trees.contains((x - dy, y + dx)) {
					if dy == 0 {
						$aligned = $aligned + 1
					} else {
						$rotated = $rotated + 1
					}
				}
			}
		}
	}
	echo!($aligned.to_str().concat("\n"))
	echo!(($aligned + $rotated).to_str())

	Ok({})
}
