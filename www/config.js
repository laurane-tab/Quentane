// Réglages de l'app. Laissez vide pour fonctionner sans synchronisation
// (les coches « On l'a vu » restent alors sur chaque appareil).
window.CINECLUB_CONFIG = {
  // Supabase (gratuit) : Project Settings > API
  supabaseUrl: "",        // ex. "https://abcd1234.supabase.co"
  supabaseAnonKey: "",    // la clé « anon public »
  // Un code secret que vous choisissez tous les deux (long, impossible à deviner)
  coupleCode: "",         // ex. "laurane-quentin-7f3k9p2x"
  // Optionnel : URL d'un titles.json hébergé ailleurs (ex. GitHub) pour mettre
  // la liste à jour sans republier l'app. Vide = le titles.json de l'app.
  titlesUrl: ""
};
