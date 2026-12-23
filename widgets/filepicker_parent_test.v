module widgets

fn test_parent_path_has_no_dot_dot_segments() {
	assert !parent_path('a/b').contains('..'), parent_path('a/b')
	assert !parent_path('a').contains('..'), parent_path('a')
}

fn test_parent_path_of_a_first_level_folder_is_the_root() {
	$if windows {
		assert parent_path('C:\\Users') == 'C:\\', parent_path('C:\\Users')
		assert parent_path('C:\\') == 'C:\\', parent_path('C:\\')
	}
	$if !windows {
		assert parent_path('/home') == '/', parent_path('/home')
	}
}
