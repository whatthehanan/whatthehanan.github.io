/** `cf deploy dist` reads the Worker's name and 404 handling from here. */
export default {
  worker: {
    name: "tablehatch",
    compatibilityDate: "2026-12-17",
    assets: { notFoundHandling: "404-page" },
  },
};
