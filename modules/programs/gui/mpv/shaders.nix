{
  ...
}:

{
  zen.programs.gui.mpv.shaders = {
    provides =
      let
        shaders = pkgs: "${pkgs.mpv-shim-default-shaders}/share/mpv-shim-default-shaders/shaders";

        keyToValue =
          lib:
          lib.generators.toKeyValue {
            mkKeyValue = key: val: "${key} no-osd change-list glsl-shaders ${val}";
          };
      in
      {
        nixzoid.homeManagerNixos =
          {
            pkgs,
            lib,
            ...
          }:
          {
            programs.mpv.extraInput = keyToValue lib {
              "CTRL+1" =
                ''set "${shaders pkgs}/Anime4K_Clamp_Highlights.glsl:${shaders pkgs}/Anime4K_Restore_CNN_VL.glsl:${shaders pkgs}/Anime4K_Upscale_CNN_x2_VL.glsl:${shaders pkgs}/Anime4K_AutoDownscalePre_x2.glsl:${shaders pkgs}/Anime4K_AutoDownscalePre_x4.glsl:${shaders pkgs}/Anime4K_Upscale_CNN_x2_M.glsl"; show-text "Anime4K: Mode A (HQ)"'';
              "CTRL+2" =
                ''set "${shaders pkgs}/Anime4K_Clamp_Highlights.glsl:${shaders pkgs}/Anime4K_Restore_CNN_Soft_VL.glsl:${shaders pkgs}/Anime4K_Upscale_CNN_x2_VL.glsl:${shaders pkgs}/Anime4K_AutoDownscalePre_x2.glsl:${shaders pkgs}/Anime4K_AutoDownscalePre_x4.glsl:${shaders pkgs}/Anime4K_Upscale_CNN_x2_M.glsl"; show-text "Anime4K: Mode B (HQ)"'';
              "CTRL+3" =
                ''set "${shaders pkgs}/Anime4K_Clamp_Highlights.glsl:${shaders pkgs}/Anime4K_Upscale_Denoise_CNN_x2_VL.glsl:${shaders pkgs}/Anime4K_AutoDownscalePre_x2.glsl:${shaders pkgs}/Anime4K_AutoDownscalePre_x4.glsl:${shaders pkgs}/Anime4K_Upscale_CNN_x2_M.glsl"; show-text "Anime4K: Mode C (HQ)"'';
              "CTRL+4" =
                ''set "${shaders pkgs}/Anime4K_Clamp_Highlights.glsl:${shaders pkgs}/Anime4K_Restore_CNN_VL.glsl:${shaders pkgs}/Anime4K_Upscale_CNN_x2_VL.glsl:${shaders pkgs}/Anime4K_Restore_CNN_M.glsl:${shaders pkgs}/Anime4K_AutoDownscalePre_x2.glsl:${shaders pkgs}/Anime4K_AutoDownscalePre_x4.glsl:${shaders pkgs}/Anime4K_Upscale_CNN_x2_M.glsl"; show-text "Anime4K: Mode A+A (HQ)"'';
              "CTRL+5" =
                ''set "${shaders pkgs}/Anime4K_Clamp_Highlights.glsl:${shaders pkgs}/Anime4K_Restore_CNN_Soft_VL.glsl:${shaders pkgs}/Anime4K_Upscale_CNN_x2_VL.glsl:${shaders pkgs}/Anime4K_AutoDownscalePre_x2.glsl:${shaders pkgs}/Anime4K_AutoDownscalePre_x4.glsl:${shaders pkgs}/Anime4K_Restore_CNN_Soft_M.glsl:${shaders pkgs}/Anime4K_Upscale_CNN_x2_M.glsl"; show-text "Anime4K: Mode B+B (HQ)"'';
              "CTRL+6" =
                ''set "${shaders pkgs}/Anime4K_Clamp_Highlights.glsl:${shaders pkgs}/Anime4K_Upscale_Denoise_CNN_x2_VL.glsl:${shaders pkgs}/Anime4K_AutoDownscalePre_x2.glsl:${shaders pkgs}/Anime4K_AutoDownscalePre_x4.glsl:${shaders pkgs}/Anime4K_Restore_CNN_M.glsl:${shaders pkgs}/Anime4K_Upscale_CNN_x2_M.glsl"; show-text "Anime4K: Mode C+A (HQ)"'';

              "CTRL+7" = ''set "${shaders pkgs}/ArtCNN_C4F32.glsl"; show-text "ArtCNN: C4F32"'';

              "CTRL+0" = ''clr ""; show-text "GLSL shaders cleared"'';
            };
          };

        hackerx.homeManagerNixos =
          {
            pkgs,
            lib,
            ...
          }:
          {
            programs.mpv.extraInput = keyToValue lib {
              "CTRL+1" =
                ''set "${shaders pkgs}/Anime4K_Clamp_Highlights.glsl:${shaders pkgs}/Anime4K_Restore_CNN_M.glsl:${shaders pkgs}/Anime4K_Upscale_CNN_x2_M.glsl:${shaders pkgs}/Anime4K_AutoDownscalePre_x2.glsl:${shaders pkgs}/Anime4K_AutoDownscalePre_x4.glsl:${shaders pkgs}/Anime4K_Upscale_CNN_x2_S.glsl"; show-text "Anime4K: Mode A (Fast)"'';
              "CTRL+2" =
                ''set "${shaders pkgs}/Anime4K_Clamp_Highlights.glsl:${shaders pkgs}/Anime4K_Restore_CNN_Soft_M.glsl:${shaders pkgs}/Anime4K_Upscale_CNN_x2_M.glsl:${shaders pkgs}/Anime4K_AutoDownscalePre_x2.glsl:${shaders pkgs}/Anime4K_AutoDownscalePre_x4.glsl:${shaders pkgs}/Anime4K_Upscale_CNN_x2_S.glsl"; show-text "Anime4K: Mode B (Fast)"'';
              "CTRL+3" =
                ''set "${shaders pkgs}/Anime4K_Clamp_Highlights.glsl:${shaders pkgs}/Anime4K_Upscale_Denoise_CNN_x2_M.glsl:${shaders pkgs}/Anime4K_AutoDownscalePre_x2.glsl:${shaders pkgs}/Anime4K_AutoDownscalePre_x4.glsl:${shaders pkgs}/Anime4K_Upscale_CNN_x2_S.glsl"; show-text "Anime4K: Mode C (Fast)"'';
              "CTRL+4" =
                ''set "${shaders pkgs}/Anime4K_Clamp_Highlights.glsl:${shaders pkgs}/Anime4K_Restore_CNN_M.glsl:${shaders pkgs}/Anime4K_Upscale_CNN_x2_M.glsl:${shaders pkgs}/Anime4K_Restore_CNN_S.glsl:${shaders pkgs}/Anime4K_AutoDownscalePre_x2.glsl:${shaders pkgs}/Anime4K_AutoDownscalePre_x4.glsl:${shaders pkgs}/Anime4K_Upscale_CNN_x2_S.glsl"; show-text "Anime4K: Mode A+A (Fast)"'';
              "CTRL+5" =
                ''set "${shaders pkgs}/Anime4K_Clamp_Highlights.glsl:${shaders pkgs}/Anime4K_Restore_CNN_Soft_M.glsl:${shaders pkgs}/Anime4K_Upscale_CNN_x2_M.glsl:${shaders pkgs}/Anime4K_AutoDownscalePre_x2.glsl:${shaders pkgs}/Anime4K_AutoDownscalePre_x4.glsl:${shaders pkgs}/Anime4K_Restore_CNN_Soft_S.glsl:${shaders pkgs}/Anime4K_Upscale_CNN_x2_S.glsl"; show-text "Anime4K: Mode B+B (Fast)"'';
              "CTRL+6" =
                ''set "${shaders pkgs}/Anime4K_Clamp_Highlights.glsl:${shaders pkgs}/Anime4K_Upscale_Denoise_CNN_x2_M.glsl:${shaders pkgs}/Anime4K_AutoDownscalePre_x2.glsl:${shaders pkgs}/Anime4K_AutoDownscalePre_x4.glsl:${shaders pkgs}/Anime4K_Restore_CNN_S.glsl:${shaders pkgs}/Anime4K_Upscale_CNN_x2_S.glsl"; show-text "Anime4K: Mode C+A (Fast)"'';

              "CTRL+7" = ''set "${shaders pkgs}/ArtCNN_C4F16.glsl"; show-text "ArtCNN: C4F16"'';

              "CTRL+0" = ''clr ""; show-text "GLSL shaders cleared"'';
            };
          };
      };
  };
}
