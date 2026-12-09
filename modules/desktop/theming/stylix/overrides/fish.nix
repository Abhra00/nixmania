{
  flake.modules.nixos.shell_fish = {
    config,
    lib,
    ...
  }: let
    cfg = config.stylix.enable or false;
    palette = config.lib.stylix.fish-palette.colors;

    themeLines = [
      "fish_color_normal --reset"
      "fish_color_command ${palette.syntax.command}"
      "fish_color_builtin ${palette.syntax.command}"
      "fish_color_function ${palette.syntax.command}"
      "fish_color_keyword ${palette.syntax.keyword}"
      "fish_color_quote ${palette.syntax.quote}"
      "fish_color_redirection ${palette.syntax.redirection}"
      "fish_color_end ${palette.syntax.end}"
      "fish_color_error ${palette.syntax.error}"
      "fish_color_param ${palette.syntax.param}"
      "fish_color_valid_path ${palette.syntax.valid_path} --underline"
      "fish_color_option ${palette.syntax.option}"
      "fish_color_comment ${palette.syntax.comment}"
      "fish_color_selection ${palette.selection.fg} --bold --background=${palette.selection.bg}"
      "fish_color_operator ${palette.syntax.operator}"
      "fish_color_escape ${palette.syntax.escape}"
      "fish_color_autosuggestion ${palette.syntax.autosuggestion}"
      "fish_color_cwd ${palette.prompt.cwd}"
      "fish_color_cwd_root ${palette.prompt.cwd_root}"
      "fish_color_user ${palette.prompt.user}"
      "fish_color_host ${palette.prompt.host}"
      "fish_color_host_remote ${palette.prompt.host_remote}"
      "fish_color_status ${palette.prompt.status}"
      "fish_color_cancel -r"
      "fish_color_search_match ${palette.search_match.fg} --background=${palette.search_match.bg}"
      "fish_color_history_current --bold"
      "fish_color_match --background=${palette.match.bg}"
      "fish_pager_color_progress ${palette.pager.progress.fg} --background=${palette.pager.progress.bg}"
      "fish_pager_color_background"
      "fish_pager_color_secondary_background"
      "fish_pager_color_prefix ${palette.pager.prefix} --bold --underline"
      "fish_pager_color_completion ${palette.pager.completion}"
      "fish_pager_color_description ${palette.pager.description}"
      "fish_pager_color_selected_background --background=${palette.pager.selected.bg}"
      "fish_pager_color_selected_prefix ${palette.pager.selected.prefix} --bold --underline"
      "fish_pager_color_selected_completion ${palette.pager.selected.completion}"
      "fish_pager_color_selected_description ${palette.pager.selected.description}"
      "fish_pager_color_secondary_prefix ${palette.pager.secondary.prefix}"
      "fish_pager_color_secondary_completion ${palette.pager.secondary.completion}"
      "fish_pager_color_secondary_description ${palette.pager.secondary.description}"
    ];
  in {
    hm.programs.fish.interactiveShellInit = lib.mkIf cfg (
      lib.concatMapStringsSep "\n" (line: "set -g ${line}") themeLines
    );
  };
}
