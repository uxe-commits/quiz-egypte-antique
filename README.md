# Quiz Égypte antique — mode multijoueur

Le site conserve le quiz de 20 questions et ajoute un mode animateur/joueurs synchronisé en temps réel.

## Mise en route gratuite

1. Crée un projet gratuit sur https://supabase.com/ (région Europe si possible).
2. Dans **SQL Editor**, colle le contenu de `supabase-schema.sql` et exécute-le.
3. Dans **Project Settings → API**, copie le Project URL et la clé **anon / publishable** (jamais la clé `service_role`).
4. Dans `multiplayer.html`, remplace `YOUR_SUPABASE_URL` et `YOUR_SUPABASE_ANON_KEY` par ces deux valeurs.
5. Active GitHub Pages dans le dépôt : **Settings → Pages → Deploy from a branch → main → /(root) → Save**.
6. Ouvre `https://uxe-commits.github.io/quiz-egypte-antique/multiplayer.html`.

## Jouer

- L'animateur clique sur « Créer une partie » et partage le code à 6 chiffres.
- Chaque joueur saisit le code et un pseudo.
- L'animateur lance le quiz ; les joueurs répondent sur leur téléphone.
- 20 secondes par question ; points = 10 + secondes restantes pour une bonne réponse.
- Le classement et le podium sont calculés automatiquement.

## Important : limites de cette première version

- Projet de démonstration pour un petit groupe (environ 2 à 30 joueurs).
- La clé anon est publique par conception. Les politiques SQL sont volontairement permissives pour simplifier le MVP : une personne technique pourrait modifier des scores ou envoyer des données. Ne pas utiliser pour des compétitions à enjeu ni stocker de données personnelles.
- L'animateur doit rester connecté pendant la partie : c'est lui qui valide les réponses et fait avancer les questions.
- Supabase gratuit a des quotas ; le service peut mettre en veille les projets inactifs.
- Pour une version publique robuste, il faudra déplacer la validation et le calcul des scores côté serveur et restreindre les politiques RLS.

## Dépannage

Si les boutons sont désactivés, les deux valeurs Supabase ne sont pas encore renseignées. Si les tables ne se mettent pas à jour en direct, vérifie que les trois tables figurent dans la publication `supabase_realtime`.
