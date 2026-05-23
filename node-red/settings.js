module.exports = {
  uiPort: process.env.PORT || 1880,
  uiHost: process.env.NODE_RED_UI_HOST || "127.0.0.1",
  flowFile: "flows/flows.json",
  flowFilePretty: true,
  credentialSecret: process.env.NODE_RED_CREDENTIAL_SECRET || false,
  functionGlobalContext: {},
  logging: {
    console: {
      level: "info",
      metrics: false,
      audit: false,
    },
  },
  editorTheme: {
    projects: {
      enabled: false,
    },
  },
};
