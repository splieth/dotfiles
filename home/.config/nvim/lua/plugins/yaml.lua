-- Kubernetes schemas for YAML files in typical manifest locations
return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        yamlls = {
          settings = {
            yaml = {
              schemas = {
                kubernetes = { "*.k8s.yaml", "k8s/**/*.yaml", "kubernetes/**/*.yaml", "manifests/**/*.yaml" },
              },
            },
          },
        },
      },
    },
  },
}
