(function () {
  try {
    var pref = localStorage.getItem('quizrunde_theme');
    var dark =
      pref === 'dark' ||
      ((!pref || pref === 'system') &&
        window.matchMedia &&
        window.matchMedia('(prefers-color-scheme: dark)').matches);
    if (dark) document.documentElement.classList.add('dark');
  } catch (e) {}
})();
