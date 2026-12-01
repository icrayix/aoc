import "day01.txt" as input : Str

main! = |_| {
	sorted_ids = input.split_on("\n").keep_oks(U64.from_str).fold(
		Dict.empty(),
		|counter, id| counter.update(id, |v| Ok(v.ok_or(0) + 1)),
	).to_list().sort_by(|(_id, count)| count)
	# part one
	echo!(sorted_ids.take_last(3).map(|(id, _count)| id).fold(1, U64.times).to_str().concat("\n"))
	# part two
	echo!(sorted_ids.take_first(3).map(|(id, _count)| id).fold(1, U64.times).to_str())
	Ok({})
}
