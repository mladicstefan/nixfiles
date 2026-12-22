{
  security.apparmor.includes."abstractions/base" = builtins.readFile ./store-libraries.local;
}
