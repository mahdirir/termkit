# module cli


## Contents
- [completion_result](#completion_result)
- [completion_script](#completion_script)
- [levenshtein](#levenshtein)
- [suggest](#suggest)
- [suggest_command](#suggest_command)
- [suggest_with](#suggest_with)
- [ArgsRule.from](#ArgsRule.from)
- [CompletionDirective.from](#CompletionDirective.from)
- [FlagType.from](#FlagType.from)
- [Hook](#Hook)
- [HookWithCommand](#HookWithCommand)
- [[]Flag](#[]Flag)
  - [get](#get)
- [ArgsRule](#ArgsRule)
- [CompletionDirective](#CompletionDirective)
- [FlagType](#FlagType)
- [Command](#Command)
  - [add_command](#add_command)
  - [add_flag](#add_flag)
  - [full_name](#full_name)
  - [setup](#setup)
  - [run](#run)
  - [version_line](#version_line)
  - [get_flag](#get_flag)
  - [flag](#flag)
  - [markdown](#markdown)
  - [to_yaml](#to_yaml)
  - [help_message](#help_message)
  - [manpage](#manpage)
  - [suggest_subcommand](#suggest_subcommand)
- [CompletionItem](#CompletionItem)
  - [line](#line)
- [Flag](#Flag)
  - [is_found](#is_found)
  - [get_bool](#get_bool)
  - [get_string](#get_string)
  - [get_int](#get_int)
  - [get_ints](#get_ints)
  - [get_float](#get_float)
  - [get_floats](#get_floats)
  - [get_strings](#get_strings)
  - [get_count](#get_count)
  - [get_value_or_default](#get_value_or_default)

## completion_result
```v
fn completion_result(c &Command, args []string) string
```

completion_result implements the dynamic `__complete` protocol. Each line is `value<TAB>description`, a format all supported shells can consume. Hint items use a `:` prefix and are display-only.

[[Return to contents]](#Contents)

## completion_script
```v
fn completion_script(name string, shell string) string
```

completion_script returns a shell completion script for name. Shell metacharacters are written as `~` in the templates and substituted at runtime so V does not try to interpolate them.

[[Return to contents]](#Contents)

## levenshtein
```v
fn levenshtein(a string, b string) int
```

levenshtein returns the edit distance between two strings.

[[Return to contents]](#Contents)

## suggest
```v
fn suggest(input string, candidates []string) string
```

suggest returns a 'did you mean' hint for the closest candidate.

[[Return to contents]](#Contents)

## suggest_command
```v
fn suggest_command(input string, commands []Command) string
```

suggest_command returns a suggestion for a mistyped sub-command, including each sub-command's suggest_for aliases.

[[Return to contents]](#Contents)

## suggest_with
```v
fn suggest_with(input string, candidates []string, max_distance int) string
```

suggest_with is suggest with an explicit maximum edit distance.

[[Return to contents]](#Contents)

## ArgsRule.from
```v
fn ArgsRule.from[W](input W) !ArgsRule
```

from returns the `ArgsRule` value of an integer or of a field name, or an error if there is none.

[[Return to contents]](#Contents)

## CompletionDirective.from
```v
fn CompletionDirective.from[W](input W) !CompletionDirective
```

from returns the `CompletionDirective` value of an integer or of a field name, or an error if there is none.

[[Return to contents]](#Contents)

## FlagType.from
```v
fn FlagType.from[W](input W) !FlagType
```

from returns the `FlagType` value of an integer or of a field name, or an error if there is none.

[[Return to contents]](#Contents)

## Hook
```v
type Hook = fn () !
```

Hook is a command callback. It takes no arguments; use the command's captured state or module state to communicate results.

[[Return to contents]](#Contents)

## HookWithCommand
```v
type HookWithCommand = fn (Command) !
```

HookWithCommand is a callback that receives the parsed command.

[[Return to contents]](#Contents)

## []Flag
## get
```v
fn (flags []Flag) get(name string) !Flag
```

get returns the flag with the given name or abbreviation.

[[Return to contents]](#Contents)

## ArgsRule
```v
enum ArgsRule {
	any
	none
	exact_one
	at_least_one
	exact_two
}
```

ArgsRule is a built-in positional argument check.

[[Return to contents]](#Contents)

## CompletionDirective
```v
enum CompletionDirective {
	none
	no_space
	no_file_comp
	filter_ext
	filter_dirs
	keep_order
}
```

CompletionDirective controls how a shell treats a completion item. Built-in scripts pass value and description through; custom consumers of the `__complete` protocol can honor the directive.

[[Return to contents]](#Contents)

## FlagType
```v
enum FlagType {
	bool
	int
	float
	string
	int_array
	float_array
	string_array
	count
}
```

FlagType is the kind of value a flag accepts.

[[Return to contents]](#Contents)

## Command
```v
struct Command {
pub mut:
	name        string
	aliases     []string
	usage       string
	description string
	version     string
	group       string
	examples    []string
	flags       []Flag
	commands    []Command
	args        []string
	args_rule   ArgsRule
	hidden      bool
	deprecated  string
	// silence_usage suppresses generated help when a command has no callback.
	silence_usage bool
	// silence_errors suppresses error text; errors are still returned.
	silence_errors bool
	// traverse_children lets subcommands accept this command's local flags.
	traverse_children bool
	// disable_flag_parsing treats flag-like tokens as positional arguments.
	// Subcommand dispatch still works.
	disable_flag_parsing bool
	// interspersed allows flags after positional arguments. When false, the
	// first positional argument ends flag parsing.
	interspersed bool = true
	// normalize_fn maps a long flag name before lookup, e.g. dashes to
	// underscores. Nil disables normalization.
	normalize_fn ?fn (string) string
	// help_fn overrides help_message when set.
	help_fn ?fn (&Command) string
	// version_template renders --version output. {{name}} and {{version}}
	// are substituted; empty uses the default `name version x.y` line.
	version_template string
	// mutually_exclusive lists groups of flag names that cannot be combined.
	mutually_exclusive [][]string
	// required_together lists groups where supplying one requires all.
	required_together [][]string
	// one_required lists groups where exactly one flag must be supplied.
	one_required [][]string
	// suggest_for lists extra names that suggest this command on typos.
	suggest_for []string
	// suggest_min_distance overrides the typo suggestion threshold for this
	// command's subcommands. Values <= 0 use the default of 2.
	suggest_min_distance int
	// complete_fn provides dynamic completions for the current context. It
	// receives the command and the words so far, and runs after the static
	// subcommand and flag matches.
	complete_fn ?fn (Command, []string) []CompletionItem
	before      Hook = unsafe { nil }
	execute_fn  Hook = unsafe { nil }
	after       Hook = unsafe { nil }
	// persistent_before runs before before hooks for this command and every
	// descendant, from the root command down to the executed one.
	persistent_before Hook = unsafe { nil }
	// persistent_after runs after after hooks for this command and every
	// descendant, from the executed command up to the root.
	persistent_after Hook = unsafe { nil }
	init_fn          ?fn ()
	// The *_with_fn hooks receive the parsed command, so callbacks can read
	// flags without globals. They take precedence over the plain hooks.
	before_with_fn  HookWithCommand = unsafe { nil }
	execute_with_fn HookWithCommand = unsafe { nil }
	after_with_fn   HookWithCommand = unsafe { nil }
	// persistent_before_with_fn and persistent_after_with_fn are the
	// command-aware forms of the persistent hooks. They run in the same
	// positions: root-to-leaf around before, leaf-to-root around after.
	persistent_before_with_fn HookWithCommand = unsafe { nil }
	persistent_after_with_fn  HookWithCommand = unsafe { nil }
	// out and err_out capture generated output in tests. When absent, output
	// goes to the process streams.
	out     ?fn (string)
	err_out ?fn (string)
mut:
	parent       &Command = unsafe { nil }
	inherited    []Flag
	all_flags    []Flag
	show_help    bool
	show_version bool
}
```

Command is a node in a command tree.

[[Return to contents]](#Contents)

## add_command
```v
fn (mut c Command) add_command(sub Command)
```

add_command appends a sub-command.

[[Return to contents]](#Contents)

## add_flag
```v
fn (mut c Command) add_flag(f Flag)
```

add_flag appends a flag.

[[Return to contents]](#Contents)

## full_name
```v
fn (c &Command) full_name() string
```

full_name returns the space-separated path to this command.

[[Return to contents]](#Contents)

## setup
```v
fn (mut c Command) setup()
```

setup links parents and collects inherited global flags.

[[Return to contents]](#Contents)

## run
```v
fn (mut c Command) run(args []string) !
```

run parses args (including the program name) and executes the command.

[[Return to contents]](#Contents)

## version_line
```v
fn (c &Command) version_line() string
```

version_line renders the --version output using version_template when set. {{name}} and {{version}} are substituted.

[[Return to contents]](#Contents)

## get_flag
```v
fn (c &Command) get_flag(name string) !Flag
```

get_flag returns a copy of a flag in this command or its ancestors. It is available to read-only callbacks such as HookWithCommand.

[[Return to contents]](#Contents)

## flag
```v
fn (mut c Command) flag(name string) !&Flag
```

flag returns a pointer to a flag in this command or its ancestors.

[[Return to contents]](#Contents)

## markdown
```v
fn (c &Command) markdown() string
```

markdown returns the command tree rendered as Markdown.

[[Return to contents]](#Contents)

## to_yaml
```v
fn (c &Command) to_yaml() string
```

to_yaml returns the command tree rendered as YAML.

[[Return to contents]](#Contents)

## help_message
```v
fn (c &Command) help_message() string
```

help_message returns the generated help text for a command. A custom help_fn overrides the default rendering when set.

[[Return to contents]](#Contents)

## manpage
```v
fn (c &Command) manpage() string
```

manpage returns an mdoc-style manual page for a command.

[[Return to contents]](#Contents)

## suggest_subcommand
```v
fn (c &Command) suggest_subcommand(input string) string
```

suggest_subcommand suggests a sub-command of c, honoring c's suggest_min_distance threshold.

[[Return to contents]](#Contents)

## CompletionItem
```v
struct CompletionItem {
pub:
	value       string
	description string
	// hint marks ActiveHelp-style annotation lines. They are shown by
	// consumers but never completed; lines are emitted with a `:` prefix.
	hint      bool
	directive CompletionDirective = .none
}
```

CompletionItem is one dynamic completion result.

[[Return to contents]](#Contents)

## line
```v
fn (item CompletionItem) line() string
```

line renders the item in `value<TAB>description` protocol form.

[[Return to contents]](#Contents)

## Flag
```v
struct Flag {
pub mut:
	name          string
	abbrev        string
	description   string
	flag          FlagType = .string
	global        bool
	required      bool
	hidden        bool
	deprecated    string
	default_value []string
	choices       []string
	// negatable allows --no-<name> to set a bool flag to false.
	negatable bool
	// validate transforms or rejects a value supplied for this flag.
	validate ?fn (string) !string
	// no_opt_default supplies the value when a value-taking flag is given
	// without one (`--level` instead of `--level 3`). Empty means the value
	// is required.
	no_opt_default string
	// complete_fn provides dynamic completions for this flag's values.
	complete_fn ?fn (Command, Flag) []CompletionItem
mut:
	found bool
	value []string
	// count records how many times a count flag was supplied.
	count int
}
```

Flag describes a command line option.

[[Return to contents]](#Contents)

## is_found
```v
fn (f &Flag) is_found() bool
```

found reports whether the flag was supplied on the command line.

[[Return to contents]](#Contents)

## get_bool
```v
fn (f &Flag) get_bool() !bool
```

get_bool returns the boolean value of the flag.

[[Return to contents]](#Contents)

## get_string
```v
fn (f &Flag) get_string() !string
```

get_string returns the string value of the flag.

[[Return to contents]](#Contents)

## get_int
```v
fn (f &Flag) get_int() !int
```

get_int returns the integer value of the flag, rejecting malformed input.

[[Return to contents]](#Contents)

## get_ints
```v
fn (f &Flag) get_ints() ![]int
```

get_ints returns all integer values of a repeatable flag.

[[Return to contents]](#Contents)

## get_float
```v
fn (f &Flag) get_float() !f64
```

get_float returns the floating point value of the flag.

[[Return to contents]](#Contents)

## get_floats
```v
fn (f &Flag) get_floats() ![]f64
```

get_floats returns all floating point values of a repeatable flag.

[[Return to contents]](#Contents)

## get_strings
```v
fn (f &Flag) get_strings() ![]string
```

get_strings returns all string values of a repeatable flag.

[[Return to contents]](#Contents)

## get_count
```v
fn (f &Flag) get_count() !int
```

get_count returns how many times a count flag was supplied.

[[Return to contents]](#Contents)

## get_value_or_default
```v
fn (f &Flag) get_value_or_default() []string
```

get_value_or_default returns the supplied values, or the defaults when the flag was not present on the command line.

[[Return to contents]](#Contents)

#### Powered by vdoc.
