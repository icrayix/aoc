app [main!] { pf: platform "https://github.com/roc-lang/basic-cli/releases/download/0.26.0/GddgvsGjiNXrHFW6au5i5dUDbTs8FinQdrgE2Gqmw53t.tar.zst" }
import pf.Stdout
import pf.Path

is_valid_id : U64 -> Bool
is_valid_id = |id| {
	strId = id.to_str()
	if (!strId.count_utf8_bytes().is_even()) return True
	strId.drop_first_bytes(strId.count_utf8_bytes() / 2) != strId.drop_last_bytes(strId.count_utf8_bytes() / 2)
}

main! = |_args| {
	ranges = Path.read_utf8!("day02.txt")?.trim().split_on(",").map_try(
		|range| {
			split = range.split_first("-")?
			Ok({ start: U64.from_str(split.before)?, end: U64.from_str(split.after)? })
		},
	)?

	# part one
	_ = Stdout.line!(
		ranges.map(
			|range| {
				(range.start..=range.end).iter().map(|id| if (is_valid_id(id)) 0 else id).sum()
			},
		).sum().to_str(),
	)

	Ok({})
}
