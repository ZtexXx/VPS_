#!/bin/bash
set -e

PANEL_PATH="/var/www/pterodactyl"

echo ":snowflake: Installing Cold Theme..."

# Go to panel path
cd $PANEL_PATH

# Backup CSS if not already
[ -f resources/css/app.css.bak ] || cp resources/css/app.css resources/css/app.css.bak

# Make Cold Theme CSS
cat > resources/css/cold.css <<'EOF'
body {
  background: linear-gradient(135deg, #0f2027, #203a43, #2c5364) !important;
  color: #e0f7fa !important;
  font-family: 'Poppins', sans-serif;
}

.navbar {
  background: rgba(0, 173, 239, 0.9) !important;
  backdrop-filter: blur(6px);
}

.btn-primary {
  background: linear-gradient(45deg, #00c6ff, #0072ff) !important;
  border: none !important;
  color: white !important;
  transition: 0.3s;
}
.btn-primary:hover {
  background: linear-gradient(45deg, #0072ff, #00c6ff) !important;
}

.card {
  background: rgba(255, 255, 255, 0.08) !important;
  border-radius: 12px !important;
  box-shadow: 0 4px 20px rgba(0, 255, 255, 0.2);
  backdrop-filter: blur(10px);
}

a {
  color: #80dfff !important;
}
a:hover {
  color: #b3ecff !important;
}

/* Footer Signature */
footer::after {
  content: " :snowflake: Made by ZatexXx :snowflake:";
  display: block;
  text-align: center;
  color: #80dfff;
  font-size: 13px;
  margin-top: 10px;
}

/* Servers Page Signature */
div[class*="server-row"]:last-child::after {
  content: ":zap: Powered by ColdLabs :zap:";
  display: block;
  text-align: center;
  color: #4dd0e1;
  font-weight: bold;
  font-size: 15px;
  margin-top: 20px;
  animation: coldglow 2s infinite alternate;
}

@keyframes coldglow {
  from { text-shadow: 0 0 5px #4dd0e1, 0 0 10px #80dfff; }
  to { text-shadow: 0 0 15px #80dfff, 0 0 30px #b3ecff; }
}
EOF

# Inject Cold theme in main.ts
if ! grep -q "cold.css" resources/scripts/main.ts; then
  echo "import '../css/cold.css';" >> resources/scripts/main.ts
fi

# Build theme
yarn build:production
php artisan view:clear
php artisan cache:clear

echo ":white_check_mark: Cold Theme Installed! Refresh your panel :snowflake:"
echo ":snowflake: Made by ZatexXx | Powered by ColdLabs :snowflake:"
