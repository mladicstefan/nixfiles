{
  services.journald.settings.Journal = {
    Storage = "persistent";
    MaxRetentionSec = "90day";
    SystemMaxUse = "2G";
  };
}
