/* Quackpocalypse app shell (added to app/dist/index.html by app/build-page.mjs; does nothing outside the store apps).
   Android back button: works like Esc in the game (pause in a run, back to the title from menus,
   close dialogs). On the title screen it sends the app to the background instead of closing it.
   During the Studio.grane intro (studio kit) back skips the intro. */
(function(){
  var C = window.Capacitor;
  if (!C || !C.isNativePlatform || !C.isNativePlatform()) return;
  document.documentElement.classList.add('in-app', 'app-' + C.getPlatform());
  // No text selection or copy/share menu on long press in the app (the game is played with long presses).
  var st = document.createElement('style');
  st.textContent = 'html.in-app,html.in-app *{-webkit-user-select:none;user-select:none;-webkit-touch-callout:none}' +
    'html.in-app input,html.in-app textarea{-webkit-user-select:text;user-select:text}';
  document.head.appendChild(st);
  var App = C.Plugins && C.Plugins.App;
  if (!App || C.getPlatform() !== 'android') return;
  function shown(id){ var e = document.getElementById(id); return !!e && !e.classList.contains('hidden'); }
  App.addListener('backButton', function(){
    // during the Studio.grane intro (studio kit) back just skips the intro
    if (window.Studio && Studio.intro && Studio.intro.active){ Studio.intro.end(); return; }
    // the Send feedback box (studio kit) closes first
    if (window.Studio && Studio.kitBack){ if (Studio.kitBack()) return; }
    else { var fb = document.getElementById('studioFeedback'); if (fb){ var c = fb.querySelector('.c'); if (c) c.click(); else fb.remove(); return; } }
    if (shown('scrTitle') && !shown('confirm')){ App.minimizeApp(); return; }
    window.dispatchEvent(new KeyboardEvent('keydown', { code: 'Escape', key: 'Escape', bubbles: true }));
  });
})();
