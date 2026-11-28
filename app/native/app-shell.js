/* Quackpocalypse app shell (added to index.html by app/scripts/prepare.sh, only inside the store apps).
   Android back button: works like Esc in the game (pause in a run, back to the title from menus,
   close dialogs). On the title screen it sends the app to the background instead of closing it. */
(function(){
  var C = window.Capacitor;
  if (!C || !C.isNativePlatform || !C.isNativePlatform()) return;
  document.documentElement.classList.add('in-app', 'app-' + C.getPlatform());
  var App = C.Plugins && C.Plugins.App;
  if (!App || C.getPlatform() !== 'android') return;
  function shown(id){ var e = document.getElementById(id); return !!e && !e.classList.contains('hidden'); }
  App.addListener('backButton', function(){
    if (shown('scrTitle') && !shown('confirm')){ App.minimizeApp(); return; }
    window.dispatchEvent(new KeyboardEvent('keydown', { code: 'Escape', key: 'Escape', bubbles: true }));
  });
})();
