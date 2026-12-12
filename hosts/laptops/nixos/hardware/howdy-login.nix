{ config, ... }:

{
  # Plasma Login Manager defines a custom PAM stack with a password fallback.
  security.pam.services.plasmalogin.rules.auth.howdy = {
    order = config.security.pam.services.plasmalogin.rules.auth.login.order - 10;
    control = "sufficient";
    modulePath = "${config.services.howdy.package}/lib/security/pam_howdy.so";
  };
}
