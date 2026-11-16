{ lib, pkgs, ... }:
# This is my postgresstack service for convenient on/off behavior
{
  services.postgresql = {
    enable = true;
    package = pkgs.postgresql_16;
    port = 5433;
    dataDir = "/var/lib/postgresql/16";
    enableTCPIP = true;

    authentication = pkgs.lib.mkOverride 10 ''
      local   all   all                 trust
      host    all   all   127.0.0.1/32  trust
      host    all   all   ::1/128       trust
    '';

    initialScript = pkgs.writeText "pg-init.sql" ''
      CREATE ROLE anzu WITH LOGIN SUPERUSER;
    '';

    ensureDatabases = [ "hexploit" ];
    ensureUsers = [
      {
        name = "hexploit";
        ensureDBOwnership = true;
      }
    ];
  };

  systemd.targets.postgresql.wantedBy = lib.mkForce [ ];

  systemd.targets.postgresstack = {
    description = "PostgreSQL stack (on‑demand)";
    wants = [ "postgresql.target" ];
    after = [ "postgresql.target" ];
    wantedBy = lib.mkForce [ ];
  };
}
