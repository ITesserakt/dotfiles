let fish_completer = {|place|
  fish --command $"complete '--do-complete=($place.command | str replace --all "'" "\\'" | str join ' ')'"
    | from tsv --flexible --noheaders --no-infer
    | rename value description
    | update value {|row|
      let value = $row.value
      let need_quote = ['\' ',' '[' ']' '(' ')' ' ' '\t' "'" '"' "`"] | any {$in in $value}
      if ($need_quote and ($value | path exists)) {
        let expanded_path = if ($value starts-with '~') { $value | path expand --no-symlink } else { $value }
        $'"($expanded_path | str replace --all "\"" "\\\"")"'
      } else {
        $value
      }
    }
}

let carapace_completer = {|place|
  carapace $place.command.0 nushell ...$place.command | from json
}

let zoxide_completer = {|place|
  let parts = $place.command | skip 1
  {
    options: {
      sort: false,
      completion_algorithm: substring,
      case_sensitive: false
    },
    completions: (^zoxide query --list --exclude $env.PWD -- ...$parts | lines)
  }
}

let external_completer = {|place|
  match $place.command.0 {
    cd => $zoxide_completer
    _ => $carapace_completer
  } | do $in $place
}
