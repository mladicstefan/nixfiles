{ modulesIn, ... }:
{
  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    users.djamla.imports = modulesIn ../home;
  };
}
