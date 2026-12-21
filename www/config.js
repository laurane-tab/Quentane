// Réglages de l'app.
// Synchronisation (Supabase, gratuit) : Project Settings > API.
// Laissez vide pour fonctionner sans : tout reste alors sur chaque appareil.
// Le code secret commun ne va PAS ici (le site est public) : on le tape dans l'app,
// onglet « Vus », une fois sur chaque téléphone.
window.CINECLUB_CONFIG = {
  supabaseUrl: "https://qsqcpbzhtmrcwbmvpzte.supabase.co",
  supabaseAnonKey: "sb_publishable_Uh9t13lp-N9OtIVvaouJIg_-Y9cFO95", // clé publique, faite pour être dans le site
  // Optionnel : URL d'un titles.json hébergé ailleurs (ex. GitHub) pour mettre
  // la liste à jour sans republier l'app. Vide = le titles.json de l'app.
  titlesUrl: ""
};
