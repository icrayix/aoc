
main! = |args| {
	lines = args.get(0).ok_or("").trim().split_on("\n")
	x_max = lines.first()?.count_utf8_bytes() - 1
	y_max = lines.len() - 1
	row_len = x_max + 1
	var $trees = List.repeat(False, (x_max + 1) * (y_max + 1))
	var $tree_list = []
	for (y, line) in lines.iter().with_index() {
		for (x, _c) in line.iter_utf8().with_index().keep_if(|(_x, c)| c == '#') {
			$trees = $trees.set(y * row_len + x, True) ? (|_| crash "")
			$tree_list = $tree_list.append((x, y))
		}
	}

	var $aligned = 0.U64
	var $rotated = 0.U64
	for i in 0..=($tree_list.len() - 4) {
		for j in i + 1..=($tree_list.len() - 2) {
			(x1, y1) = $tree_list.get(i) ? |_| crash "unreachable"
			(x2, y2) = $tree_list.get(j) ? |_| crash "unreachable"
			if y2 - y1 > x1 {
				break
			}
			if x2 > x1 and x2 - x1 <= y_max - y2 {
				(dx, dy) = (x2 - x1, y2 - y1)
				if x2 >= dy
					and $trees.get((y2 + dx) * row_len + (x2 - dy)) ?? False
					and x1 >= dy
					and $trees.get((y1 + dx) * row_len + (x1 - dy)) ?? False {
					if dy == 0 {
						$aligned = $aligned + 1
					}
					else {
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
