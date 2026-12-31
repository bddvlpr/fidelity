{
  users.users.nali = {
    isNormalUser = true;
    extraGroups = [
      "wheel"
      "dialout"
      "plugdev"
      "media"
    ];

    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIMmUG+ZnN1QuFIuH2z/be9lCv0EJAVqLJoesKqxphIar nali@catalina"
    ];
  };
}
