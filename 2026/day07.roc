Instruction : [Fixed(I64, I64), Delta(Str, I64, I64), Between(Str, Str)]

parse_instructions : List(Str) -> Try(List((Str, Instruction)), _)
parse_instructions = |lines|
	lines.map_try(
		|line| {
			match line {
				"${location} is at ${x},${y}" => Ok((location, Fixed(I64.from_str(x)?, I64.from_str(y)?)))
				"${location} is ${dx},${dy} from ${src}" => Ok((location, Delta(src, I64.from_str(dx)?, I64.from_str(dy)?)))
				"${location} is between ${a} and ${b}" => Ok((location, Between(a, b)))
				_ => crash "invalid input"
			}
		},
	)

deduce : Str, Dict(Str, Instruction) -> (I64, I64)
deduce = |location, instructions|
	match instructions.get(location) {
		Ok(Fixed(x, y)) => (x, y)
		Ok(Delta(src, dx, dy)) => {
			pos = deduce(src, instructions)
			(pos.0 + dx, pos.1 + dy)
		}
		Ok(Between(a, b)) => {
			aPos = deduce(a, instructions)
			bPos = deduce(b, instructions)
			((aPos.0 + bPos.0) / 2, (aPos.1 + bPos.1) / 2)
		}
		Err(_) => crash "location must have an instruction"
	}

main! = |args| {
	instructions = Dict.from_list(parse_instructions(args.last().ok_or("").trim().split_on("\n"))?)

	# part one
	loc = deduce("SHOVEL", instructions)
	echo!("${loc.0.to_str()},${loc.1.to_str()}")

	Ok({})
}
