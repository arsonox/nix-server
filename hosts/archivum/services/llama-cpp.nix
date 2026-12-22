{
  pkgs,
  ...
}:

{
  services.llama-cpp = {
    enable = true;
    package = pkgs.llama-cpp-vulkan;
    settings = {
      models-dir = "/mnt/tank/models";
      host = "127.0.0.1";
      port = 8084;
      n-gpu-layers = 99;
      ctx-size = 8192;
      # llama-server 1.0 replaced --mlock with --load-mode
      load-mode = "mmap+mlock";
    };
  };

  systemd.tmpfiles.rules = [
    "d /mnt/tank/models 0755 nox users -"
  ];

  systemd.services.llama-cpp = {
    requires = [ "mnt-tank.mount" ];
    after = [ "mnt-tank.mount" ];
    onFailure = [ "notify-failure@%n.service" ];
    serviceConfig.LimitMEMLOCK = "infinity";
  };
}
