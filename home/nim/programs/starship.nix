{
  lib,
  ...
}:
{
  programs.starship = {
    presets = [
      "nerd-font-symbols"
    ];
    settings = {
      format = lib.join "" [
        "┬─ "

        "$username"
        "$hostname"
        "$localip"
        "$shlvl"
        "$singularity"
        "$kubernetes"
        "$nats"
        "$directory"
        "$vcsh"
        "$fossil_branch"
        "$fossil_metrics"
        "$git_branch"
        "$git_commit"
        "$git_state"
        "$git_metrics"
        "$git_status"
        "$hg_branch"
        "$hg_state"
        "$pijul_channel"
        "$docker_context"
        "$package"
        "$bun"
        "$c"
        "$cmake"
        "$cobol"
        "$cpp"
        "$daml"
        "$dart"
        "$deno"
        "$dotnet"
        "$elixir"
        "$elm"
        "$erlang"
        "$fennel"
        "$fortran"
        "$gleam"
        "$golang"
        "$gradle"
        "$haskell"
        "$haxe"
        "$helm"
        "$java"
        "$julia"
        "$kotlin"
        "$lua"
        "$maven"
        "$mojo"
        "$nim"
        "$nodejs"
        "$ocaml"
        "$odin"
        "$opa"
        "$perl"
        "$php"
        "$pulumi"
        "$purescript"
        "$python"
        "$quarto"
        "$raku"
        "$rlang"
        "$red"
        "$ruby"
        "$rust"
        "$scala"
        "$solidity"
        "$swift"
        "$terraform"
        "$typst"
        "$vlang"
        "$vagrant"
        "$xmake"
        "$zig"
        "$buf"
        "$guix_shell"
        "$nix_shell"
        "$conda"
        "$pixi"
        "$meson"
        "$spack"
        "$memory_usage"
        "$aws"
        "$gcloud"
        "$openstack"
        "$azure"
        "$scaleway"
        "$direnv"
        "$env_var"
        "$mise"
        "$crystal"
        "$custom"
        "$sudo"
        "$cmd_duration"
        "$line_break"
        "$jobs"
        "$battery"
        "$time"
        "$status"
        "$container"
        "$netns"
        "$os"
        "$shell"
        "$character"

        "$vcs"
        "$time"
        "$line_break"
        "╰─ "
        "$jobs"
        "$battery"
        "$status"
        "$container"
        "$os"
        "$shell"
        "$character"
      ];
      time.disabled = false;
      status.disabled = false;
      package.disabled = true;
      os.disabled = false;
      shell = {
        disabled = false;
        fish_indicator = "";
        bash_indicator = "";
      };
      username.format = "[$user]($style)@";
      hostname.ssh_symbol = "";
      vcs.order = [
        "jj"
        "git"
      ];
    };
  };
}
