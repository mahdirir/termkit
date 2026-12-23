module widgets

fn test_paginator_resets_when_the_total_shrinks_to_zero() {
	mut p := Paginator{ per_page: 10 }
	p.set_total(25)
	p.page = 2
	p.set_total(0)
	assert p.page == 0, '${p.page}'
	assert p.start() == 0, '${p.start()}'
	assert p.end() == 0, '${p.end()}'
}

fn test_paginator_start_never_passes_end() {
	mut p := Paginator{ per_page: 10 }
	p.set_total(5)
	p.page = 3
	assert p.start() <= p.end(), '${p.start()} > ${p.end()}'
}

fn test_paginator_with_a_non_positive_page_size() {
	mut p := Paginator{ per_page: 0 }
	p.set_total(5)
	assert p.start() == 0
	assert p.end() == 0, '${p.end()}'
}
