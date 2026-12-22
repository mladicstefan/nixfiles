{
  services.journald.settings.Journal = {
    Storage = "persistent";
    MaxRetentionSec = "4month";
    SystemMaxUse = "2G";
  };
}
