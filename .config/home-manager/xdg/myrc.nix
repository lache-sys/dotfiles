{
  config,
  pkgs,
  ...
}:

{
  xdg = {
    configFile = {
      "myrc/myprofile" = {
        executable = true;
        text = ''
          if [[ "$(uname)" == "Darwin" ]]; then
            if [[ $(uname -m) == "arm64" || $(uname -m) == "aarch64" ]]; then
              eval "$(/opt/homebrew/bin/brew shellenv)"
            elif [[ $(uname -m) == "x86_64" ]]; then
              eval "$(/usr/local/bin/brew shellenv)"
            fi
          fi
          if [[ -z "''${TMUX}" && -n "''${PS1}" ]]; then
            tmux attach || tmux new-session
          fi
        '';
      };
      "myrc/myrc" = {
        executable = true;
        text = ''
          function clamd_main () {
            clamd --config-file=${config.home.homeDirectory}/.config/clamav/clamd.conf
            return 0
          }
          function clamddl_main () {
            clamdscan ~/Downloads --config-file=${config.home.homeDirectory}/.config/clamav/clamd.conf -i -m --remove
            return 0
          }
          function clamdf_main () {
            local _pwd=''${PWD}
            cd "$(dirname "''${1}")"
            clamdscan --config-file=${config.home.homeDirectory}/.config/clamav/clamd.conf -f "''${1}" -i -m --remove 
            cd ''${_pwd}
            return 0
          }
          function cut4dl_main () {
            local _i=0
            local _pwd=''${PWD}
            local _tmpdir=$(mktemp -d)
            cd ''${_pwd}
            local _abspath="$(realpath ''${1})"
            cd ''${_tmpdir}
            cut -d ',' -f 2 "''${_abspath}" | sed -e '1,2d' > req.txt
            while IFS= read -r line; do
              _origname=$(basename ''${line})
              _ext=''${_origname##*.}
              _i=$((_i+1))
              _i4=$(printf "%04d" "''${_i}")
              wget -O ''${_i4}.''${_ext} ''${line}
            done < req.txt
            rm -f req.txt
            cd ''${_pwd}
            clamscan ''${_tmpdir} -d ${config.home.homeDirectory}/.config/clamav/db -i --remove
            local _clamval=''${?}
            if [[ "$(uname)" == "Darwin" ]]; then
              if [[ ''${_clamval} -eq 0 ]]; then
                osascript -e "display notification \"clamscan succeeded.\" with title \"clamscan\" subtitle \"Succeeded!\" sound name \"Bell\""
                mv ''${_tmpdir} ${config.home.homeDirectory}/Downloads
              elif [[ ''${_clamval} -eq 1 ]]; then
                osascript -e "display notification \"clamscan found an infected file!\" with title \"clamscan\" subtitle \"Failed!\" sound name \"Basso\""
                sudo rm -rf ''${_tmpdir}
              elif [[ ''${_clamval} -eq 2 ]]; then
                osascript -e "display notification \"clamscan encountered errors. Check the logs.\" with title \"clamscan\" subtitle \"Failed!\" sound name \"Basso\""
                sudo rm -rf ''${_tmpdir}
              fi
            fi
            return 0
          }
          function flac2m4a_main () {
            for i in *.flac; do
              ffmpeg -i ''${i} -acodec alac -vcodec copy $(basename ''${i} .flac).m4a
            done
            return 0
          }
          function freshclam_main () {
            freshclam --config-file=${config.home.homeDirectory}/.config/clamav/freshclam.conf
            return 0
          }
          function gpa_main () {
            local _gh_dir="${config.home.homeDirectory}/Git"
            local _pwd="''${PWD}"
            cd "''${_gh_dir}"
            for i in */; do
              cd "''${i}"
              if [[ $(git fetch) ]]; then
                git pull
              fi
              cd ..
            done
            cd "''${_pwd}"
            return 0
          }
          function gpinit_main () {
            git remote add remote/main ''${1}
            git branch --set-upstream-to=remote/main main
            git pull remote/main main --ff-only
            git rebase
            git push
            return 0
          }
          function hmnews_main () {
            local _pwd=''${PWD}
            cd ${config.home.homeDirectory}/.config/home-manager
            if [[ "$(uname)" == "Darwin" ]]; then
              nix run home-manager/master -- news --flake .#$(whoami)@$(scutil --get ComputerName).local
            elif [[ "$(uname)" == "Linux" ]]; then
              nix run home-manager/master -- news --flake .#$(whoami)@$(cat /etc/hostname)
            fi
            cd "''${_pwd}"
            return 0
          }
          function iclean_main () {
            local _pwd=''${PWD}
            if [[ "$(uname)" == "Darwin" ]]; then
              cd "''${HOME}/Library/Mobile Documents"
              find . -type f -exec brctl evict {} \;
              cd ''${_pwd}
            else
              echo "Sorry, this function is for macOS Only."
              return 1
            fi
            return 0
          }
          function img2webp_main () {
            _pwd=''${PWD}
            cd "''${_pwd}"
            for i in *''${1}; do
              ffmpeg -i ''${i} -c:v libwebp -lossless 1 $(basename ''${i} ''${1}).webp
            done
            return 0
          }
          function itlbkup_main () {
            local _itl="${config.home.homeDirectory}/Music/Music/Music Library.musiclibrary"
            local _pwd="''${PWD}"
            if [[ "$(uname)" == "Darwin" ]]; then
              local _tmpdir=$(mktemp -d -p ${config.home.homeDirectory}/Downloads)
              if pgrep -la Music; then
                osascript -e 'tell application "Music" to quit'
              fi
              cp -pr "''${_itl}" "''${_tmpdir}"
              cd "''${_tmpdir}"
              7zz a -mmt=on -mx=9 -sdel itl.7z "Music Library.musiclibrary"
              local _szzval=''${?}
              if [[ "$(uname)" == "Darwin" ]]; then
                if [[ ''${_szzval} -eq 0 ]]; then
                  osascript -e "display notification \"Operation succeeded.\" with title \"7-Zip CLI\" subtitle \"Succeeded!\" sound name \"Bell\""
                elif [[ ''${_szzval} -eq 1 ]]; then
                  osascript -e "display notification \"Completed with Warnings.\" with title \"7-Zip CLI\" subtitle \"Failed!\" sound name \"Basso\""
                else
                  osascript -e "display notification \"7-Zip CLI encountered errors. Check the logs.\" with title \"7-Zip CLI\" subtitle \"Failed!\" sound name \"Basso\""
                fi
              fi
              cd ''${_pwd}
            else
              echo "Sorry, this function is for macOS Only."
              return 1
            fi
            return 0
          }
          function lsg_main () {
            local _pwd="''${PWD}"
            cd "''${1}"
            for i in */; do
              cd "''${i}"
              _gss=$(git status -s)
              if [[ ''${_gss} ]]; then
                echo "''${i}"
                git status -s
              fi
              cd ..
            done
            cd "''${_pwd}"
            return 0
          }
          function mdt_main () {
            markdown-toc --bullets "-" -i "''${1}"
            return 0
          }
          function mkdire_main () {
            for i in $(seq 1 ''${2}); do
              mkdir "emg__$(printf %01d ''${1})-$(printf %02d ''${i})"
            done
            return 0
          }
          function nixall_main () {
            local _pwd=''${PWD}
            cd ${config.home.homeDirectory}/.config/home-manager
            nix flake update
            nixupg_main
            cd "''${_pwd}"
            return 0
          }
          function nixupg_main () {
            local _pwd=''${PWD}
            cd ${config.home.homeDirectory}/.config/home-manager
            if [[ "$(uname)" == "Darwin" ]]; then
              nix run home-manager/master -- switch --flake .#$(whoami)@$(scutil --get ComputerName).local
              brew update
              sudo nix run nix-darwin -- switch --flake .#$(scutil --get ComputerName)
              codesign --force --deep --sign - "${config.home.homeDirectory}/Applications/Home Manager Apps/Cog.app"
            elif [[ "$(uname)" == "Linux" ]]; then
              nix run home-manager/master -- switch --flake .#$(whoami)@$(cat /etc/hostname)
            fi
            cd "''${_pwd}"
            return 0
          }
          function openanyway_main () {
            if [[ "$(uname)" == "Darwin" ]]; then
              xattr -d com.apple.quarantine ''${1}
            fi
            return 0
          }
          function pdf2png350_main () {
            pdftocairo -png -r 350 ''${1}
            return 0
          }
          function png2webp_main () {
            local _pwd=''${PWD}
            cd "''${_pwd}"
            for i in *.png; do
              ffmpeg -i "''${i}" -lossless 1 $(basename "''${i}" ''${i}).webp
            done
            return 0
          }
          function relogin_main () {
            exec ''${SHELL} -l
            return 0
          }
          function roscheck_main () {
            pgrep -q oahd && echo "Rosetta 2 is installed" || echo "Rosetta 2 is NOT installed"
            return 0
          }
          function rpds_main () {
            dd if=/dev/random of=${config.home.homeDirectory}/Downloads/tmp.img bs=1073741824 count="''${1}"
            return 0
          }
          function safarisave_main () {
            _tsv="${config.home.homeDirectory}/Downloads/$(date +"%Y-%m-%d_%H-%M-%S").tsv"
            if [[ "$(uname)" == "Darwin" ]]; then
              echo "U	T" > ''${_tsv}
              osascript -e{'set o to""','tell app"safari"','repeat with t in tabs of window 1','set o to o&url of t&"	"&name of t&"\n"',end,end,o} | sed \$d >> ''${_tsv}
            else
              echo "Sorry, this function is for macOS Only."
              return 1
            fi
            return 0
          }
          function ssddir_main () {
            if [[ "$(uname)" == "Darwin" ]]; then
              local _ssddir=$(sops -d --extract '["OSX_SSD_DIR"]' ~/.env)
            elif [[ "$(uname)" == "Linux" ]]; then
              local _ssddir=$(sops -d --extract '["LNX_SSD_DIR"]' ~/.env)
            fi
            if [[ ! -d ''${_ssddir} ]]; then
              echo "Please connect the SSD."
              exit 1
            fi
            echo ''${_ssddir}
            return 0
          }
          function urlfromtsv_main () {
            local _pwd=''${PWD}
            cd ''${_pwd}
            local _abspath="$(realpath ''${1})"
            cut -d '	' -f 2 "''${_abspath}" | sed -e '1,2d' > req.txt
            while IFS= read -r url; do
              if [[ "$(uname)" == "Darwin" ]]; then
                open -a "Safari" ''${url}
              fi
              sleep 1
            done < req.txt
            rm -f req.txt
            return 0
          }
          function urlfromtxt_main () {
            while IFS= read -r url; do
              if [[ "$(uname)" == "Darwin" ]]; then
                open -a "Safari" ''${url}
              fi
              sleep 1
            done < ''${1}
            return 0
          }
          function wav2flac_main () {
            for i in *.wav; do
              flac -8 -f ''${i}
            done
            return 0
          }
          function xcodereset_main () {
            sudo xcode-select --reset
            sudo rm -rf /Library/Developer/CommandLineTools
            sudo xcode-select --install
            return 0
          }
          export GPG_TTY=$(tty)
          if [[ "$(uname)" == "Darwin" ]]; then
            export SSH_AUTH_SOCK="${config.home.homeDirectory}/Library/Containers/com.bitwarden.desktop/Data/.bitwarden-ssh-agent.sock"
          fi
          if [[ "$(uname)" == "Darwin" ]]; then
            if [[ -x /Applications/BrightIntosh.app ]]; then
              alias brightintosh='open -a BrightIntosh && /Applications/BrightIntosh.app/Contents/Resources/cli.sh'
            fi
            if [[ -x ${config.home.homeDirectory}/Applications/DAISY.app ]]; then
              alias daisy='DAISY_ARCH=arm64 ${config.home.homeDirectory}/Applications/DAISY.app/Contents/MacOS/DAISY'
            fi
            if [[ -x ${config.home.homeDirectory}/Applications/MP4M.app ]]; then
              alias mp4m='${config.home.homeDirectory}/Applications/MP4M.app/Contents/MacOS/MP4M'
            elif [[ -x /Applications/MP4M.app ]]; then
              alias mp4m='/Applications/MP4M.app/Contents/MacOS/MP4M'
            fi
          fi
          source ~/.venv/bin/activate
          alias brewall='brew upgrade -y && brew upgrade --cask -g -y && brew doctor'
          alias cat='bat --paging=never'
          alias clamd='clamd_main'
          alias clamddl='clamddl_main'
          alias clamdf='clamdf_main'
          alias cut4dl='cut4dl_main'
          alias d2u='dos2unix'
          alias freshclam='freshclam_main'
          alias gaa='git add -A'
          alias gadf='git -C "${config.home.homeDirectory}/Git/dotfiles" add -N'
          alias gpa='gpa_main'
          alias hmnews='hmnews_main'
          alias img2webp='img2webp_main'
          alias itlbkup='itlbkup_main'
          alias less='bat'
          alias ls='eza --icons --group-directories-first'
          alias lsg='lsg_main'
          alias mdt='mdt_main'
          alias mpvreset='mpv --reset-on-next-file=all'
          alias nixall='nixall_main'
          alias nixfix='sudo nix-store --verify --check-contents --repair'
          alias nixupg='nixupg_main'
          alias openanyway='openanyway_main'
          alias pdf2png350='pdf2png350_main'
          alias png2webp='img2webp_main .png'
          alias relogin='relogin_main'
          alias roscheck='roscheck_main'
          alias rpds='rpds_main'
          alias safarisave='safarisave_main'
          alias smart='smartctl -a'
          alias ssddir='ssddir_main'
          alias sza='7zz a -mmt=on -mx=9 -sdel'
          alias urlfromtsv='urlfromtsv_main'
          alias urlfromtxt='urlfromtxt_main'
          alias vvim='vim -u NONE -N'
          alias wav2flac='wav2flac_main'
          alias xcodereset='xcodereset_main'
        '';
      };
    };
  };
}
