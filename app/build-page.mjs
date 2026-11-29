// Builds the app page app/dist/index.html from ../index.html (the web game, with the studio kit inside):
//   - the Google Fonts link is replaced by the local fonts, built into the file as data: URLs
//     (the iOS app gets one file; the app works offline and loads nothing from Google),
//   - app-shell.js is added (no text selection on long press; Android back button).
// Used by the studio kit's iOS build ("app" in studio.config.json).   node app/build-page.mjs
import { readFileSync, writeFileSync, mkdirSync } from 'node:fs';
import { dirname, join } from 'node:path';
import { fileURLToPath } from 'node:url';

const here = dirname(fileURLToPath(import.meta.url));
let s = readFileSync(join(here, '..', 'index.html'), 'utf8');
const css = readFileSync(join(here, 'fonts', 'fonts.css'), 'utf8')
  .replace(/url\(fonts\/([^)]+\.woff2)\)/g, (m, f) =>
    'url(data:font/woff2;base64,' + readFileSync(join(here, 'fonts', f)).toString('base64') + ')');
const before = s.length;
s = s.replace(/<link rel="preconnect" href="https:\/\/fonts\.googleapis\.com">\s*/g, '')
     .replace(/<link rel="preconnect" href="https:\/\/fonts\.gstatic\.com"[^>]*>\s*/g, '')
     .replace(/<link rel="stylesheet" href="https:\/\/fonts\.googleapis\.com\/css2[^"]*">/, '<style>\n' + css + '</style>');
if (s.length === before || /fonts\.googleapis/.test(s)) { console.error('Could not replace the Google Fonts link in index.html'); process.exit(1); }
const shell = readFileSync(join(here, 'native', 'app-shell.js'), 'utf8');
s = s.replace(/<\/body>/i, '<script>\n' + shell + '</script>\n</body>');
mkdirSync(join(here, 'dist'), { recursive: true });
writeFileSync(join(here, 'dist', 'index.html'), s);
console.log('app/dist/index.html ready (' + Math.round(s.length / 1024) + ' KB, fonts built in, app shell)');
