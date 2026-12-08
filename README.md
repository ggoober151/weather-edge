# Weather Edge

Compares National Weather Service and global-model forecasts with Polymarket US weather-market odds, lists medium-risk trades where the forecast disagrees with the price, and can place small trades automatically within your spending caps.

**Open the app:** https://ggoober151.github.io/weather-edge/

- Runs entirely in your browser. There is no server, and nothing is sent anywhere except the weather services and Polymarket US.
- Your Polymarket US API key is entered in Settings. It stays in your browser and is only used to sign requests to Polymarket.
- Starts in Paper mode (simulated trades). Live mode places real orders: $3 per trade and $20 total by default.
- Trades only while the tab is open.
- Optional email + password accounts (Supabase) save settings, trades and history, so they follow you to any browser. The API key is encrypted in your browser with your password before it's saved. See `supabase-setup.sql`. To turn accounts on, put your Supabase project URL and publishable key in `window.WE_CLOUD` near the top of `index.html`.

Not financial advice. Forecasts can be wrong, and you can lose money you spend.
