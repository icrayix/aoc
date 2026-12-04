min_instruction_len = |code| {
	for n in 1..=code.len() {
		var $success = True
		for k in 0..<n {
			if (!$success) break

			var $before = '?'
			for i in 0..=code.len() / n {
				match code.get(i * n + k) {
					Ok(v) if v == $before => {}
					Ok(v) if $before == '?' => {
						$before = v
					}
					Ok(v) if v != '?' => {
						$success = False
						break
					}
					Err(_) => break
					_ => {}
				}
			}
		}
		if ($success) return n
	}
	crash "unreachable"
}

main! = |args| {
	input = args.last().ok_or("").trim().to_utf8()

	# part one
	echo!(
		input.split_on('\n').map(min_instruction_len).sum().to_str().concat("\n"),
	)

	# part two
	echo!(min_instruction_len(input.keep_if(|c| c != '\n')).to_str())

	Ok({})
}
