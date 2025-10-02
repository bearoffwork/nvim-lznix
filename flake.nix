{
  description = "Neovim plugins flake";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };
  outputs = {nixpkgs, ...}: let
    supportedSystems = ["x86_64-linux" "x86_64-darwin" "aarch64-linux" "aarch64-darwin"];
    forAllSystems = nixpkgs.lib.genAttrs supportedSystems;
    nixpkgsFor = forAllSystems (system: import nixpkgs {inherit system;});
  in {
    packages = forAllSystems (
      system: let
        pkgs = nixpkgsFor.${system};

        startPlugins = with pkgs.vimPlugins; [
          nvim-treesitter
          lz-n
          plenary-nvim
          tokyonight-nvim
          catppuccin-nvim

          # neo-tree-nvim
          # nui-nvim # neotree
          # nvim-web-devicons # neotree
        ];

        optPlugins = with pkgs.vimPlugins; [
          telescope-nvim
          oil-nvim
          mini-nvim
          nvim-lspconfig
          blink-cmp
          lazydev-nvim
          conform-nvim
        ];

        mkPluginMap = plugins:
          builtins.listToAttrs (map (
              plugin: {
                name = plugin.pname or (builtins.baseNameOf plugin);
                value = plugin;
              }
            )
            plugins);

        startPluginMap = mkPluginMap startPlugins;
        optPluginMap = mkPluginMap optPlugins;
      in {
        default = pkgs.stdenv.mkDerivation {
          pname = "nvim-pack";
          version = "0.1.0";
          src = null;

          inherit startPlugins optPlugins;

          buildInputs = startPlugins ++ optPlugins;

          installPhase = let
            mkLink = plugins: toPath:
              pkgs.lib.concatStringsSep "\n" (pkgs.lib.mapAttrsToList (
                  name: pluginPath: let
                    # Check if name actually contains a forward slash (path separator)
                    dirPath =
                      if builtins.match ".*/.*" name != null
                      then builtins.dirOf name
                      else "";
                  in
                    if dirPath != ""
                    then ''
                      mkdir -p "${toPath}/${dirPath}"
                      ln -sf "${pluginPath}" "${toPath}/${name}"
                    ''
                    else ''
                      ln -sf "${pluginPath}" "${toPath}/${name}"
                    ''
                )
                plugins);
          in ''
            mkdir -p $out/plugins/start
            mkdir -p $out/plugins/opt
            # Link start plugins (auto-loaded)
            ${mkLink startPluginMap "$out/plugins/start"}
            # Link opt plugins (manually loaded)
            ${mkLink optPluginMap "$out/plugins/opt"}
          '';
          dontUnpack = true;
          dontBuild = true;
        };
      }
    );
  };
}
