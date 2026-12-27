{
  lib,
  pkgs,
  ...
}:
{
  programs.fish = {
    enable = true;
    completions = lib.genAttrs [ "colcon" "ros2" ] (
      name:
      let
        file =
          pkgs.runCommand "${name}-completion.fish"
            {
              nativeBuildInputs = [ pkgs.python3Packages.argcomplete ];
            }
            ''
              register-python-argcomplete --shell fish ${name} > $out
            '';
      in
      "source ${file}"
    );
    interactiveShellInit = ''
      set -U fish_color_autosuggestion cba6f7 #cba6f7
      set -U fish_color_comment 94e2d5        #94e2d5
      set -U fish_color_end cdd6f4            #cdd6f4
      set -U fish_color_param 89b4fa          #89b4fa
      for viewer in evince okular tdf zathura
          complete -c $viewer -a '(__fish_complete_pdf)' -f
      end
      for d in /run/system-manager/sw/bin ~/.nix-profile/bin ~/.local/bin
          if path is -dq $d and not contains $d $PATH
              set PATH $d $PATH
          end
      end
    '';

    functions = {
      __fish_complete_pdf = ''
        fd --no-ignore -e pdf
      '';

      # thanks https://hynek.me/til/easier-crediting-contributors-github/
      gcoauth = ''
        set -x GITHUB_TOKEN (rbw get github-token)
        set account $argv[1]
        set data (curl -s --header "Authorization: Bearer $GITHUB_TOKEN" https://api.github.com/users/$account)
        set id  (echo $data | jq .id)
        set name (echo $data | jq --raw-output '.name // .login')
        printf "Co-authored-by: %s <%d+%s@users.noreply.github.com>\n" $name $id $account
      '';

      git-remote-add = ''
        echo + git remote add $argv[1] git@github.com:$argv[1]/(basename $PWD)
        git remote add $argv[1] git@github.com:$argv[1]/(basename $PWD)
        echo + git fetch $argv[1]
        git fetch $argv[1]
      '';

      cnake = ''
        cmake (string split " " -- $cmakeFlags) $argv
      '';
    };

    shellAbbrs = {
      "-" = "cd -";
      ".." = "cd ..";
      "..." = "cd ../..";
      "...." = "cd ../../..";
      "....." = "cd ../../../..";
      "......" = "cd ../../../../..";
      "=" = {
        expansion = "numbat -e '%'";
        setCursor = true;
      };
      bn = "cnake -B build";
      bnb = "cnake -B build && cmake --build build";
      bb = "cmake --build build";
      bt = "cmake --build build -t test";
      bi = "cmake --build build -t install";
      cdp = "cd (pwd -P)";
      demonte = "~/scripts/demonter.sh";
      da = "direnv allow";
      db = "direnv block";
      dc = "cd";
      gc = {
        expansion = "git commit -am '%'";
        setCursor = true;
      };
      gd = "git difftool";
      gdi = "git difftool -t icat";
      gst = "git status";
      gsts = "git statuses";
      gp = "git push";
      gpu = "git push upstream";
      gf = "git fetch --all --prune";
      gcaf = "git commit -a --fixup";
      gcan = "git commit -a --amend --no-edit";
      gcl = "git clone";
      gcr = "git clone --recursive";
      gch = "git checkout";
      gfc = "git fork-clone";
      glp = "git push -o merge_request.create -o merge_request.merge_when_pipeline_succeeds";
      gra = "git-remote-add";
      grhh = "git reset --hard HEAD";
      gsub = "git commit -am submodules; git push";
      ipa = "ip address";
      ipr = "ip route";
      ipy = "ipython";
      jc = {
        expansion = "jj commit -m '%'";
        setCursor = true;
      };
      jf = "jj git fetch --all-remotes --tracked";
      jlp = "jj git push -o merge_request.create -o merge_request.merge_when_pipeline_succeeds";
      jp = "jj git push";
      jst = "jj status";
      ldaph = "ldapsearch -H ldaps://ldap2.laas.fr -LLL -x -b ou=hosts,dc=laas,dc=fr cn=";
      ldapm = "ldapsearch -H ldaps://ldap2.laas.fr -LLL -x -b ou=machines,dc=laas,dc=fr cn=";
      ldapu = "ldapsearch -H ldaps://ldap2.laas.fr -LLL -x -b ou=users,dc=laas,dc=fr uid=";
      la = lib.mkForce "eza -A";
      ll = lib.mkForce "eza -l --sort newest";
      ls = lib.mkForce "eza";
      lt = lib.mkForce "eza --tree";
      lla = lib.mkForce "eza -lA";
      llt = lib.mkForce "eza -l --tree";
      lat = "eza -A --tree";
      lta = "eza -A --tree";
      man = "batman";
      monte = "~/scripts/monter.sh";
      psef = "ps -ef | grep -v grep | grep";
      rlz = "jrl-release --git-commit --git-tag --sign-tag --push-tag --git-archive --sign-archive --gh-release --bump";
      v = "nvim";
      vi = "nvim";
      vmi = "nvim";
      vim = "nvim";
      vd = "nvim -d";
      vimdiff = "nvim -d";
      z = "zellij";
      za = "zathura";
    };

    shellAliases = {
      "+" = "echo";
      cp = "cp -r";
      mv = "mv -v";
      rm = "rm -Iv";
      watch = "watch --color -d";
      virerdossiersvides = "find . -name .directory -print0 | xargs -0 /bin/rm -fv ; find . -name Thumbs.db -print0 | xargs -0 /bin/rm -fv ; find . -type d -empty -print0 | xargs -0 /bin/rmdir -pv --ignore-fail-on-non-empty";
      clean = "find -regextype posix-extended -regex '.*\.(orig|aux|nav|out|snm|toc|tmp|tns|pyg|vrb|fls|fdb_latexmk|blg|bbl|un~)' -delete";
    };

    preferAbbrs = true;
  };
}
