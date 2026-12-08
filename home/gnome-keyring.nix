{ lib, pkgs, ... }:

let
  unencryptedKeyring = pkgs.writeText "Default_keyring.keyring" ''
    [keyring]
    display-name=Default keyring
    ctime=0
    mtime=0
    lock-on-idle=false
    lock-after=false
  '';

  defaultKeyringPointer = pkgs.writeText "default" "Default_keyring";

  installIfMissing = name: source: ''
    if [ ! -e "$keyrings/${name}" ]; then
      ${pkgs.coreutils}/bin/install -m600 ${source} "$keyrings/${name}"
    fi
  '';
in
{
  home.activation.createUnencryptedKeyring = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    keyrings="''${XDG_DATA_HOME:-$HOME/.local/share}/keyrings"
    ${pkgs.coreutils}/bin/install -d -m700 "$keyrings"
    ${installIfMissing "Default_keyring.keyring" unencryptedKeyring}
    ${installIfMissing "default" defaultKeyringPointer}
  '';
}
