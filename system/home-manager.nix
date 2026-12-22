{ modulesIn, unstable, ... }:
{
  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    extraSpecialArgs = { inherit unstable; };
    users.djamla.imports = modulesIn ../home;
  };
}
