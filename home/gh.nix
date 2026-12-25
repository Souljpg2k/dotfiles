{
  programs.gh = {
    enable = true;
    gitCredentialHelper.enable = true;
    settings = {
      git_protocol = "ssh";
      editor = "nvim";
      prompt = "enabled";
      aliases = {
        co = "pr checkout";
        pv = "pr view";
        deploy = "workflow run deploy.yml";
        runs = "run list --workflow deploy.yml";
        watch = "run watch";
        web = "repo view --web";
      };
    };
  };
}
