{
  flake.modules.nixos.cli_prune-logs = {pkgs, ...}: let
    prune-logs = pkgs.writeShellApplication {
      name = "prune-logs";
      # sudo is deliberately not listed: it must be the setuid wrapper from
      # /run/wrappers/bin, which writeShellApplication leaves on PATH.
      runtimeInputs = with pkgs; [
        coreutils
        findutils
        gawk
        gnugrep
        systemd
      ];
      text = ''
        APPLY=0
        KEEP="1s"

        usage() {
          cat <<'USAGE'
        prune-logs: clear persisted logs.

        Dry run by default. Nothing is removed unless you pass --yes.

          prune-logs            show what would be removed and how much space
          prune-logs --yes      actually remove it
          prune-logs --keep 3d  keep the last 3 days of journal (default: keep nothing)

        Touches only: journald, coredumps, nix build logs, non-journal files under
        /var/log, and *.log files under ~/.local/state. Never /nix/store or dotfiles.
        USAGE
        }

        while (($#)); do
          case "$1" in
            --yes | -y) APPLY=1 ;;
            --keep)
              KEEP="''${2:?--keep needs a value, e.g. 3d}"
              shift
              ;;
            -h | --help)
              usage
              exit 0
              ;;
            *)
              echo "unknown option: $1" >&2
              exit 2
              ;;
          esac
          shift
        done

        if [[ $EUID -eq 0 ]]; then
          echo "run as your normal user; sudo is used only where needed" >&2
          exit 1
        fi

        if ((APPLY)); then
          echo "== APPLYING (journal keep: $KEEP) =="
        else
          echo "== DRY RUN (pass --yes to apply) =="
        fi

        human() { numfmt --to=iec --suffix=B "''${1:-0}" 2>/dev/null || echo "''${1:-0}B"; }
        sum_bytes() { awk '{s+=$1} END {print s+0}'; }
        report() { printf '  %-34s %10s\n' "$1" "$(human "$2")"; }
        journal_usage() { journalctl --disk-usage 2>/dev/null | grep -oE '[0-9]+(\.[0-9]+)?[BKMGT]' | tail -1 || true; }

        TOTAL=0
        add() { TOTAL=$((TOTAL + $1)); }

        echo
        echo "[journal]"
        echo "  current usage: $(journal_usage)"
        if ((APPLY)); then
          sudo journalctl --rotate
          sudo journalctl --vacuum-time="$KEEP"
        else
          echo "  would run: journalctl --rotate && journalctl --vacuum-time=$KEEP"
        fi

        echo
        echo "[coredumps]"
        core_dir=/var/lib/systemd/coredump
        b=$(sudo find "$core_dir" -mindepth 1 -type f -printf '%s\n' 2>/dev/null | sum_bytes)
        report "$core_dir" "$b"
        add "$b"
        if ((APPLY)) && [[ -d $core_dir ]]; then
          sudo find "$core_dir" -mindepth 1 -type f -delete
        fi

        echo
        echo "[nix build logs]"
        nix_log=/nix/var/log/nix/drvs
        b=$(sudo find "$nix_log" -type f -printf '%s\n' 2>/dev/null | sum_bytes)
        report "$nix_log" "$b"
        add "$b"
        if ((APPLY)) && [[ -d $nix_log ]]; then
          sudo find "$nix_log" -type f -delete
          sudo find "$nix_log" -mindepth 1 -type d -empty -delete
        fi

        echo
        echo "[/var/log, excluding journal]"
        b=$(sudo find /var/log -type f -not -path '/var/log/journal/*' -printf '%s\n' 2>/dev/null | sum_bytes)
        report "/var/log/*" "$b"
        add "$b"
        if ((APPLY)); then
          # rotated/compressed copies are deleted; live *.log files are truncated
          # because daemons may still hold them open.
          sudo find /var/log -type f -not -path '/var/log/journal/*' \
            \( -name '*.gz' -o -name '*.xz' -o -name '*.zst' -o -name '*.[0-9]' \) -delete
          sudo find /var/log -type f -not -path '/var/log/journal/*' -name '*.log' -exec truncate -s 0 {} +
        fi

        echo
        echo "[user logs under ~/.local/state]"
        state="$HOME/.local/state"
        if [[ -d $state ]]; then
          b=$(find "$state" -type f \( -name '*.log' -o -name '*.log.[0-9]*' -o -name '*.log.old' \) \
            -printf '%s\n' 2>/dev/null | sum_bytes)
          report "$state/**/*.log" "$b"
          add "$b"
          if ((APPLY)); then
            find "$state" -type f \( -name '*.log' -o -name '*.log.[0-9]*' -o -name '*.log.old' \) -delete
          fi
        else
          echo "  (none)"
        fi

        echo
        printf 'Total (excluding journal): %s\n' "$(human "$TOTAL")"
        if ((APPLY)); then
          echo "Journal now: $(journal_usage)"
        else
          echo "Nothing was changed."
        fi
      '';
    };
  in {
    hm.home.packages = [prune-logs];
  };
}
