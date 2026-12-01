{ lib, ... }:
{
  options.idp.awsTools = lib.mkOption {
    type = lib.types.bool;
    default = true;
    description = ''
      Include the AWS CLI tooling (awscli, aws-vault, aws-iam-authenticator,
      ssm-session-manager-plugin). Only needed for deploy and ops work. To opt
      out locally, put `idp.awsTools = false;` in the gitignored
      devenv.local.nix.
    '';
  };
}
