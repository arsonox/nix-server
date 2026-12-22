{
  lib,
  ...
}:

{
  services.journald = {
    settings.Journal = {
      Storage = lib.mkForce "persistent";
      SystemMaxUse = lib.mkForce "2G";
      SystemMaxFileSize = lib.mkForce "200M";
      MaxRetentionSec = "1month";
    };
  };
}
