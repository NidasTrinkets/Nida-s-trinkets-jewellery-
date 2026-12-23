NIDA'S TRINKETS — STATIC WEBSITE + SUPABASE OWNER DASHBOARD
==========================================================

BRAND / CUSTOMER CONTACT
------------------------
Brand: Nida's Trinkets — Fine Jewellery & Accessories
WhatsApp: +91 83176 62701 (configured as 918317662701)
Email: nidahussain6567@gmail.com
Team login ID alias: Nibu786

FILES
-----
index.html          Customer website and Team Login dialog
styles.css          Responsive warm ivory / chocolate / champagne-gold design
app.js              Product catalogue, WhatsApp, sharing and Supabase team dashboard
config.js           Supabase public URL/key and contact configuration
assets/logo.webp    Brand logo
supabase-setup.sql  Database, RLS policies and product image bucket setup

PUBLISH WITH NETLIFY DROP
-------------------------
1. Extract the ZIP.
2. Open https://app.netlify.com/drop
3. Drag the extracted folder containing index.html onto the page.
4. Netlify publishes the customer-facing website.

CONNECT SUPABASE (REQUIRED FOR TEAM DASHBOARD)
----------------------------------------------
1. Create a Supabase project at https://supabase.com/dashboard.
2. Run all of supabase-setup.sql in SQL Editor.
3. In Project Settings > API, copy the Project URL and anon/public (or publishable) key.
4. Paste those two values into config.js. Do not use a service_role or secret key.
5. In Supabase Authentication > Users, create an account with the owner email shown above and set a fresh password.
6. The Team Login form accepts either the team ID alias Nibu786 or the owner email. The alias maps to the owner email in config.js. Supabase still validates the password.
7. Redeploy the folder to Netlify after editing config.js.

SECURITY NOTE
-------------
No password is stored in this website's source code. Create/change the password only in Supabase Authentication. Because a password was shared in chat, do not reuse it; set a new unique password in Supabase. Keep Supabase Row Level Security enabled and never expose the service-role key.

WHATSAPP BOOKING
----------------
Product enquiry buttons open WhatsApp with the product name, product code, listed price and product URL prefilled. No online payment is collected; the owner confirms orders directly.

IMPORTANT
---------
- Sample catalogue items are shown until Supabase is connected. Replace them with real products/photos in Team Login.
- The dashboard's product management and photo uploads require Supabase setup and an authenticated owner account.
- This project uses a browser-loaded Supabase SDK; it does not need npm, Vite or a GitHub Actions workflow.
- Check the site on desktop and mobile after publishing.
