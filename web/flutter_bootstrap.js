{{flutter_js}}
{{flutter_build_config}}

_flutter.loader.load({
  onEntrypointLoaded: async function (engineInitializer) {
    const appRunner = await engineInitializer.initializeEngine({
      hostElement: document.querySelector('#app'),
      // Characters the bundled fonts lack show as boxes instead of being fetched
      // from an outside host. The engine appends the font it wants after the "?",
      // so every request gets this bundled font and is not retried.
      fontFallbackBaseUrl: 'assets/assets/fonts/Roboto-Regular.ttf?missing=',
    });
    await appRunner.runApp();
  },
});
