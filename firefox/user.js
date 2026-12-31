// Lets Firefox read chrome/userChrome.css (needed for the black interface).
user_pref("toolkit.legacyUserProfileCustomizations.stylesheets", true);

// ---- Simplify ----
// No bookmarks bar.
user_pref("browser.toolbars.bookmarks.visibility", "never");
// New tab page: no sponsored tiles, no Pocket stories, no "recent activity" rows.
user_pref("browser.newtabpage.activity-stream.showSponsored", false);
user_pref("browser.newtabpage.activity-stream.showSponsoredTopSites", false);
user_pref("browser.newtabpage.activity-stream.feeds.section.topstories", false);
user_pref("browser.newtabpage.activity-stream.feeds.section.highlights", false);
// Address bar: no sponsored or trending suggestions.
user_pref("browser.urlbar.suggest.quicksuggest.sponsored", false);
user_pref("browser.urlbar.suggest.trending", false);
// Plain black new tab: no wallpaper (the look itself is in chrome/userContent.css).
user_pref("browser.newtabpage.activity-stream.newtabWallpapers.wallpaper", "");
user_pref("browser.newtabpage.activity-stream.showSearch", false);
user_pref("browser.newtabpage.activity-stream.showWeather", false);
user_pref("browser.newtabpage.activity-stream.widgets.enabled", false);
user_pref("browser.newtabpage.activity-stream.logowordmark.alwaysVisible", false);
// Dark everywhere, whatever the system says.
user_pref("browser.theme.toolbar-theme", 0);
user_pref("browser.theme.content-theme", 0);
