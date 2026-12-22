{
  networking.nftables = {
    tables.microvm = {
      family = "inet";
      content = builtins.readFile ./host-services.nft;
    };
    preCheckRuleset = "sed 's/skuid microvm/skuid nobody/g' -i ruleset.conf";
  };
}
