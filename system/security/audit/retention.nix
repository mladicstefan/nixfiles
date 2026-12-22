{
  security.auditd.settings = {
    log_group = "root";
    log_format = "ENRICHED";
    flush = "INCREMENTAL_ASYNC";
    freq = 50;
    max_log_file = 32;
    num_logs = 99;
    max_log_file_action = "ROTATE";
    space_left_action = "SYSLOG";
    admin_space_left_action = "SUSPEND";
    disk_full_action = "SUSPEND";
    disk_error_action = "SUSPEND";
  };
}
