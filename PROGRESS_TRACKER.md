# COVI — progression iOS native

## Boutique COVI 2.0 — Arrivages photo

- Capture en série et import groupé, avec sauvegarde locale à chaque photo et reprise de la file par origine.
- Analyse Studio lors de la vérification de chaque fiche. Confirmation manuelle des prix et quantités, protection contre une double entrée de stock à la reprise.
- `032d2ba` : capture en série et import de 450 photos maximum, files persistantes par établissement et origine, création reprise avec un identifiant stable.
- `07e63bc` et `66b5355` : droits propriétaire/responsable relus avant chaque réception, historique des coûts réservé aux rôles autorisés, tests de révocation et changement de rôle.
- `8e80452` : scénario de capture Arrivages intégré à la navigation de diagnostic.
- `ef646ed` : fin de capture gérée après confirmation de fin de l’opération caméra, y compris en cas d’erreur.
- Diagnostic macOS [45877890499](https://github.com/yarobkl/COVI/actions/runs/45877890499) réussi sur `ef646ed` : **143 XCTest, zéro échec**, compilations Debug et Release pour simulateur, captures iPhone et iPad. Capture du nouvel écran Arrivages inspectée dans le diagnostic [45875670303](https://github.com/yarobkl/COVI/actions/runs/45875670303), 33 images produites.
- `2412a66` : distinction entre coût inconnu et coût nul confirmé, conservée par le miroir CloudKit. **153 XCTest sans échec**. [GitHub Actions](https://github.com/yarobkl/COVI/actions/runs/45937968779)
- Restent à réaliser : essai de la caméra en série sur iPhone physique, traitement automatique des fiches en arrière-plan, vrais lots commerciaux avec coûts et variantes, synchronisation des médias et conservation à J+30. Aucun nouvel envoi TestFlight. Les fichiers de captures en attente sont locaux et exclus de la sauvegarde de l’appareil.

## Boutique COVI 2.0 — Scan en caisse et Studio

- Le diagnostic macOS du premier lot Scan/Studio a réussi les XCTest, la compilation Release pour simulateur et les captures iPhone/iPad.
- Recherche locale par photo dans Vendre, avec sélection manuelle d’un article disponible et maintien de la recherche textuelle.
- Studio recentre le sujet détouré en conservant ses proportions et l’original. Essais visuels sur des vêtements réels et mesures des temps de recherche sur de gros catalogues restent à réaliser.

### Recherche photo en caisse

- Le concept « Trois écrans, une expérience fluide » a été relu.
  Dans Vendre, le bouton de reconnaissance figure à droite du champ
  de recherche et ouvre une comparaison photo/catalogue.
- La feuille SwiftUI montre la photo analysée, puis les articles
  disponibles avec leur prix et leur stock catalogue. Le commerçant
  choisit la fiche et confirme avant l’ajout d’une unité au panier.
- Sur `bef987f`, Debug, Release et **151 XCTest sans échec**.
  Le diagnostic utilise Vision sur une image synthétique et une
  photo de catalogue isolée. Il ouvre la feuille réelle, affiche
  le résultat et sélectionne la fiche pour la capture.
  [GitHub Actions](https://github.com/yarobkl/COVI/actions/runs/45918257137)
- Les [captures iPhone](https://github.com/yarobkl/COVI/actions/runs/45918257137/artifacts/15163907047)
  ont été comparées au concept. Le bouton de reconnaissance est à droite
  du champ de recherche. La feuille montre le visuel analysé, une
  chemise à 18 000 FCFA, quatre unités disponibles et l’action fixe
  « Confirmer et ajouter ». La maquette montre un panneau court au-dessus
  du catalogue. La feuille native est plus haute et affiche la photo de
  recherche séparément. L’illustration de test sert au contrôle du rendu.
- La prise de vue, le choix manuel et l’ajout effectif au panier restent
  à essayer sur iPhone physique, avec des photos de vêtements réels.

## Reprise exécutée — 26 novembre 2026, matin

Base vérifiée `766dc77` sur `feature/covi-2-native`. Les recherches de contexte
confirment la Caisse Salon comme prochain écran, après Clients et Fiche client.
La planche `6155DBBE-144F-4B98-BC2A-001713D39598(1).jpeg` a été récupérée
et inspectée. Le build technique 1.0.13 (10051) reste distinct de COVI 2.0.

### Changements enregistrés

- `6b12ff0`, `e2786d4`, `cb2f057`, `3dd831c` : Caisse Salon regroupée en
  ticket et règlement, import d'un rendez-vous, modification du ticket dans
  une feuille native et confirmation fixe. Montant exact en entier vérifié
  à nouveau à la confirmation ; espèces reçues enregistrées et monnaie
  affichée. Rejet des montants insuffisants ou d'un panier dont le prix a changé.
- `5007612` : Catalogue Salon avec onglets Prestations/Produits, recherche,
  ajout dans une feuille et accès aux fiches existantes. Relecture du rôle
  propriétaire/responsable avant création, modification de prix, inventaire
  ou suspension. Un responsable révoqué ou devenu caissier perd ces droits.
- `656e40b` : export de toutes les pages du reçu vérifié en PNG, partage par
  les outils natifs iOS, PDF conservé. Fichiers image temporaires protégés et
  nettoyés après fermeture du partage. Aucun paiement créé par un partage.
- `924c8ab` : captures des deux écrans Salon ajoutées sur iPhone standard,
  iPhone accessibilité XXXL et iPad simulateur. Ces scénarios utilisent
  exclusivement des données synthétiques en mémoire ; aucun compte réel.
- `e2786d4`, `7229f3c` : autorité backend privée renforcée : contrôle d'une
  session Auth existante, liée au bon compte et non expirée, révocation
  d'adhésion relue, et limite de trois établissements actifs, sérialisée
  entre créations concurrentes. Aucun droit public supplémentaire.

### Preuves backend vérifiées

- [PostgreSQL 17, assertions d'autorité](https://github.com/yarobkl/COVI/actions/runs/45766928675)
  réussi ; journal `139729946649`, message `PASS: team authority assertions`.
- [PostgreSQL 17, limite concurrente](https://github.com/yarobkl/COVI/actions/runs/45767340961)
  réussi ; job `139731307702`. Deux connexions concurrentes : la troisième
  création réussit, la quatrième est refusée, exactement trois espaces actifs.
- Les mêmes assertions SQL ont été exécutées localement sous PostgreSQL
  embarqué PGlite ; cela ne remplace pas l'instance Supabase hébergée.
- Les tests utilisent un schéma Auth minimal synthétique dans une base jetable.
  `backend/tests/bootstrap.sql` ne doit jamais être appliqué à Supabase.
- Le 26 novembre, le projet historique COVI `bmbwmwgfzrijglzcgjut` répond
  de nouveau `ACTIVE_HEALTHY`. Son historique contient 82 migrations et
  ne contient pas `20261125220000_team_authority`. Seule la branche Supabase `main` est
  visible pour ce projet. La référence de préproduction `stcsjwxmmxnjwisqkudz` reste inaccessible au connecteur.
  La vérification a été faite en lecture seule. Apple/Google, invitations
  et synchronisation d’équipe restent à intégrer.
  Le 27 novembre, le contrôle en lecture seule confirme que le projet
  COVI est actif et que sa seule branche visible est `main`. L’accès
  au projet de préproduction reste refusé.

### Preuves visuelles et diagnostics récupérés

- `3dd831c`, [diagnostics complets](https://github.com/yarobkl/COVI/actions/runs/45767753580) :
  Debug, **123 XCTest, zéro échec**, Release et 15 captures iPhone réussis.
  Journaux `139732687256` lus, artefact `15093397829` récupéré.
- `924c8ab`, [diagnostics avec iPad et accessibilité](https://github.com/yarobkl/COVI/actions/runs/45767849103) :
  Debug, **123 XCTest, zéro échec**, Release et 19 captures produits.
  Journaux `139733001937` lus, artefact `15093597494` récupéré et inspecté.
- Comparaison iPhone à `6155DBBE` : ticket de Mireille, total de 30 000 FCFA,
  choix du moyen et bouton fixe visibles. Le montant reçu de 35 000 et la
  monnaie de 5 000 sont présents sur iPad ; sur iPhone standard la monnaie
  est sous la zone visible. Le nom de compte est hors capture.
- Le catalogue montre ses deux types, leurs compteurs réels, la recherche,
  trois prestations et leurs prix. Écarts : photos/durées absentes du modèle,
  style des onglets, densité et navigation complète à vérifier.
- Les premières captures révèlent un titre de catalogue trop large et un
  symbole produit inexistant. Correctif `f64afc2` : titre inline, symbole
  `shippingbox`, prestation avant produit, nom de ligne plus compact.
- Sur iPhone XXXL, la disposition horizontale coupe les mots et montants.
  Correctif `060e8ee` : dispositions verticales aux tailles d'accessibilité,
  icônes décoratives fixes et bouton « Encaisser » plus court ; la confirmation
  conserve le montant exact. Nouveau diagnostic à contrôler avant validation.
- La capture iPad confirme les onglets natifs en haut, les deux cartes et le
  bouton fixe. Elle ne valide pas les interactions tactiles ni une orientation
  différente. Aucune conformité complète des 46 écrans n'est annoncée.
- La collecte des captures prend plusieurs minutes. `fdd1def` borne désormais
  chaque commande longue du simulateur à 120 secondes et conserve les images
  partielles en cas d'échec. Les diagnostics antérieurs ont finalement livré
  leurs artefacts ; aucun blocage du code n'a été déduit de la seule lenteur.

### Rapports du Salon

- La planche `57D4B495` a été inspectée. La période se choisit depuis
  l’en-tête, le bandeau distingue prestations et revente, et l’activité
  de l’équipe affiche les tickets, les rendez-vous et les commissions
  enregistrés. Les sommes du rapport s’agrègent en décimal exact sans
  modifier les données historiques.
- Sur `2873f2c`, Debug, **123 XCTest sans échec**, Release et 20 captures
  ont réussi ([GitHub Actions](https://github.com/yarobkl/COVI/actions/runs/45772162190)).
  Le parcours Plus → Rapports est visible sur [iPhone simulé](https://github.com/yarobkl/COVI/actions/runs/45772162190/artifacts/15094329691).
  La comparaison à `57D4B495` confirme le bandeau, les trois collaborateurs
  et les commissions. Les données synthétiques donnent 268 000 FCFA,
  dont 224 000 de prestations et 44 000 de revente, ainsi que 89 600 FCFA
  de commissions. Le bouton natif ne montrait que le chevron.
- Sur `dc92b81`, Debug, Release, **123 XCTest sans échec** et les 20 captures
  ont réussi ([GitHub Actions](https://github.com/yarobkl/COVI/actions/runs/45774535872)).
  La [nouvelle capture iPhone](https://github.com/yarobkl/COVI/actions/runs/45774535872/artifacts/15096597367)
  a été comparée à `57D4B495`. « nov. 2026 » est visible dans la capsule,
  les libellés distinguent un ticket et deux tickets et les chiffres restent
  exacts. Les cartes sont plus hautes que sur la planche et le récapitulatif
  des commissions occupe une carte supplémentaire. Le changement de période
  et les contrôles d’accès aux rapports restent à vérifier sur appareil.
- Le suivi des absences et les demandes publiques représentées par la
  planche restent à intégrer. Leur statut ne peut pas être déduit
  d’un rendez-vous non encaissé.

- Les planches `D2C012FF` (Plus et Paramètres du Salon) et `A30B3A65`
  (Équipe et Rapports service du Restaurant) ont été retrouvées et vérifiées
  par leur contenu. Après Plus et Paramètres, poursuivre les écrans Restaurant de la planche `A30B3A65`.

### Salon — Absences dans l’agenda et le rapport

- La planche `57D4B495` (SHA-256 `d586dc35…`) place le compteur et le
  taux d’absence sous l’activité de l’équipe. Sur `5a266ca`, le
  propriétaire, un responsable ou un coiffeur actif peut confirmer
  une absence depuis un rendez-vous terminé et ouvert. L’agenda
  conserve le rendez-vous et journalise l’action avec son auteur.
  La caisse exclut les absences des rendez-vous à encaisser.
- Le taux porte sur les rendez-vous clôturés de la période, encaissés
  ou marqués absents. Les annulations, passages spontanés et rendez-vous
  encore ouverts sont exclus. Le miroir opérationnel transporte la date
  d’absence et conserve l’état lors du rejeu d’un ancien enregistrement
  compatible. Les décisions contradictoires restent des conflits.
- [Diagnostics de `5a266ca`](https://github.com/yarobkl/COVI/actions/runs/46015398661)
  réussis en Debug et Release, **164 XCTest sans échec** et 60 captures.
  Les tests couvrent le rôle révoqué, le rendez-vous futur ou encaissé,
  l’enregistrement sans doublon et le rejeu sur un second magasin SwiftData.
- Les [captures iPhone simulé](https://github.com/yarobkl/COVI/actions/runs/46015398661/artifacts/15207271005)
  ont été comparées à `57D4B495`. À taille standard, la carte d’absences
  s’affiche sous les commissions, avec une absence sur quatre rendez-vous
  clôturés et un taux de 25 % calculé à partir du scénario. À taille XXXL,
  le début du rapport est lisible et le compteur se trouve plus bas.
  L’action de confirmation et le défilement VoiceOver restent à essayer
  sur iPhone physique. Les demandes publiques restent ouvertes.
- Sur `abfcbd4`, **164 XCTest sans échec**, Debug, Release et 60 captures.
  Le test de migration ouvre un magasin SQLite avec les anciens modèles,
  conserve le rendez-vous encaissé et son reçu, puis enregistre et relit
  une absence après réouverture. Le rapport de cette révision a été
  revu en taille standard et XXXL.
  [GitHub Actions](https://github.com/yarobkl/COVI/actions/runs/46015687275)
  · [Captures](https://github.com/yarobkl/COVI/actions/runs/46015687275/artifacts/15207253504)

### Salon — Détail des absences et fiches clients

- Sur `89b8594`, la carte « Absences clients » ouvre les rendez-vous
  marqués absents de la période choisie. La liste affiche les clients,
  les prestations connues, les créneaux et les collaborateurs. Elle
  reste dans la navigation du rapport.
- La planche `C0053217` montre un filtre Absences, une pastille dans le
  répertoire et un compteur sur la fiche. Les trois reprennent les
  absences explicitement enregistrées. Les visites encaissées restent
  comptées et le filtre RDV à venir reste indépendant.
- [Diagnostics de `89b8594`](https://github.com/yarobkl/COVI/actions/runs/46024648620)
  réussis en Debug et Release, avec **164 XCTest sans échec** et
  64 captures. Les [captures](https://github.com/yarobkl/COVI/actions/runs/46024648620/artifacts/15211864748)
  comparées à `57D4B495` et `C0053217` montrent le chevron du rapport,
  une absence dans le détail, le filtre qui isole Cédric avec deux
  absences et la fiche de Mireille à zéro. En XXXL, les capsules
  défilantes masquaient le filtre actif.
- Sur `0eb1131`, le menu natif affiche « Absences » en entier en XXXL
  et la ligne de Cédric conserve sa pastille. Le détail du rapport
  montre le client, la prestation, la date et le collaborateur en
  taille standard et XXXL. Sur la fiche XXXL, le compteur d’absences
  demande de défiler. Les interactions sur appareil et la fidélité
  restent à traiter ou vérifier.
  [GitHub Actions](https://github.com/yarobkl/COVI/actions/runs/46028308054)
  a validé Debug, Release et **164 XCTest sans échec**.
  [64 captures](https://github.com/yarobkl/COVI/actions/runs/46028308054/artifacts/15214451723)

### Plus et Paramètres

- La référence `D2C012FF` a été vérifiée. Plus ouvre Paramètres depuis
  la carte du profil ou la section Système et affiche le nombre réel
  d’espaces locaux actifs du propriétaire. Les réglages regroupent
  le délai d’inactivité, les accès PIN, la ville, la devise, les moyens
  reçus en caisse et l’état du compte iCloud. La déconnexion est dans
  Paramètres, avec confirmation et conservation des données locales.
- Les captures de Plus et Paramètres utilisent un profil et deux
  établissements synthétiques. Sur [`f201df9`](https://github.com/yarobkl/COVI/actions/runs/45781831876),
  Debug, Release et **123 XCTest sans échec** ont réussi. La [capture de Plus](https://github.com/yarobkl/COVI/actions/runs/45781831876/artifacts/15098539393)
  confirme la carte du profil, le compteur 2/3 et les sections de gestion
  et de système. Les lignes sont plus hautes que sur la planche. Le scénario
  Paramètres n’a pas atteint sa destination. Le correctif utilise une route
  typée commune pour Paramètres et Rapports et resserre les cartes.
- Sur `457b750`, les journaux confirment Debug, Release et **123 XCTest
  sans échec** ([GitHub Actions](https://github.com/yarobkl/COVI/actions/runs/45783741110)).
  Les [captures iPhone de Plus et Paramètres](https://github.com/yarobkl/COVI/actions/runs/45783741110/artifacts/15100957009)
  ont été comparées à `D2C012FF`. Plus montre le profil, le compteur
  2/3, les accès du salon et les trois premières lignes système.
  Paramètres affiche le délai de 2 min, les accès PIN, la règle de
  remboursement, le commerce et la liste de moyens disponibles dans la
  caisse. Les lignes sont plus hautes, la barre d’onglets reste visible
  dans Paramètres et la déconnexion demande de défiler. L’en-tête de compte
  et les statuts iCloud réels sont hors de la capture.
- Les 20 captures iPhone, dont deux en taille d’accessibilité XXXL,
  ont été conservées. Le scénario complet a dépassé le délai de 18 min
  pendant les étapes iPad. L’artefact n’inclut aucune capture iPad de cette
  révision. Le [diagnostic suivant du même code](https://github.com/yarobkl/COVI/actions/runs/45787970552/artifacts/15102533650) a livré les 22 captures, dont Caisse et Catalogue sur iPad simulé. Les interactions avec les réglages et la déconnexion restent à vérifier sur appareil.
- Les états réels de synchronisation et les paiements activés par espace
  devront être vérifiés avec les fonctions métier correspondantes. La règle
  actuelle des remboursements est affichée sans commande de désactivation.

### Rapports service du Restaurant

- La planche `A30B3A65` a été inspectée. Rapports service place le mois
  dans l’en-tête, le montant net dans le bandeau et les moyens de règlement
  dans la carte d’activité. Le journal CSV conserve les règlements du mois.
- Les montants sont agrégés en décimal exact. Les moyens externes hors
  Mobile Money sont comptés séparément, tout comme les remboursements
  enregistrés. Le ticket moyen utilise les commandes de table clôturées
  avec un règlement dans la période. Les incidents de service restent à
  intégrer au modèle.
- Un test couvre la séparation des moyens, le mois, l’établissement et
  les sommes supérieures à la plage d’un entier 64 bits. Un diagnostic
  ouvre le rapport depuis Plus.
- Sur `9924829`, Debug, Release et **124 XCTest sans échec**, dont le
  cas du rapport Restaurant, ont réussi avec 23 captures
  ([GitHub Actions](https://github.com/yarobkl/COVI/actions/runs/45793932860)).
- La [capture iPhone](https://github.com/yarobkl/COVI/actions/runs/45793932860/artifacts/15105577928)
  a été comparée à `A30B3A65`. Le mois, le bandeau net et brut, les
  pourcentages par moyen, les tickets de table et le bouton d’export sont
  visibles. Les données de test donnent 356 000 FCFA brut, 4 500 FCFA de
  remboursement et 351 500 FCFA net. Les autres moyens représentent
  10 000 FCFA et apparaissent sur leur propre ligne. Les cartes sont plus
  hautes, la barre d’onglets reste visible et les incidents ne sont pas
  représentés. La première capture a révélé une icône d’espèces absente.
  Le correctif emploie le symbole de billet et décline le nombre de tickets.
- Sur `fefe079`, la [nouvelle capture sur simulateur iPhone](https://github.com/yarobkl/COVI/actions/runs/45799016253/artifacts/15108775726)
  confirme les deux icônes de billet et le libellé « 2 tickets de table ».
  Debug, Release et **124 XCTest sans échec** ont réussi sur cette
  révision. Les 21 captures iPhone ont été conservées. Le lancement de
  l’iPad a dépassé 120 secondes, ce qui a fait échouer la phase de captures
  complète. Le changement de mois et l’export restent à essayer sur appareil.

### Équipe et accès du Restaurant

- La planche `A30B3A65` a été inspectée. Depuis Plus, la liste présente
  le propriétaire et les adhésions actives du restaurant. Le détail
  reprend les écrans réellement autorisés et l’état du PIN sur l’iPhone.
  Les réglages du propriétaire restent accessibles via une action dédiée.
- L’écran utilise la politique de navigation existante. Le rôle Caissier
  n’ouvre encore que Plus en Restaurant. L’activation de son flux
  d’encaissement et les invitations par backend restent à intégrer.
- Un test couvre la liste des onglets par rôle. Le scénario iPhone
  comprend quatre membres actifs et une adhésion inactive.
- Sur `3f8b9e9`, Debug et Release compilent, **125 XCTest passent
  sans échec**, dont le test des onglets Restaurant, et 24 captures sont
  disponibles ([GitHub Actions](https://github.com/yarobkl/COVI/actions/runs/45804213643)).
  La [capture iPhone](https://github.com/yarobkl/COVI/actions/runs/45804213643/artifacts/15109313137)
  a été comparée à `A30B3A65`. Les quatre lignes, les badges de rôle
  et les états PIN locaux sont visibles. L’adhésion inactive est absente.
  La carte de réglages et l’ordre alphabétique diffèrent de la planche.
  L’action Inviter dépend encore de l’intégration du backend et les
  interactions administrateur et responsable restent à vérifier sur appareil.
- Les planches `A2188A03` (Cuisine, Encaissement partiel, Incident) et
  `683EE982` (Gestion de la carte, Stock boissons) ont été retrouvées et
  vérifiées par leur contenu. Reprise visuelle sur Cuisine.

### Cuisine du Restaurant

- La planche `A2188A03` a été inspectée. Cuisine affiche le nombre de
  tickets par état, groupe les lignes par table, montre le délai depuis
  l’envoi et ordonne les tickets du plus ancien au plus récent. L’identité
  affichée est celle de l’ouverture de la table lorsqu’elle est connue.
- Les actions par ticket ou par ligne passent par les contrôles existants
  du service. Le traitement groupé valide toutes les lignes avant leur
  changement et écrit une trace par ligne dans la même transaction.
- Le test de régression vérifie le rejet d’un groupe périmé ou dupliqué.
  Le diagnostic iPhone ouvre Cuisine avec trois tables actives.
- Sur `ef01312`, les compilations Debug et Release, **126 XCTest sans
  échec** dont le nouveau test Cuisine et les 25 captures ont réussi
  ([GitHub Actions](https://github.com/yarobkl/COVI/actions/runs/45812714632)).
  La [capture iPhone](https://github.com/yarobkl/COVI/actions/runs/45812714632/artifacts/15114762515)
  a été comparée à `A2188A03`. Elle montre trois tickets à préparer,
  un prêt, un servi, deux lignes regroupées pour la table 01 et les
  délais de 12, 7 et 2 minutes. L’en-tête global est hors capture,
  et les cartes sont plus hautes que dans la planche. Le basculement
  de filtre et les boutons restent à vérifier sur appareil physique.
- La prise en charge distincte, les délais d’urgence, le paiement partiel
  et les incidents présentés sur la planche restent à intégrer.

### Prise en charge des tickets Cuisine

- La planche `A2188A03` distingue les tickets reçus et pris en charge.
  Une nouvelle ligne reste « Reçu » jusqu’à l’appui du personnel
  autorisé. Les lignes prises en charge peuvent ensuite être marquées
  prêtes, puis servies. Les actions par ligne et par groupe restent
  disponibles, avec journalisation de la première prise en charge.
- La file « À préparer » conserve les lignes reçues et en préparation.
  L’indication « Urgent » apparaît après dix minutes sans prise en
  charge. Ce seuil reprend les âges de la planche comme repère de
  départ. Les tickets prêts restent dans « Prêts ».
- Le format CloudKit garde le statut historique et transporte un
  indicateur facultatif pour les lignes reçues. Une ligne ancienne
  « En cuisine » reste en préparation. Les tests vérifient le format
  miroir et le refus d’un événement reçu après la prise en charge.
- Sur `6f4fce3`, le [diagnostic GitHub](https://github.com/yarobkl/COVI/actions/runs/45900641946)
  a réussi en Debug et Release avec **149 XCTest sans échec** (journal
  `140185276913`). Les 37 captures incluent Cuisine sur iPhone simulé
  et Salon sur iPad simulé.
- Les [captures Cuisine](https://github.com/yarobkl/COVI/actions/runs/45900641946/artifacts/15156845558)
  ont été comparées à `A2188A03`. Table 01 affiche « Reçu · 12 min »,
  « Urgent » et « Prendre en charge ». Table 03 affiche « Pris en
  charge » et « Marquer prêt ». « Marquer servi » apparaît dans
  l’onglet Prêts. Les cartes sont plus hautes, l’en-tête global est
  absent dans ces captures et les états pris en charge et prêt
  n’affichent pas l’âge montré sur la planche.
- Le panneau Incident, les interactions et l’accessibilité sur appareil
  physique ainsi que la synchronisation CloudKit entre versions
  restent à vérifier.

### Densité des cartes Cuisine

- Le panneau Cuisine de `A2188A03` place le nom de table et l’état
  sur la même ligne. La carte SwiftUI reprend cette disposition pour
  un ticket à état unique. Les lignes d’états différents gardent leur
  propre section et leur action. La taille de texte d’accessibilité
  place le bandeau d’état sous le nom de table.
- Sur `009a495`, Debug, Release et **149 XCTest sans échec**. Le
  journal `140205304688` confirme aussi 38 captures iPhone/iPad.
  [GitHub Actions](https://github.com/yarobkl/COVI/actions/runs/45906783529)
- Les [captures iPhone](https://github.com/yarobkl/COVI/actions/runs/45906783529/artifacts/15159361527)
  comparées à `A2188A03` et au rendu précédent montrent les trois
  cartes de la file en entier, avec l’état à droite du nom de table.
  Le bouton « Marquer servi » reste visible dans Prêts. Au réglage
  d’accessibilité XXXL, les filtres s’empilent, le nom et le badge sont
  lisibles et un défilement est nécessaire pour atteindre les actions.
- L’en-tête global et l’âge depuis la mise en préparation ou à l’état
  prêt restent à rapprocher de la planche. La capture utilise des
  tickets à état unique. Les tickets à états mixtes et les
  interactions VoiceOver et tactiles sur appareil restent à vérifier.

### Nombre de tickets actifs dans Cuisine

- Sur `9fa8b37`, Cuisine affiche le nombre de commandes en attente,
  en préparation ou prêtes. Une commande qui figure dans deux
  filtres compte une fois. À très grande taille, le compteur
  rejoint le contenu défilant pour laisser de la place au texte.
- Les scénarios ouvrent Cuisine et Prêts via l’en-tête commun,
  avec un établissement de démonstration et une session locale.
  Le test ouvre Prêts, sert la ligne et vérifie que la commande
  reste active tant que ses autres lignes restent à préparer.
  [Cinq XCUITest sans échec](https://github.com/yarobkl/COVI/actions/runs/46176705054/job/141076937416)
- Les [captures iPhone de Cuisine et Prêts](https://github.com/yarobkl/COVI/actions/runs/46176705054/artifacts/15276846855)
  comparées à `A2188A03` montrent le sélecteur d’établissement,
  le compteur réel de trois commandes et le statut iCloud local.
  Les trois cartes de la file restent visibles en taille standard.
  À XXXL, les trois filtres empilés repoussent les détails de la
  première carte sous la barre inférieure. Le correctif suivant
  les regroupe dans un menu natif à cette taille.
  [Debug, Release et 165 XCTest sans échec](https://github.com/yarobkl/COVI/actions/runs/46176705054/job/141076937202)
- Sur `2feb3cd`, le menu indique le filtre sélectionné et son
  compteur. En XXXL, la [capture](https://github.com/yarobkl/COVI/actions/runs/46178988729/artifacts/15277737154)
  montre le compteur global, le menu « À préparer (3) », le nom
  Table 01 et l’auteur de la commande. Le reste de la carte
  demande de défiler. En taille standard, les trois filtres et
  les trois cartes restent visibles. La capture Prêts affiche
  toujours un ticket prêt et trois commandes actives.
- La planche `A2188A03` présente le statut réseau en haut. Le
  scénario utilise le statut réel du compte local et affiche
  « iCloud non activé ». Les durées des états « Pris en charge »
  et « Prêt », le choix du menu XXXL en interaction et l’essai
  physique restent à vérifier ou à réaliser.
  [165 XCTest et compilations Debug et Release](https://github.com/yarobkl/COVI/actions/runs/46178988729/job/141084038817)
  et [5 XCUITest](https://github.com/yarobkl/COVI/actions/runs/46178988729/job/141084038665)
  sans échec.
- La planche `A2188A03` montre « Pris en charge · 7 min » et « Prêt ·
  2 min ». Le code enregistre maintenant la date du dernier changement
  d'état de chaque ligne lors de sa transition autorisée et affiche
  l'âge de cet état dans Cuisine. Le miroir CloudKit transporte cette
  date de façon facultative : un ancien ticket sans horodatage garde
  son libellé sans durée inventée. Les scénarios simulés fixent
  explicitement les âges de 7 et 2 minutes de la planche.
- La [première vérification](https://github.com/yarobkl/COVI/actions/runs/46181760120)
  a compilé Debug et réussi les cinq XCUITest, mais un des 165 XCTest a
  échoué : le nouveau test rejouait un événement CloudKit ancien avec
  un contenu modifié sous le même identifiant, justement refusé par le
  journal. Le test a été corrigé sans affaiblir ce contrôle. Sur le
  [second lancement](https://github.com/yarobkl/COVI/actions/runs/46182518419),
  Debug, Release, 165 XCTest et cinq XCUITest ont réussi sans échec.
  L'[artefact iPhone](https://github.com/yarobkl/COVI/actions/runs/46182518419/artifacts/15279011928)
  a été téléchargé et son SHA-256 `2c73bb53e3fed5aafe2724d309d8e3d15c58a8e394a33cd40c7a01dfd25b1275`
  vérifié. Les captures Cuisine, Prêts et XXXL ont été comparées à la
  planche `A2188A03` (SHA-256 `a9465b6161adcec6fca0aee277017bb519de70d38f5ebe905e37ab047e0a6d9d`).
  « Reçu · 12 min », « Pris en charge · 7 min » et « Prêt · 2 min »
  s'affichent avec les couleurs correspondantes. La capture standard
  montre les deux premières cartes entièrement, mais la troisième
  passe sous la barre basse ; la planche montre trois cartes entières.
  Le scénario affiche trois commandes actives et le vrai statut iCloud
  local, alors que les chiffres et « En ligne » de la planche sont
  illustratifs. À XXXL, la première carte et sa durée demandent de
  défiler. L'écran Cuisine complet n'est donc pas déclaré conforme ;
  l'essai sur iPhone physique et le filtre XXXL restent à faire.
- Sur `85c85a2`, les cartes Cuisine rapprochent l'auteur du nom de table
  et regroupent les plats d'un même ticket sur une ligne compacte à
  taille standard. La version d'accessibilité conserve les lignes et
  l'auteur séparés. Un XCUITest mesure la seconde action « Prendre en
  charge » et refuse qu'elle passe sous la barre d'onglets.
- Le [diagnostic GitHub Actions](https://github.com/yarobkl/COVI/actions/runs/46188783368)
  a réussi les compilations Debug et Release, **165 XCTest et 5
  XCUITest sans échec**. L'[artefact iPhone](https://github.com/yarobkl/COVI/actions/runs/46188783368/artifacts/15280314611)
  a été téléchargé et son SHA-256
  `546ccf67538668407c450b72682ca134b2a3673e8983cfc4df3a07464a8970a4`
  vérifié. La capture standard montre maintenant les trois cartes,
  leurs durées et leurs actions entièrement au-dessus de la barre
  basse, comme la structure de `A2188A03`. La vue Prêts conserve son
  ticket et son action. À XXXL, le menu et le début du premier ticket
  restent visibles, avec défilement nécessaire pour les actions.
- Évaluation Cuisine sur simulateur : fidélité 3/4, cohérence 4/4,
  lisibilité 4/4, interactions 4/4, accessibilité 3/4, soit **18/20**.
  La densité des tickets est validée avec des écarts mineurs. Le menu
  XXXL tactile et l'essai sur iPhone physique empêchent encore de
  déclarer l'écran entier terminé.
- Sur `0e29e6d`, l'en-tête propriétaire regroupe le sélecteur de commerce
  et un état de synchronisation compact sur une seule rangée. Le libellé
  reste issu de l'état réel : le compte local montre « Sur cet iPhone »
  et non le faux « En ligne » de la planche. Le bouton ouvre toujours le
  message complet « Enregistré sur cet iPhone · iCloud non activé ».
- Le premier parcours d'interaction a correctement trouvé et activé le
  bouton, mais son assertion comparait les centres de deux cadres
  d'accessibilité de hauteurs différentes. Ce lancement n'est pas retenu
  comme preuve. Sur `814ea46`, le contrôle vérifie leur chevauchement
  vertical, la valeur complète, la zone tactile et les actions Cuisine.
- Le [diagnostic final](https://github.com/yarobkl/COVI/actions/runs/46198087900)
  a réussi les compilations Debug et Release, **165 XCTest et 5 XCUITest
  sans échec**. L'[artefact iPhone](https://github.com/yarobkl/COVI/actions/runs/46198087900/artifacts/15285535976)
  a été téléchargé ; son SHA-256
  `6f0c2d69008d758ce6e70f709eb6dcbfa51dcc4fdbb618dfc7ce22f06599932c`
  correspond au digest GitHub. Cuisine, Vendre, le catalogue Boutique et
  Agenda ont été comparés au concept `38512445…` et à `A2188A03` : à la
  taille standard, le commerce et le statut réel partagent la rangée
  supérieure. En XXXL, le nom peut s'étendre et le statut reste un bouton
  icône de 44 points. La densité Cuisine reste notée **18/20** ; la cloche
  illustrée par le concept, le choix tactile du filtre XXXL et l'essai sur
  iPhone physique empêchent toujours de déclarer l'écran entier terminé.
- Sur `cbc9a9e`, le parcours standard ouvre maintenant le détail de
  synchronisation, vérifie « Enregistré sur cet iPhone · iCloud non activé »,
  puis poursuit les actions Cuisine. Un parcours séparé règle le simulateur
  sur la taille d'accessibilité XXXL, ouvre le menu « État des tickets »,
  sélectionne réellement « Prêts (1) » et vérifie l'action « Marquer servi ».
  Le [premier lancement](https://github.com/yarobkl/COVI/actions/runs/46200965615)
  a validé les cinq XCUITest standards, mais le simulateur avait été arrêté
  par `xcodebuild` avant le parcours XXXL ; il n'est pas retenu comme preuve
  d'accessibilité. Le workflow redémarre désormais explicitement le même
  simulateur avant ce contrôle.
- Le [diagnostic retenu](https://github.com/yarobkl/COVI/actions/runs/46201644363)
  a réussi les compilations Debug et Release, **165 XCTest, 5 XCUITest
  standards et 1 XCUITest XXXL sans échec**. L'[artefact iPhone](https://github.com/yarobkl/COVI/actions/runs/46201644363/artifacts/15286343855)
  a été téléchargé ; son SHA-256
  `1c9fd3c9d439e81565cfccef572efa26f63b382d419d7f117af6f2ab905ed481`
  correspond au digest GitHub. Les captures Cuisine, Prêts et XXXL ont été
  revues : elles sont identiques aux captures approuvées précédentes. Le
  filtre XXXL tactile et le détail de synchronisation sont donc prouvés sur
  simulateur. La note reste **18/20** : la cloche illustrée, VoiceOver et
  l'essai sur iPhone physique restent nécessaires avant de déclarer l'écran
  entièrement terminé.
- Sur `f90c4fd`, l'en-tête commun porte maintenant la cloche du concept.
  Ce n'est pas un bouton décoratif : sa feuille « Alertes » est calculée
  uniquement à partir de l'établissement actif. Elle signale les stocks
  Boutique faibles ou invalides, les tickets Restaurant prêts ou reçus depuis
  au moins dix minutes, les visites Salon échues encore ouvertes et les
  conflits de synchronisation. Aucun chiffre de maquette ni aucune donnée d'un
  autre établissement ne sont injectés. Trois tests unitaires couvrent
  l'isolation et les règles des trois métiers.
- Le premier lancement [46211233098](https://github.com/yarobkl/COVI/actions/runs/46211233098)
  a révélé un `switch` diagnostic non exhaustif après l'ajout du scénario
  `shop-alerts` ; il n'est pas retenu comme preuve. Le correctif a été compilé
  sur le [lancement final 46211387435](https://github.com/yarobkl/COVI/actions/runs/46211387435) :
  Debug et Release, **168 XCTest, 5 XCUITest standards et 1 XCUITest XXXL,
  sans échec**. Le parcours Cuisine touche la cloche, vérifie « 2 alertes »,
  « 1 ticket prêt » et « 1 ticket en attente », ferme la feuille puis poursuit
  les actions Cuisine.
- L'[artefact iPhone](https://github.com/yarobkl/COVI/actions/runs/46211387435/artifacts/15290207439)
  a été téléchargé. Son SHA-256
  `a590e531059f548772ff29430ac9642c6002dca912fc742382cf97cf74cc348f`
  correspond au digest GitHub. Les captures de l'en-tête, de la feuille
  Alertes et de Cuisine ont été comparées au concept `38512445…`. La cloche,
  le badge Restaurant et la feuille standard sont visibles ; la feuille XXXL
  conserve le titre, l'action Fermer, l'icône et le texte sans troncature. La
  Cuisine conserve ses trois cartes et leurs actions au-dessus de la barre
  basse. « Maison Kaboum » est toutefois abrégé à la taille standard lorsque
  le statut complet et la cloche partagent la rangée. La note Cuisine reste
  donc **18/20**. VoiceOver, le toucher sur iPhone physique et d'éventuelles
  notifications distantes ne sont pas prouvés ; aucun build TestFlight n'est
  présenté comme la refonte.
- Le panneau Incident de la planche prévoit un motif obligatoire et
  un remboursement par ligne avec plafond journalier. Le contrat
  produit prévoit des remboursements tracés. Le code gère actuellement
  le remboursement intégral par paiement. Le plafond affiché sur la
  maquette est un exemple, à distinguer d’un réglage réel.

### Déclaration d’un incident Restaurant

- La planche `A2188A03` a été relue. Le parcours SwiftUI part d’un
  plat servi sur une table en cours. Il affiche le plat, le montant
  de la ligne, le rôle et un motif obligatoire. Le propriétaire ou
  le responsable autorisé peut consigner un incident par ligne.
- Le journal local garde l’établissement, la table, le ticket, la
  ligne, l’auteur, le motif et l’heure. Rapports service affiche
  les incidents du mois sélectionné et ouvre leur détail. Le
  remboursement par ligne et le plafond journalier restent à intégrer.
- La première compilation a signalé un cas simulateur absent
  dans la navigation. Le correctif `4c31cd8` a réussi en Debug et
  Release avec les tests et 39 captures.
  [GitHub Actions](https://github.com/yarobkl/COVI/actions/runs/45914872944)
- Les [captures iPhone](https://github.com/yarobkl/COVI/actions/runs/45914872944/artifacts/15162655753)
  ont été comparées à `A2188A03` et `A30B3A65`. Le formulaire
  affiche Table 01, un poulet déjà servi à 8 000 FCFA, le motif
  prérempli de démonstration et le bouton en zone sûre. Le badge
  Propriétaire occupe une ligne sous la navigation. Le pictogramme
  remplace la photo. Le formulaire consigne le motif et Rapports
  service affiche une ligne avec un incident dans le mois.
- Sur `3732908`, les compilations Debug et Release et les **151 XCTest
  sans échec** ont réussi (journal `140232295505`). Le test d’incident
  couvre les refus de rôle, de révocation, de plat non servi, de motif
  invalide et de doublon. Le test SwiftData ouvre une base sur disque
  créée avec le schéma précédent, retrouve la commande servie,
  enregistre l’incident puis le relit après fermeture.
  [GitHub Actions](https://github.com/yarobkl/COVI/actions/runs/45915096006)
- Les interactions tactiles, VoiceOver et la synchronisation entre
  appareils restent à valider. Le test de migration utilise une
  ancienne structure reconstruite et des données de test.

### Gestion de la carte du Restaurant

- La planche `683EE982` a été inspectée. Plus ouvre un écran dédié
  avec onglets Plats et Boissons, compteurs, recherche, ajout, fiche
  d’édition et interrupteur de disponibilité. La configuration des
  tables conserve sa propre entrée.
- La création et la disponibilité passent par le service, qui relit
  le rôle et contrôle le PIN, les doublons et l’établissement. Une
  demande de disponibilité identique ne crée pas d’événement supplémentaire.
- Un test couvre les doublons, l’isolement et la révocation. Le scénario
  iPhone ouvre l’écran depuis Plus.
- Sur `e36dbde`, les compilations Debug et Release et **127 XCTest
  sans échec** ont réussi, dont le test d’administration de la carte
  ([GitHub Actions](https://github.com/yarobkl/COVI/actions/runs/45821233757)).
  La [capture iPhone](https://github.com/yarobkl/COVI/actions/runs/45821233757/artifacts/15120090159)
  a été comparée à `683EE982`. Elle affiche 4 plats, 1 boisson, la
  recherche, l’ajout, les prix et les interrupteurs. Le Liboké en rupture
  est identifié et désactivé. Les icônes remplacent les photos
  absentes du modèle, et la barre d’onglets est visible. Les interactions
  de recherche, d’ajout et de modification restent à essayer sur appareil.
- Le diagnostic a conservé ses 24 captures iPhone. Le démarrage de l’iPad
  a dépassé 120 secondes. Le workflow isole désormais cette étape,
  arrête le simulateur iPhone avant de démarrer l’iPad et réessaie le
  démarrage une fois. Une vérification du script avec des commandes
  simulées a couvert l’échec initial et la production de deux fichiers.
- Sur `e0f981f`, les compilations Debug et Release, les **127 XCTest**
  et les deux étapes de capture ont réussi
  ([diagnostic macOS](https://github.com/yarobkl/COVI/actions/runs/45824382594)).
  L’[archive](https://github.com/yarobkl/COVI/actions/runs/45824382594/artifacts/15121030170)
  contient 26 captures, dont Caisse et Catalogue Salon sur iPad simulé.
  Le démarrage iPad a réussi au premier essai de cette exécution.
- Les photos, les sous-catégories et le stock boissons avec réservation,
  déduction au service restent à intégrer aux parcours de commande.

### Stock boissons du Restaurant

- La partie droite de la planche `683EE982` présente le stock physique,
  les réservations, le disponible et les actions Réassort et Casse ou perte.
  L’écran SwiftUI est accessible depuis Plus pour le propriétaire et le
  responsable. Le seuil visuel de stock faible est fixé à 10 unités
  disponibles en reprenant les exemples de la planche. Un ancien article
  sans mouvement ni solde affiche « Non suivi ».
- Le service local enregistre les réassorts et les pertes. Chaque ajustement
  crée un mouvement et un événement dans la même sauvegarde, vérifie le
  rôle en vigueur et protège les réservations existantes. Le test ajouté
  couvre la révocation, le cloisonnement, les quantités invalides et les
  pertes supérieures au disponible.
- Sur `02d812b`, les compilations Debug et Release, les **128 XCTest
  sans échec** et les étapes de capture iPhone et iPad ont réussi
  ([GitHub Actions](https://github.com/yarobkl/COVI/actions/runs/45831958162),
  journal `139950743285`). Le nouveau test de stock a réussi. L’archive
  contient 28 captures, dont Stock boissons en taille standard et XXXL.
- La [capture iPhone](https://github.com/yarobkl/COVI/actions/runs/45831958162/artifacts/15124672832)
  a été comparée à `683EE982`. Le retour Plus, Réassort, les quatre
  soldes et les états 32 et 13 en vert, 9 en orange et 0 en rouge
  correspondent aux exemples de la planche. La liste est alphabétique,
  les icônes remplacent les photos, et le bandeau explique les opérations
  locales disponibles. En XXXL, les lignes passent en colonne et le bandeau
  occupe une grande partie du premier écran. Les formulaires et leur
  défilement restent à vérifier en interaction.
- Les réassorts du simulateur sont journalisés et les réservations sont
  injectées dans les données de démonstration. La réservation automatique
  à la commande, la déduction au service et la synchronisation sur deux
  appareils restent à tester ou à intégrer. Le lot 3 se poursuit.

### Restaurant — Réservation et service des boissons

- La planche `683EE982` prévoit une réservation à la commande
  et une déduction au service. Les boissons ayant un stock suivi
  réservent leurs unités en même temps que l’enregistrement du
  ticket. La quantité réservée protège le stock déjà engagé.
- Le service déduit ces unités et journalise un mouvement lié à
  la ligne. Les anciennes lignes sans réservation et les boissons
  sans suivi gardent leur parcours. Le miroir CloudKit transporte
  l’indicateur de réservation et le mouvement de service.
- Sur `f33ab0a`, Debug, Release, **160 XCTest sans échec** et
  45 captures. Les tests couvrent le refus d’une commande qui
  dépasse le disponible, l’absence de double déduction et le
  rejeu des mouvements sur une seconde base de test.
  [GitHub Actions](https://github.com/yarobkl/COVI/actions/runs/45965542345)
- Les [captures iPhone](https://github.com/yarobkl/COVI/actions/runs/45965542345/artifacts/15183503965)
  comparées à `683EE982` montrent le bandeau de réservation et
  les quatre soldes calculés par les parcours. Le scénario Primus
  donne 36 physiques après deux services, dont 4 réservées et
  32 disponibles. Les autres articles affichent 9, 13 et 0 unités
  disponibles comme sur la planche.
- La liste utilise des pictogrammes et un ordre alphabétique.
  Au réglage XXXL, le bandeau demande de défiler pour lire les
  soldes. Le parcours et la synchronisation entre appareils
  physiques restent à vérifier.

### Restaurant — Disponibilité dans Commander

- Sur `6fb2c70`, l’onglet Boissons affiche les quantités
  disponibles calculées après déduction des réservations. Une boisson
  suivie à zéro affiche « Épuisé ». Les boissons sans suivi restent
  commandables. La même règle de disponibilité s’applique dans le
  formulaire de commande, au stock et lors de l’enregistrement.
- Quand le stock baisse sous la quantité d’un brouillon, l’envoi et
  l’ajout sont désactivés pour protéger la commande. Le retrait reste
  accessible. Le contrôle d’enregistrement vérifie de nouveau le stock.
- Sur `6fb2c70`, Debug, Release, **161 XCTest sans échec** et 47 captures.
  Le test distingue le stock nul suivi, la boisson sans suivi et un solde
  incohérent. [GitHub Actions](https://github.com/yarobkl/COVI/actions/runs/45981261560)
- Les [captures sur iPhone simulé](https://github.com/yarobkl/COVI/actions/runs/45981261560/artifacts/15190561690)
  ont été comparées à `2A49F962` et `657B79B7`. En taille standard,
  Commander retrouve les deux catégories, les touches et l’envoi fixe.
  La recherche est un champ natif et les pictogrammes remplacent les
  photos. Le scénario boissons rend visibles les deux unités de bissap,
  l’eau épuisée avec une unité en brouillon et l’infusion sans compteur.
  L’envoi est grisé. En XXXL, le pied fixe prend presque tout l’écran
  et masque les lignes au premier affichage. La conformité reste ouverte.
- Le correctif place l’avertissement et l’envoi dans le contenu défilant
  aux tailles d’accessibilité. Les catégories passent en colonne.
  Au réglage XXXL, elles s’affichent en entier et la première boisson
  est lisible avec son stock et son prix. Les touches de quantité
  restent serrées et l’envoi demande de défiler.
  [Capture du correctif `7d6f4e7`](https://github.com/yarobkl/COVI/actions/runs/45984619874/artifacts/15192445040)

### Encaissement partiel du Restaurant

- La planche `A2188A03` a été vérifiée. Le panneau central présente
  le reste dû, le mode partiel ou complet, les moyens de paiement,
  le montant encaissé et le nouveau reste. La feuille native est
  accessible depuis la table après la demande d’addition.
- Le parcours local enregistre un paiement partiel sur une addition
  figée dont les articles sont servis. Un changement du reste dû
  exige une nouvelle validation. Les espèces sont enregistrées,
  les autres moyens exigent la confirmation de la réception.
  Le reçu complet n’est disponible qu’au règlement du solde.
- Le reste dû est affiché sur la table et le plan. Le rapport inscrit
  chaque encaissement à sa date et compte un ticket à son solde.
  L’écran de remboursement intégral ne propose que les paiements
  Restaurant dont la commande est terminée.
- Une addition partiellement encaissée doit être soldée sur le même
  appareil. Une modification distante incompatible ou un reçu concurrent
  sans les mêmes paiements partiels est refusé et les preuves locales
  sont préservées. La synchronisation des acomptes en cours entre
  appareils et la libération après départ restent à intégrer.
- Sur `a5479af`, Debug, **131 XCTest sans échec**, Release et les
  captures iPhone/iPad ont réussi
  ([diagnostic GitHub](https://github.com/yarobkl/COVI/actions/runs/45837436117),
  journal `139969915465`). Les trois nouveaux tests couvrent le
  règlement en plusieurs fois, le conflit de synchronisation et le
  rattachement du ticket au mois du solde.
- La [capture iPhone](https://github.com/yarobkl/COVI/actions/runs/45837436117/artifacts/15129485288)
  a été comparée à `A2188A03`. Elle confirme Table 01, les deux modes,
  les moyens de paiement et le calcul 28 500 − 15 000 = 13 500 FCFA.
  La feuille s’ouvre depuis la table. Elle présente des pictogrammes SF
  Symbols, les moyens supplémentaires repliés et un bouton Annuler.
  Dans cette première capture, le bouton de confirmation est coupé en
  bas. Le correctif place l’action dans la zone sûre, agrandit la feuille
  et affiche la devise de saisie.
- Sur `e388065`, Debug, **131 XCTest sans échec**, Release et les
  captures iPhone/iPad ont de nouveau réussi
  ([diagnostic GitHub](https://github.com/yarobkl/COVI/actions/runs/45841893290),
  journal `139985439633`, 29 captures). La
  [nouvelle capture iPhone](https://github.com/yarobkl/COVI/actions/runs/45841893290/artifacts/15130376132)
  montre le bouton entier, le montant saisi en FCFA et le solde
  recalculé. Le scénario est réalisé sur simulateur sans confirmation
  de paiement. Les interactions sur appareil physique et la feuille
  à taille de texte d’accessibilité restent à vérifier.

### Aperçu du plan de salle du Restaurant

- Les deux maquettes récentes ont été retrouvées dans le dossier COVI
  et vérifiées par leur contenu. Elles montrent une vue aérienne des
  tables, des statuts et un résumé de la table sélectionnée. La planche
  dédiée distingue le numéro de table, la capacité et les convives.
- L’onglet Tables ouvre une vue Salle alimentée par les tables, commandes
  et paiements enregistrés. Les pastilles mettent en évidence un état
  et conservent la position des autres tables. La liste reste disponible.
  Le résumé ouvre le détail de la session ou la création de session.
- Le dessin dispose les tables dans une grille provisoire et représente
  exactement une chaise par place. Les quatre silhouettes sont attribuées
  selon la capacité en attendant le choix de forme. Les tests ciblent la
  séparation des chaises jusqu’à 100 places et les quatre états affichés.
- Le diagnostic de `36aa342` a réussi à sa seconde tentative après
  l’annulation de la première avant compilation. Debug, Release et
  **138 XCTest sans échec** ont réussi, dont les deux tests de Salle.
  L’archive contient 30 captures, dont Salle sur iPhone. Les captures
  iPad de cette exécution concernent le Salon.
  [GitHub Actions](https://github.com/yarobkl/COVI/actions/runs/45858244921/attempts/2)
- La [capture iPhone](https://github.com/yarobkl/COVI/actions/runs/45858244921/artifacts/15139365423)
  a été comparée aux deux maquettes récentes. Elle montre les quatre
  états, huit tables, les dix chaises de Table 10 et le résumé sélectionné
  avec accès au détail. Les pastilles sont sur deux lignes et le plan
  reste une grille. La salle dessinée, l’en-tête, la barre de navigation
  et les actions supplémentaires des concepts ne sont pas reproduits
  dans cette étape.
- Le plan physique éditable, les positions, l’orientation, le zoom,
  les salles et terrasses, la saisie des convives et l’état payé mais
  occupé restent à intégrer. Le parcours tactile, iPad et les tailles
  de texte d’accessibilité de Salle restent à vérifier.
- Les diagnostics du [recentrage Studio](https://github.com/yarobkl/COVI/actions/runs/45856567128)
  ont également été relus sur la base `c44c06a` avec 136 XCTest sans
  échec. L’observation du Studio sur appareil physique reste distincte.

### Configuration du plan de salle

- L’action « Déplacer ou orienter » reprend l’action « Déplacer » de la
  maquette Salle. Le propriétaire ou le responsable peut choisir une
  forme, une orientation par quart de tour et une case sur trois
  colonnes. Deux tables échangent leurs cases si la case cible est
  occupée. L’enregistrement vérifie le rôle courant et le code de caisse.
- La disposition est conservée sur l’appareil par établissement,
  indépendamment des commandes et du schéma SwiftData. Les anciennes
  tables apparaissent dans l’ordre de la liste tant qu’un plan n’est
  pas enregistré. Les nouvelles occupent une case libre. L’ordre des
  tables ou leur occupation commerciale ne change pas leur emplacement.
- Sur `504b176`, les compilations Debug et Release, les **139 XCTest
  sans échec** et les diagnostics iPhone et iPad ont réussi. Les tests
  couvrent les permutations, la réouverture du plan stocké, la géométrie
  des quatre formes pour 1 à 100 places et les états de service. Les
  captures iPad de cette exécution concernent le Salon.
  [GitHub Actions](https://github.com/yarobkl/COVI/actions/runs/45863543305)
- Dans les [captures iPhone](https://github.com/yarobkl/COVI/actions/runs/45863543305/artifacts/15140357118)
  comparées à la planche Salle, Table 10 est en troisième colonne sur
  la dernière rangée avec dix chaises. Table 6 est tournée à 90 degrés
  avec six chaises. Le résumé conserve l’accès au détail et ajoute
  l’action de déplacement. La seconde capture montre l’éditeur de
  Table 10 prérempli. Le scénario positionne les tables en mémoire
  avant la capture et ne vérifie pas le geste ni l’appui sur Enregistrer.
- Le placement reste aligné sur trois colonnes. Les salles et terrasses,
  le placement libre et la synchronisation du plan entre appareils
  restent à intégrer. Les interactions sur iPhone et iPad physiques
  restent à vérifier.

### Salles et terrasses du Restaurant

- Le sélecteur de Salle reprend le nom d’espace montré sur la
  planche récente. Le propriétaire ou le responsable peut ajouter
  une salle ou une terrasse, la renommer et y déplacer une table.
  Les compteurs et la sélection suivent l’espace affiché.
- Les positions historiques restent en « Salle principale ». Une
  case est propre à son espace. La permutation reste possible dans
  un même espace. Un déplacement vers un autre espace exige une
  case libre et ne déplace pas ses autres tables. Les changements
  sont enregistrés localement par établissement, avec les contrôles
  de rôle et de PIN.
- Sur `123912e`, les compilations Debug et Release et les **140 XCTest
  sans échec** ont réussi. Le test de reprise reconstruit le format
  historique et vérifie le déplacement, la permutation limitée à
  un même espace, le refus d’une destination occupée et la réouverture
  après renommage. L’exécution a produit 32 captures.
  [GitHub Actions](https://github.com/yarobkl/COVI/actions/runs/45871562740)
- Les [captures iPhone](https://github.com/yarobkl/COVI/actions/runs/45871562740/artifacts/15144681293)
  ont été comparées à la planche Salle. Le scénario Terrasse préchargé
  en mémoire montre son nom, ses deux tables et ses propres compteurs.
  En salle principale, le sélecteur peut sortir de l’écran lorsque
  l’ouverture du résumé fait défiler le plan. La création et le
  transfert par interaction, le placement libre et la synchronisation
  entre appareils restent à vérifier ou à intégrer.

### Zoom et navigation du plan de salle

- Le sélecteur de salle ou de terrasse reste accessible au-dessus
  du défilement, y compris lorsque le résumé d’une table est affiché.
- Le plan peut être agrandi de 100 à 250 % avec le geste de pincement
  ou le menu de zoom. À l’échelle agrandie, la vue se déplace sur les
  deux axes. Le menu rétablit la vue d’ensemble. Les grands caractères
  conservent une liste lisible sur une colonne.
- Sur `ccc1676`, les compilations Debug et Release et les **145 XCTest
  sans échec** ont réussi, dont le test des bornes du zoom. Les étapes de
  capture iPhone et iPad ont réussi. Les vues à 100 % et 150 % ont
  ensuite été comparées à la planche Salle. Le sélecteur est visible
  même lorsque le résumé est ouvert. À 150 %, les libellés et chaises
  sont agrandis et le plan dépasse le cadre. Le changement de zone
  et le pincement restent à tester en interaction sur appareil.
  [GitHub Actions](https://github.com/yarobkl/COVI/actions/runs/45883406937) ·
  [Captures](https://github.com/yarobkl/COVI/actions/runs/45883406937/artifacts/15149342069)

### Convives présents à une table

- Le résumé Salle sépare capacité et places occupées, comme dans la
  maquette. La salle montre zéro place occupée pour une table libre et
  un nombre non renseigné pour une session historique sans décompte.
- L’ouverture manuelle demande une confirmation de 1 à la capacité
  enregistrée. Le personnel autorisé peut corriger le nombre avant la
  demande d’addition. Le journal garde l’acteur de la confirmation.
- Le nombre est un attribut SwiftData facultatif de la commande et
  figure dans les instantanés et reçus CloudKit. Les anciens payloads
  restent lisibles. La migration depuis une installation physique
  et la synchronisation CloudKit en conditions réelles restent à vérifier.
- Sur `cf3b08c`, Debug, Release et **147 XCTest sans échec**. Le
  test de service confirme les bornes de saisie, le refus après
  demande d’addition et l’absence de doublon du journal. Le test
  du miroir et du reçu confirme la conservation du nombre.
  [GitHub Actions](https://github.com/yarobkl/COVI/actions/runs/45887113085)
- Les [captures iPhone](https://github.com/yarobkl/COVI/actions/runs/45887113085/artifacts/15150439012)
  ont été comparées à la planche Salle. Table 3 affiche 2 places
  occupées sur 3 et une commande de 16 000 FCFA. Table 10 libre
  affiche 0 sur 10. Le détail d’une ancienne session présente
  « Convives non renseignés ». Au défilement vers le résumé, le
  haut du plan reste partiellement masqué. Les captures utilisent
  des données synthétiques et ne valident pas les appuis sur appareil.

### Encaissement depuis Salle

- Le volet Restaurant de `38512445…` prévoit l’action « Encaisser »
  dans le résumé de table. Sur `0e46a5b`, elle ouvre la feuille
  native d’encaissement quand l’addition est demandée, tous les plats
  sont servis et le reste dû est positif.
- Le service relit le rôle, le PIN, la table, la session, les lignes et
  le solde à l’ouverture. L’aperçu ne crée aucun paiement. La confirmation
  utilise la même vérification et enregistre le règlement dans le parcours
  existant. Le test vérifie le refus sans addition ou avant le service,
  puis le montant de 2 500 FCFA sans création de paiement à l’ouverture.
- Les [71 captures](https://github.com/yarobkl/COVI/actions/runs/46073417621/artifacts/15234009981)
  ont été comparées aux concepts `38512445…` et `e5113fe8…` sur iPhone
  simulé. En taille habituelle, Table 6 affiche 3 places occupées sur
  6, 16 000 FCFA de reste dû et les accès « Déplacer » et « Encaisser ».
  La feuille du raccourci affiche le même solde. Table 10 disponible
  garde son action de déplacement. À XXXL, les libellés de salle et
  d’encaissement se coupent et le défilement masque le haut du résumé.
  [GitHub Actions](https://github.com/yarobkl/COVI/actions/runs/46073417621)
  a validé Debug, Release et **165 XCTest sans échec**.
- Sur `9032fa4`, les [71 captures](https://github.com/yarobkl/COVI/actions/runs/46076063399/artifacts/15235182759)
  montrent « Salle principale » en entier et le haut du résumé
  de Table 6 en XXXL. Le nom long du restaurant est abrégé dans
  l’en-tête et reste complet pour VoiceOver. « Places occupées »
  se coupe encore, et le solde et les raccourcis demandent de défiler.
  La taille habituelle conserve le solde et les boutons de la table.
  [GitHub Actions](https://github.com/yarobkl/COVI/actions/runs/46076063399)
  a validé Debug, Release et **165 XCTest sans échec**. Les appuis
  en complément des captures et le parcours physique restent à tester.

### Prendre une commande depuis Salle

- Sur `47a2787`, « Prendre une commande » ouvre depuis le résumé
  d’une table libre le formulaire des convives. La confirmation
  enregistre la session et présente la carte de cette même table.
  L’ouverture conserve les contrôles du rôle, du PIN, de la
  capacité et de l’occupation. Le test SwiftData vérifie que
  la session retournée est celle de la table et qu’un deuxième
  appel ne crée pas de doublon.
- Trois des [72 captures](https://github.com/yarobkl/COVI/actions/runs/46149542712/artifacts/15266032364)
  ont été examinées à partir de la planche Salle `e5113fe8…`. Sur iPhone
  simulé, le résumé de Table 10 reprend la capacité de 10 places,
  l’occupation à 0 sur 10 et l’action principale « Prendre une
  commande ». La feuille SwiftUI affiche la capacité, le nombre de
  convives et les commandes d’annulation et de confirmation.
  À XXXL, le résumé de Table 6 affiche « Places occupées » en
  entier sur deux lignes et « 3 sur 6 ». Le solde et les actions
  restent accessibles en défilant. La planche montre « Réserver »
  et « Plus » dans le résumé, ce qui reste à rapprocher du rendu
  actuel. Les interactions restent à vérifier sur iPhone physique.
- Sur `b66f073`, deux XCUITest passent sur simulateur. Le premier
  annule l’ouverture, reprend la même table et confirme l’accès à
  « Commander · Table 10 ». Le second touche « Encaisser » et
  retrouve la feuille de Table 6. Les tests utilisent les contrôles
  SwiftUI et des données éphémères.
  [Interactions](https://github.com/yarobkl/COVI/actions/runs/46149682300/job/140993385571)
- Le [diagnostic du même commit](https://github.com/yarobkl/COVI/actions/runs/46149682300/job/140993385352)
  a passé **165 XCTest sans échec** ainsi que les compilations Debug
  et Release. Les [captures associées](https://github.com/yarobkl/COVI/actions/runs/46149682300/artifacts/15265977604)
  sont publiées.

### Aperçu de table et menu Plus dans Salle

- Sur `0207e27`, le résumé utilise le dessin du plan pour afficher
  la forme, l’orientation et les chaises de la table sélectionnée
  jusqu’à la taille de texte Standard. Les tailles suivantes donnent
  toute la largeur au titre et aux informations de capacité et
  d’occupation.
- « Plus » rassemble l’accès à la fiche de la table. « Déplacer »
  reste accessible aux rôles autorisés. « Prendre une commande »
  et « Encaisser » gardent leur contrôle métier avant l’ouverture
  des feuilles correspondantes.
- Les [trois XCUITest](https://github.com/yarobkl/COVI/actions/runs/46151887464/job/141000100101)
  passent sur iPhone simulé. « Plus » puis « Détails de la table »
  ouvre la fiche de Table 10. Les tests de prise de commande
  après annulation et d’ouverture de l’encaissement passent aussi.
- Le [diagnostic macOS](https://github.com/yarobkl/COVI/actions/runs/46151887464/job/141000100312)
  a compilé Debug et Release et exécuté **165 XCTest sans échec**.
  Trois des [72 captures](https://github.com/yarobkl/COVI/actions/runs/46151887464/artifacts/15266802120)
  ont été comparées à la planche Salle `e5113fe8…`. L’aperçu de
  Table 10 montre dix chaises, une capacité de 10, l’occupation à
  0 sur 10, la commande principale et la rangée « Déplacer » et
  « Plus ». Table 6 conserve son orientation et son reste dû de
  16 000 FCFA. En XXXL, la vignette laisse place au libellé complet
  des places occupées et à la valeur « 3 sur 6 ».
- Le résumé prend deux rangées de commandes à taille standard. Le
  haut du plan et les filtres passent hors champ quand le résumé
  s’affiche. La planche présente aussi « Réserver » et affiche
  toutes les tables à la fois. Ces écarts et l’essai sur iPhone
  physique restent ouverts.

### Vue d’ensemble de Salle avec le résumé ouvert

- Sur `75c5208`, le plan de trois rangées ou moins se resserre
  sur iPhone en taille de texte standard. Le titre « Salle »
  tient dans la barre de navigation. Les plans plus longs,
  le zoom et les tailles d’accessibilité restent défilables.
- Le [premier essai](https://github.com/yarobkl/COVI/actions/runs/46158817816/job/141021307530)
  a permis de toucher les huit tables et de passer du résumé
  de Table 10 à celui de Table 1. « Disponible » et « Occupée »
  restaient hors champ lorsque les compteurs occupaient deux rangées.
- Sur `ef3151a`, les quatre compteurs habituels tiennent dans
  une grille d’une rangée en taille standard. Chaque filtre
  garde une hauteur tactile minimale de 44 points. À grande
  taille et quand l’état « Réglée · occupée » s’ajoute, la
  disposition peut reprendre plusieurs rangées.
- Les [quatre XCUITest](https://github.com/yarobkl/COVI/actions/runs/46159605617/job/141023732870)
  passent sur iPhone simulé. Le nouveau scénario confirme que les
  huit tables, les quatre compteurs et « Prendre une commande »
  sont accessibles avec le résumé ouvert. Il ouvre Table 1 sans
  défiler. La prise de commande, l’encaissement et le menu « Plus »
  passent également.
- Le [diagnostic macOS](https://github.com/yarobkl/COVI/actions/runs/46159605617/job/141023733208)
  a compilé Debug et Release et exécuté **165 XCTest sans échec**.
  Les [captures](https://github.com/yarobkl/COVI/actions/runs/46159605617/artifacts/15269787299)
  comparées à la planche `e5113fe8…` montrent les huit tables avec
  le résumé ouvert. Le haut des compteurs est masqué par le
  sélecteur de salle malgré le succès des tests d’appui. Le nom
  de la Table 6 pivotée est abrégé dans la grille. En XXXL, les
  trois places occupées sur six sont lisibles dans le résumé.
- Sur `eec60bf`, le résumé rapproche les commandes de la planche en
  réunissant l’action principale, « Déplacer » et « Plus » sur
  une rangée en taille standard. Le test vérifie aussi que les
  compteurs sont entièrement sous le sélecteur de salle.
  [Quatre XCUITest sans échec](https://github.com/yarobkl/COVI/actions/runs/46161856996/job/141030709015)
- Les [captures de cette révision](https://github.com/yarobkl/COVI/actions/runs/46161856996/artifacts/15270439743)
  montrent simultanément les quatre compteurs et les huit tables
  lorsque le résumé de Table 10 ou celui de Table 6 est ouvert.
  La prise de commande et l’encaissement restent visibles.
  Table 6 affiche un reste dû de 16 000 FCFA. À XXXL, le résumé
  conserve la capacité et les trois places occupées sur six.
  Terrasse montre uniquement les deux tables qui lui sont
  affectées et le scénario zoom affiche 150 %.
  [Debug, Release et 165 XCTest sans échec](https://github.com/yarobkl/COVI/actions/runs/46161856996/job/141030708812)
- Le libellé de la Table 6 pivotée reste abrégé dans le plan,
  deux compteurs s’affichent sur deux lignes et la maquette
  prévoit aussi « Réserver ». L’essai sur iPhone physique
  reste à faire.

### Libellé des tables pivotées dans Salle

- Sur `dbd1f35`, les tables à 90° et 270° affichent le nom
  sous le dessin, sur la largeur de la case. Le pictogramme
  et la capacité restent au centre de la table. Le libellé
  VoiceOver associe toujours le nom, la capacité et l’état.
- Les [quatre XCUITest](https://github.com/yarobkl/COVI/actions/runs/46169543816/job/141054597508)
  passent. Le plan reste utilisable avec le résumé ouvert.
  La prise de commande, l’encaissement et le menu « Plus »
  passent également.
- Les [captures sur iPhone simulé](https://github.com/yarobkl/COVI/actions/runs/46169543816/artifacts/15274390703)
  révèlent que « Table 6 » est entière mais chevauche encore le
  dessin et le marqueur de capacité. Le correctif suivant réserve
  deux espaces distincts au dessin et au nom, et borne le dessin
  à son espace après rotation.
  [Debug, Release et 165 XCTest sans échec](https://github.com/yarobkl/COVI/actions/runs/46169543816/job/141054597007)
- Sur `8bb93a2`, la [capture iPhone de Salle](https://github.com/yarobkl/COVI/actions/runs/46172214618/artifacts/15274557993)
  montre « Table 6 » en entier sous la table pivotée, avec
  les six chaises et le pictogramme de capacité séparés.
  Les quatre compteurs et les huit tables restent visibles
  avec les résumés de Table 10 et de Table 6. À XXXL, le
  résumé indique toujours trois places occupées sur six.
- La planche `e5113fe8…` affiche le nom à l’intérieur de la
  Table 6 dessinée à l’horizontale. La variante pivotée place le
  nom sous la table pour le garder lisible. La réservation et
  la vérification physique restent ouvertes.
- [Debug, Release et 165 XCTest sans échec](https://github.com/yarobkl/COVI/actions/runs/46172214618/job/141062933462)
  et [4 XCUITest sans échec](https://github.com/yarobkl/COVI/actions/runs/46172214618/job/141062933584)
  sur le même commit.

### Table réglée et départ des clients

- Le solde ferme la commande et conserve l’occupation de la table.
  Salle affiche « Réglée · occupée ». Le détail permet de confirmer le
  départ et garde la table indisponible jusqu’à cet appui.
- Le reçu transporte la règle d’occupation et la dernière session
  libérée est gardée dans l’instantané de table. La réception d’un
  ancien instantané ne doit ni rouvrir la table ni effacer un
  nouvel occupant. Les reçus anciens gardent leur règle de clôture.
- Sur `2d875c7`, Debug, Release, **148 XCTest sans échec** et
  36 captures. Le test du service vérifie le refus d’une nouvelle
  commande ou d’une réouverture avant le départ. Le test de
  synchronisation vérifie l’occupation après import du reçu, la
  libération et le rejeu d’un ancien instantané sans rouvrir la table.
  [GitHub Actions](https://github.com/yarobkl/COVI/actions/runs/45893079833)
- La [capture iPhone](https://github.com/yarobkl/COVI/actions/runs/45893079833/artifacts/15152629880)
  montre Table 01 réglée à 28 500 FCFA, encore occupée, avec l’action
  « Confirmer le départ ». La présentation reprend les cartes de
  Salle et le montant de la planche d’encaissement. L’état après
  règlement n’a pas de planche dédiée dans ces références.
- Deux champs SwiftData facultatifs ont été ajoutés. La migration
  depuis une installation, la coexistence avec une version ancienne,
  les interactions sur appareil et la synchronisation réelle restent
  à vérifier. L’intégration QR reste à réaliser.

### Contrôles iOS et limites

Les premières compilations ont échoué sur une expression SwiftUI ; le découpage
a révélé une chaîne `String` passée au bouton attendant `LocalizedStringKey`.
Le correctif est dans `3dd831c`. Les résultats finaux XCTest, Release et captures
pour `3dd831c` et `924c8ab` figurent ci-dessus après lecture des journaux.
Sur [`060e8ee`](https://github.com/yarobkl/COVI/actions/runs/45770269249),
Debug, 123 XCTest et Release ont réussi. La capture a échoué au lancement
de l’accueil après un délai de 120 secondes. Sur [`2873f2c`](https://github.com/yarobkl/COVI/actions/runs/45772162190),
le lancement direct sous un délai global a livré les 20 captures. Les captures
XXXL de la Caisse et du Catalogue confirment les lignes verticales et le bouton
« Encaisser » lisible. Le détail de caisse demande un défilement à cette taille.

La conservation d'une ancienne base installée, les appareils physiques, la synchronisation CloudKit réelle,
les comptes collaborateurs distants et la livraison TestFlight restent non
validés. Les lots Boutique Scan/Studio, QR Restaurant, paiements mixtes/crédit
et les autres écarts du contrat produit ne sont pas déclarés terminés.

Points métier encore observés dans les sources, sans correctif annoncé :
- La caisse Salon exige encore une fiche client ; le parcours universel sans
  identité, hors crédit, reste à harmoniser sans perdre les liens d'historique.
- Le catalogue utilise des symboles natifs : photos, durées structurées et
  ressources proposées par la planche ne sont pas inventées lorsqu'absentes.

## Reprise COVI 2.0 — 25 novembre 2026

Branche active de refonte `feature/covi-2-native`, contrat produit dans
`native-ios/COVI_2_PRODUCT_SPEC.md`. Les chiffres historiques ci-dessous
décrivent la base native du 19 novembre et ne mesurent pas la réalisation de COVI 2.0.

### Validation du dernier lot

- Révision vérifiée `10e3f27`, publiée le 25 novembre 2026 à 19 h 41 (Europe/Paris).
- Correction `36ffdeb` limitant le déverrouillage de caisse au collaborateur et à son établissement.
- Régressions `f2554f1` pour le propriétaire et le caissier entre établissements.
- Action macOS https://github.com/yarobkl/COVI/actions/runs/45677679183, job `139429474448`.
- Compilation de l'application et des tests réussie. Journaux XCTest vérifiés :
  **115 tests exécutés, 0 échec**, dont 13 tests PIN.
- Capture de l'accueil iPhone produite par le workflow. Comparaison aux maquettes encore à effectuer.
- Cette exécution sur simulateur ne valide pas les migrations de données existantes,
  le partage entre comptes Apple ni la synchronisation sur deux appareils physiques.

### Compatibilité SwiftData

- Révision `53ada6e` : compilation et **116 XCTest réussis, 0 échec** sur le simulateur iOS ([GitHub Actions](https://github.com/yarobkl/COVI/actions/runs/45696516004)).
- Le nouveau test vérifie sur disque la conservation de l'établissement, du stock et du mouvement associé après réouverture.
- La comparaison avec la base native `81dc85a` confirme que les modèles, leur liste dans le schéma et la configuration du stockage par défaut sont identiques.
- La validation d'une mise à niveau depuis une ancienne version installée nécessite encore une base de cette version. La recette CloudKit sur deux iPhone signés est décrite dans `native-ios/CLOUDKIT_VALIDATION.md`.

### Lot 2 — Contrôle local des droits

- La sélection des établissements et les opérations métier utilisent la même
  résolution des rôles locaux. Les encaissements boutique et salon exigent une
  adhésion active pour les collaborateurs, en plus du déverrouillage PIN.
- Le service restaurant relit le rôle enregistré à chaque opération. Un écran
  resté ouvert après un changement de rôle perd ses anciens droits à l’écriture.
- Deux tests couvrent la désactivation d’un caissier dont le PIN est déverrouillé
  et le changement de rôle dans le service restaurant. Sur `9933b51`, la
  compilation de l’application et l’étape XCTest sur simulateur iPhone ont
  réussi ([GitHub Actions](https://github.com/yarobkl/COVI/actions/runs/45699387443)).
- Le lot reste en cours. La liaison Apple/Google, les invitations, les sessions
  révocables entre appareils et leurs contrôles serveur nécessitent encore une
  autorité côté serveur. Les règles locales s’appliquent dès réception du
  changement de rôle ou de la désactivation sur l’appareil.

### Backend du lot 2 et TestFlight

- Le propriétaire autorise le choix et la mise en place du backend, ainsi que la livraison TestFlight après validation.
- Supabase Auth et PostgreSQL sont retenus pour la préproduction native. La migration `native-ios/backend/migrations/20261125220000_team_authority.sql` introduit un schéma privé et une résolution serveur des rôles tenant compte des révocations. La migration reste à exécuter et à tester sur une cible de préproduction. Le projet historique COVI répond `ACTIVE_HEALTHY` depuis sa remise en service.
- Le raccordement des identités Apple/Google et des sessions au backend reste à faire en préservant les établissements existants.
- Sur `ea99d97`, la migration `20261127152713_native_team_invitations.sql`
  ajoute l’émission, la révocation et l’utilisation privée des codes
  d’équipe. Le propriétaire choisit un rôle, le code expire après 24 h
  et la base n’en conserve que l’empreinte. Une session valide est
  requise à l’utilisation. Un code ne peut pas changer un rôle actif.
  Après révocation d’une adhésion, une nouvelle invitation peut
  restaurer l’accès explicitement.
- Les tests PostgreSQL 17 jetables couvrent le refus pour les sessions
  expirées, le rôle propriétaire, les codes expirés, révoqués ou rejoués,
  et l’absence d’accès direct depuis `anon` et `authenticated`.
  Deux connexions concurrentes obtiennent une seule adhésion pour le
  même code. La limite concurrente de trois établissements passe aussi.
  [GitHub Actions](https://github.com/yarobkl/COVI/actions/runs/46025343476)
- Sur `a641a15`, le répertoire privé renvoie les établissements actifs
  et le rôle actuel pour la session vérifiée. Il relit le rôle et
  retire les adhésions révoquées et les établissements archivés.
  PostgreSQL 17 jetable confirme l’isolation entre établissements,
  le refus des sessions expirées ou révoquées et l’absence d’exécution
  directe par `anon` ou `authenticated`. Les essais concurrents de
  création et d’utilisation d’une invitation passent toujours.
  [GitHub Actions](https://github.com/yarobkl/COVI/actions/runs/46044620538)
- Sur `0eddcf7`, le rôle PostgreSQL privé destiné à la passerelle peut
  appeler le répertoire, émettre, révoquer et utiliser une invitation
  sans accès direct aux tables ni au registre Auth. Les opérations
  relisent la session et le rôle du propriétaire. Le test sous ce rôle
  vérifie le refus sans session, l’isolation du second compte avant
  l’invitation et l’apparition de son rôle après l’acceptation.
  [Tests PostgreSQL 17](https://github.com/yarobkl/COVI/actions/runs/46048544124)
- Sur `1b52026`, la fonction HTTP native vérifie le jeton auprès de
  Supabase Auth, puis appelle les quatre opérations du rôle PostgreSQL
  privé. Le compte et la session vérifiés sont limités à la transaction.
  Cinq tests HTTP isolés, le contrôle Deno et les assertions PostgreSQL 17,
  dont les deux tests de concurrence, ont réussi.
  [GitHub Actions](https://github.com/yarobkl/COVI/actions/runs/46066816162)
- Sur `db1e462`, un test relie le gestionnaire HTTP et les requêtes
  Deno de production à PostgreSQL 17 jetable. Les deux comptes passent
  par le même pilote avec une seule connexion. Le second ne voit
  l’établissement qu’après avoir accepté l’invitation. Il ne peut
  ni émettre d’invitation ni rejouer un code. La révocation est vérifiée
  depuis le même point d’entrée. L’authentification reste simulée
  dans cet essai. [GitHub Actions](https://github.com/yarobkl/COVI/actions/runs/46073682601)
- Le 27 novembre, l’accès à la cible de préproduction reste indisponible.
  Le déploiement de la fonction et des migrations ainsi que l’essai avec
  des comptes Supabase réels et le parcours SwiftUI d’invitation restent à faire.
- Le 28 novembre, cinq tests HTTP du point d’entrée d’équipe passent
  en local. Le connecteur Supabase retrouve le projet historique et
  renvoie `INVALID_ARGUMENT` pour la référence de préproduction.
- Le profil de distribution corrigé a permis de signer et livrer la bêta technique 1.0.13 (10051), basée sur `6eb37ed` ([exécution signée](https://github.com/yarobkl/COVI/actions/runs/45706005104)). L’envoi de la refonte COVI 2.0 reste soumis à sa validation visuelle et fonctionnelle.

### Lot 3 — Parcours d’entrée

- L’accueil, la connexion et la création de compte s’adaptent aux grandes tailles de texte. Les formulaires restent centrés sur iPad et les boutons peuvent grandir quand leur libellé revient à la ligne.
- Diagnostics iOS réussis sur [`0b5230d`](https://github.com/yarobkl/COVI/actions/runs/45709003559), [`cd553ef`](https://github.com/yarobkl/COVI/actions/runs/45709647192) et [`aaebcf1`](https://github.com/yarobkl/COVI/actions/runs/45709858546).
- Comparaison de la capture d’accueil d’`aaebcf1` à la planche `5AD6CB67`. Les trois métiers, les titres et les deux actions sont visibles. Les écarts constatés portent sur la flèche placée avant « Commencer », le fond plat et la coupure sous la photo.
- L’accueil réutilise désormais le fond de marque, place la flèche après « Commencer » et fond le bord inférieur de la photo. Les deux actions restent accessibles sous le contenu défilant. Sur [`1c40f85`](https://github.com/yarobkl/COVI/actions/runs/45714877928), 118 XCTest réussis. La capture du simulateur iPhone comparée à la planche confirme la flèche à droite, le fond champagne et le fondu sous la photo. La forme du motif et l’espace entre la photo et les boutons diffèrent encore de la planche. Le rendu aux grandes tailles de texte et sur les appareils physiques reste à contrôler.
- Les planches retrouvées ont été relues et leurs intitulés corrigés dans `native-ios/DESIGN_REFERENCE_MAP.md`. La planche Boutique `9BF220F7` montre Accueil, Vendre et Encaissement. Le parcours Vendre doit garder le panier en haut après la recherche et le total avec son action au bas de l’écran.
- La planche `17327825` (SHA-256 `b7212559…`) montre « Votre établissement »
  et « Mes espaces ». Sur `dc48519`, « Mes espaces » place l’établissement
  actif en tête de son groupe, sépare les accès par propriété et affiche
  le rôle de la personne dans l’espace partagé. Le bouton du bas indique
  le nombre de places restantes. Il ouvre le formulaire existant,
  soumis à la limite par compte. Les cartes s’empilent aux tailles
  d’accessibilité.
- Sur `dc48519`, Debug, Release, **161 XCTest sans échec** et 49 captures.
  [GitHub Actions](https://github.com/yarobkl/COVI/actions/runs/45981887059)
- Les [captures iPhone simulé](https://github.com/yarobkl/COVI/actions/runs/45981887059/artifacts/15191780285)
  comparées à `17327825` montrent deux espaces détenus, l’état sélectionné,
  le rôle Caissier dans l’espace partagé et une place restante. L’ancienne
  adhésion révoquée est absente. Les photos de commerce et le portrait
  de la planche sont représentés par des pictogrammes et des initiales.
  Le bouton fixe occupe une part excessive de la vue en XXXL.
- Le correctif rend le bouton défilant avec les cartes aux tailles
  d’accessibilité. Sur `2c25e22`, Debug, Release, **161 XCTest sans
  échec** et 49 captures. [GitHub Actions](https://github.com/yarobkl/COVI/actions/runs/45984917080)
- Dans les [captures sur simulateur](https://github.com/yarobkl/COVI/actions/runs/45984917080/artifacts/15192541606),
  le bouton demeure fixe en taille standard. En XXXL, le titre de groupe
  et le début de la première carte sont visibles et la liste continue
  par défilement. Commander montre aussi ses deux catégories et la
  première boisson en XXXL. L’ouverture du formulaire, le changement
  effectif d’espace et les interactions VoiceOver restent à essayer
  sur iPhone physique.

### Lot 3 — Création d’établissement et saisie du PIN

- La planche `17327825` montre le choix d’activité, les informations du
  commerce et le bouton de création au bas de l’écran. Sur `a99e520`,
  « Votre établissement » regroupe le nom, la ville et la devise. Les
  activités s’empilent et le bouton défile aux tailles d’accessibilité.
  Le formulaire présenté par Mes espaces a une action Retour. L’écran
  d’un compte sans établissement s’ouvre par le parcours normal.
  La création continue de sauvegarder l’établissement et l’adhésion
  propriétaire dans la même transaction, avec la limite de trois espaces.
- [Diagnostics de `a99e520`](https://github.com/yarobkl/COVI/actions/runs/45992972157)
  en Debug et Release, **161 XCTest sans échec** et 51 captures.
  Les [captures iPhone simulé](https://github.com/yarobkl/COVI/actions/runs/45992972157/artifacts/15195946751)
  ont été comparées à `17327825`. Les trois activités, les valeurs du
  formulaire et le bouton fixe sont visibles en taille standard. Au
  réglage XXXL, les activités sont entières et les champs se lisent en
  défilant. L’écran de première création s’ouvre directement sur le
  formulaire et l’indicateur « Étape 1 sur 2 » a été retiré. Pays, adresse,
  téléphone, GPS et création tactile restent à traiter ou vérifier.
- La planche `13FF89C0` (SHA-256 `b0f4b0d7…`) montre la caisse avec
  les touches rondes, les repères de saisie et le nom du caissier.
  Sur `9dbc727`, la feuille de déverrouillage affiche le commerce et
  le nom de la session lorsque celle-ci correspond au compte verrouillé.
  Les repères masquent la valeur du PIN. Le clavier garde des touches
  d’au moins 44 points. « Annuler » ferme la feuille. L’accès et le
  verrouillage restent contrôlés par le service de PIN existant.
- [Diagnostics de `9dbc727`](https://github.com/yarobkl/COVI/actions/runs/45993293913)
  réussis en Debug et Release, avec **161 XCTest sans échec** et
  53 captures. Les deux images de première création sont identiques
  aux captures du diagnostic précédent.
- Les [captures PIN sur iPhone simulé](https://github.com/yarobkl/COVI/actions/runs/45993293913/artifacts/15196700381)
  ont été comparées à `13FF89C0`. La feuille native montre le titre
  « Code PIN de Marc », deux ronds remplis sur quatre, le clavier
  entier avec ses lettres et l’annulation en taille standard. En
  XXXL, les touches agrandies se lisent sans lettres et les dernières
  lignes demandent de défiler. Le sélecteur de collaborateurs de la
  planche reste à intégrer avec les sessions d’équipe. La saisie,
  les retours haptiques et VoiceOver restent à essayer sur appareil.

### Lot 3 — Synchronisation, connexion et création de compte

- Le centre de synchronisation se rapproche de la planche `13FF89C0`.
  Sur `5061f12`, il sépare les transferts iCloud en attente des
  opérations enregistrées dans le journal local. Il traduit les
  opérations connues et distingue leurs états par un libellé et une
  couleur. Le bouton manuel est disponible pour le propriétaire
  connecté avec Apple dans son établissement actif.
- Les [captures iPhone](https://github.com/yarobkl/COVI/actions/runs/45997425277/artifacts/15196764467)
  comparées à `13FF89C0` montrent le bandeau hors ligne, le journal
  et les états de transfert. Les montants et les noms de la planche
  laissent place aux types et dates d’opérations. Un transfert d’un
  second commerce est exclu. Le bouton reste grisé sans connexion
  Apple du propriétaire. [Diagnostics](https://github.com/yarobkl/COVI/actions/runs/45997425277)
  réussis avec 162 XCTest sans échec et 55 captures. La première capture
  XXXL tronquait le titre. Sur `2686ac2`, le titre s’affiche en entier
  et le début du journal est visible après le bandeau. L’icône de ligne
  reste serrée et les autres entrées demandent de défiler. La commande
  indisponible est retirée à cette taille. Le lancement manuel et la
  synchronisation entre appareils restent à essayer.
  [Captures du correctif](https://github.com/yarobkl/COVI/actions/runs/46000296885/artifacts/15199270364)
- La planche `6906CB2C` (SHA-256 `c1d74327…`) montre deux écrans
  d’entrée, avec titre, formulaires et liens de navigation. Sur
  `5a5636f`, la connexion et la création reprennent une structure
  commune, le bouton Apple natif, les actions locales et une route
  réelle de « Se connecter » à « Créer un compte ». L’option locale
  indique que l’espace reste sur l’iPhone. Les formulaires de mot
  de passe, Google et la confirmation e-mail attendent l’autorité
  de compte distante. L’accès au projet Supabase de préproduction
  est toujours refusé le 27 novembre.
- Sur `5a5636f`, Debug, Release et **162 XCTest sans échec**, avec
  59 captures. [GitHub Actions](https://github.com/yarobkl/COVI/actions/runs/45997721716)
- Les [captures](https://github.com/yarobkl/COVI/actions/runs/45997721716/artifacts/15197349314)
  comparées à `6906CB2C` montrent le logo, les titres, le retour iOS
  et le lien de création dans la connexion. La création affiche ses
  deux champs locaux et l’action grisée avant la saisie du nom.
  En XXXL, le titre et l’action Apple restent visibles et les options
  locales demandent de défiler. Le bouton Google et les écrans de
  mot de passe et de confirmation restent à intégrer. Les actions
  Apple et locales sont à essayer sur appareil.
- Le [diagnostic de `2686ac2`](https://github.com/yarobkl/COVI/actions/runs/46000296885)
  confirme Debug, Release, **162 XCTest sans échec** et 59 captures.
  Les trois vues ont été revues en taille standard et XXXL. Le test
  du journal vérifie que seul le transfert iCloud en attente entre
  dans le compteur, tandis que la vente reste dans le journal local.

### Lot 3 — En-tête métier et accessibilité

- Le concept « COVI — Trois écrans, une expérience fluide » (`38512445…`)
  présente un en-tête commun aux trois métiers et une sélection champagne
  dans la navigation. Sur `edff5a3`, l’en-tête SwiftUI affiche le métier,
  l’établissement actif et le sélecteur « Mes espaces ». Le statut iCloud
  propriétaire reste connecté à l’état réel. La barre d’onglets iOS reçoit
  la palette COVI et une image pour l’état sélectionné.
- Sur `edff5a3`, Debug, Release et **164 XCTest sans échec**.
  Les [66 captures](https://github.com/yarobkl/COVI/actions/runs/46036045193/artifacts/15217662981)
  montrent en Boutique le symbole, « Maison Kaboum » et le sélecteur.
  Le nom passe sur deux lignes en XXXL, où le statut iCloud est tronqué.
  Le scénario a capturé Accueil. Les captures Salle et Agenda de cette
  révision cadrent les vues métier. La sélection foncée est visible
  dans la barre ivoire iOS, dont la forme et la surbrillance diffèrent
  du panneau arrondi et de la capsule champagne du concept.
  [GitHub Actions](https://github.com/yarobkl/COVI/actions/runs/46036045193)
- Sur `620137e`, les icônes de Commander et du journal de synchronisation
  ont une taille fixe. Les touches de quantité gardent leur zone de
  44 points et la quantité reste agrandie en XXXL. Les
  [66 captures](https://github.com/yarobkl/COVI/actions/runs/46036404263/artifacts/15218612657)
  ont été comparées à `2A49F962` et `13FF89C0`. En XXXL, le moins,
  la quantité et le plus sont distincts, et les icônes sont séparées
  des libellés. Les lignes suivantes demandent de défiler. En taille
  standard, les quantités restent dans la ligne et le journal conserve
  ses états. Les photos de Commander et les interactions sur appareil
  restent à traiter ou vérifier.
  [GitHub Actions](https://github.com/yarobkl/COVI/actions/runs/46036404263)
  a validé Debug, Release et **164 XCTest sans échec**.
- Sur `55fd25a`, le statut du propriétaire accepte plusieurs lignes
  aux tailles d’accessibilité. Les diagnostics de Vendre, Salle et Agenda
  passent par l’en-tête réel avec un compte local et un gestionnaire de PIN
  en mémoire. [GitHub Actions](https://github.com/yarobkl/COVI/actions/runs/46038509254)
  a validé Debug, Release et **164 XCTest sans échec**.
- Les [66 captures](https://github.com/yarobkl/COVI/actions/runs/46038509254/artifacts/15219799965)
  ont été comparées aux trois volets du concept sur iPhone 16 Pro simulé
  sous iOS 18.5. Vendre, Salle et Agenda montrent chacun leur en-tête et
  leur onglet actif. Le statut local est intégralement lisible en XXXL.
  Cet en-tête fixe réduit la place disponible. Le total et le bouton de
  Vendre se superposent et se tronquent à cette taille. La grille
  hebdomadaire d’Agenda occupe le premier écran XXXL. Reprendre la densité
  de l’en-tête et l’affichage du total XXXL, puis contrôler les interactions
  sur appareil. La cloche et la capsule champagne restent des écarts.
- Sur `de93823`, l’en-tête XXXL garde le nom et le sélecteur. Le
  propriétaire peut ouvrir le statut iCloud complet depuis un bouton
  dans l’en-tête. Vendre place le total et « Encaisser » en haut du panier
  défilant aux tailles d’accessibilité, et affiche les quantités sous
  les articles. À la taille habituelle, le total reste fixe en bas.
- Comparaison des [66 captures](https://github.com/yarobkl/COVI/actions/runs/46044396272/artifacts/15222004025)
  sur iPhone 16 Pro simulé avec `9BF220F7` et `38512445…`. Le total
  de 35 000 FCFA et le libellé « Encaisser » sont lisibles en XXXL.
  Le bas du bouton et les lignes du panier demandent de défiler. Dans
  Agenda, le premier rendez-vous et son horaire réapparaissent sous
  la semaine. L’ouverture du détail iCloud et les interactions sur
  appareil restent à vérifier.
  [GitHub Actions](https://github.com/yarobkl/COVI/actions/runs/46044396272)
  a validé Debug, Release et **164 XCTest sans échec**.
- Sur `abdff19`, l’indicateur champagne est appliqué à la barre native
  et à ses onglets sur iPhone. La [comparaison des 66 captures](https://github.com/yarobkl/COVI/actions/runs/46048544151/artifacts/15224108014)
  avec `38512445…` montre la capsule derrière Vendre, Tables et Agenda
  et sous Vendre en XXXL. La barre iOS conserve toute la largeur. La
  forme arrondie du conteneur et la cloche du concept restent à étudier.
  [GitHub Actions](https://github.com/yarobkl/COVI/actions/runs/46048544151)
  a validé Debug, Release et **164 XCTest sans échec** sur la révision
  `0eddcf7`, qui inclut les contrôles backend testés séparément.

### Lot 3 — Boutique

- Sur `794303c`, les familles du catalogue utilisent la valeur confirmée
  dans la fiche article. Les anciennes fiches restent accessibles dans
  « Tous » et « Non classés ». Le filtre de famille combine son résultat
  avec la recherche textuelle. La création et la modification restent
  réservées aux rôles autorisés. Un ancien instantané iCloud conserve
  la famille déjà enregistrée. Le test SQLite ouvre une base sans ce
  champ et retrouve la famille après sauvegarde et réouverture.
- Les [68 captures](https://github.com/yarobkl/COVI/actions/runs/46066156390/artifacts/15231244356)
  ont été comparées au volet Vendre de `38512445…`. En taille
  habituelle, « Chemises » sélectionné isole la chemise à 18 000 FCFA
  avec son stock et son aperçu. Le panier plein affiche toujours
  ses deux articles et le total de 35 000 FCFA. En XXXL, le filtre
  reste lisible dans le menu, tandis que le titre de l’article se
  coupe sur plusieurs lignes dans la fiche horizontale.
  [GitHub Actions](https://github.com/yarobkl/COVI/actions/runs/46066156390)
  a validé Debug, Release et **165 XCTest sans échec**.
- Sur `f833900`, les fiches passent en colonne aux tailles d’accessibilité.
  La [capture XXXL](https://github.com/yarobkl/COVI/actions/runs/46068899593/artifacts/15233046929)
  montre le titre entier sur deux lignes, 18 000 FCFA et les quatre
  unités disponibles. Le pictogramme d’ajout demande de défiler.
  La comparaison en taille habituelle retrouve la miniature et les
  capsules du concept. Les gestes et les photos réelles restent à
  vérifier sur iPhone physique. Le
  [diagnostic](https://github.com/yarobkl/COVI/actions/runs/46068899593)
  a validé Debug, Release, **165 XCTest sans échec** et 68 captures.

- Sur `62f6444`, le panier lit les miniatures enregistrées des
  articles. Un article sans photo conserve un pictogramme neutre.
  En XXXL, le panier privilégie le nom, le prix et les quantités.
- Les [66 captures](https://github.com/yarobkl/COVI/actions/runs/46061919245/artifacts/15229877678)
  ont été comparées au volet Vendre de `9BF220F7` sur iPhone 16 Pro
  simulé. Dans la capture standard, le premier article affiche la
  miniature synthétique du scénario, le second le pictogramme de
  remplacement, et les deux quantités ainsi que le total de
  35 000 FCFA restent lisibles. En XXXL, le même total et le libellé
  « Encaisser » restent visibles. Les photos réelles du commerçant
  et le parcours tactile sur appareil restent à essayer.
  [GitHub Actions](https://github.com/yarobkl/COVI/actions/runs/46061919245)
  a validé Debug, Release et **164 XCTest sans échec**.

- La planche `9BF220F7` a été inspectée. Sur Vendre, le panier apparaît dans
  une carte juste sous la recherche, au-dessus du catalogue. L’action
  d’encaissement reste au bas de l’écran. Le bandeau qui répétait le titre
  de navigation a été retiré.
- Révision [`4fb3a77`](https://github.com/yarobkl/COVI/commit/4fb3a77589e324c97f2fc37e39cf5c704dbdb66b),
  [compilation et étape XCTest réussies](https://github.com/yarobkl/COVI/actions/runs/45715459342).
  Les photos du catalogue et le raccourci scan suivent leur lot métier.
- Les captures de `87232c4` ont été comparées à la planche `9BF220F7`
  ([images GitHub Actions](https://github.com/yarobkl/COVI/actions/runs/45722744021/artifacts/15073282735)).
  Vendre affiche le panier sous la recherche et le total fixe de 35 000 FCFA.
  En espèces, la feuille affiche un montant reçu de 40 000 FCFA et une monnaie de
  5 000 FCFA. La commande de confirmation était sous la zone visible.
- La confirmation reste visible au bas de la feuille pendant le défilement.
  Sur `cf61665`, Debug, 118 XCTest et Release ont réussi ([diagnostics](https://github.com/yarobkl/COVI/actions/runs/45724727588)).
  [Cette première capture du bouton fixe](https://github.com/yarobkl/COVI/actions/runs/45724727588/artifacts/15073324402)
  confirmait sa visibilité dès l’ouverture ; les champs de réception des espèces
  nécessitaient encore un défilement avec les six moyens de paiement.
- Vérification du **26 novembre 2026**, révision `85b2e0` : compilation Debug,
  **118 XCTest réussis, 0 échec**, puis compilation Release sur simulateur,
  sans signature ([diagnostics](https://github.com/yarobkl/COVI/actions/runs/45725061764)).
  Les deux [captures Boutique en français](https://github.com/yarobkl/COVI/actions/runs/45725061764/artifacts/15074478467)
  ont été inspectées : panier regroupé dans une seule carte, total de 35 000 FCFA
  avec action fixe, six moyens de paiement, montant reçu de 40 000 FCFA,
  monnaie de 5 000 FCFA et bouton de confirmation visibles dès l’ouverture
  sur le simulateur utilisé. Les lignes de paiement sont plus compactes et
  l’icône des espèces s’affiche correctement.
- Les captures utilisent exclusivement des données synthétiques en mémoire.
  Elles n’incluent pas l’en-tête de compte ni le statut de synchronisation
  de `RootView`. Elles vérifient le rendu, sans valider les gestes de paiement,
  l’iPad, les grandes tailles de texte, les appareils physiques ni la
  synchronisation multi-comptes. La conformité visuelle complète de COVI 2.0
  et sa livraison TestFlight restent à valider.

- Le commit `87232c4` regroupe les cartes du panier et de l’encaissement
  et ajoute des scénarios de capture avec des données synthétiques en mémoire.
  GitHub Actions a validé Debug, 118 XCTest et Release sur simulateur
  ([diagnostics](https://github.com/yarobkl/COVI/actions/runs/45722744021)).
- Le panier et la caisse partagent désormais le calcul contrôlé du sous-total.
  Un résultat hors limites affiche « Montant invalide » dans le panier et
  bloque l’encaissement. Le test de dépassement couvre aussi ce calcul.
  L’état sélectionné du moyen de paiement est annoncé par VoiceOver.

- L’Accueil Boutique affiche désormais le moyen de paiement enregistré pour
  les dernières ventes. Le résumé du jour distingue les espèces, le Mobile
  Money et les autres moyens. La révision `534449b` ajoute une capture de
  cet écran avec deux ventes créées par le service de caisse dans un stockage
  en mémoire. Debug, 118 XCTest sans échec et Release sur simulateur réussis ([diagnostic](https://github.com/yarobkl/COVI/actions/runs/45731281847)).
- La [capture de l’Accueil Boutique](https://github.com/yarobkl/COVI/actions/runs/45731281847/artifacts/15077287578) a été comparée à `9BF220F7`. Elle confirme la carte de ventes (53 500 FCFA, dont 35 000 en espèces et 18 500 en Mobile Money), l’alerte stock et le moyen de paiement de la première vente visible. Le raccourci Vendre et l’espacement repoussent la seconde vente sous la ligne de flottaison. L’en-tête complet, la densité et la conformité physique iPhone/iPad restent à vérifier.

### Accueil Boutique — Densité et lisibilité

- La planche `9BF220F7` montre le bilan du jour, le suivi et deux
  ventes récentes au-dessus de la barre basse. La mise en page
  rapproche ces blocs. Le raccourci Vendre passe dans la barre
  de navigation et utilise le contrôle PIN existant.
- Le résumé aligne les paiements en taille normale et les présente
  en colonne aux tailles d’accessibilité. Les agrégats utilisent
  des montants entiers stockés et une somme décimale.
- Sur `73d7a7c`, Debug et Release, **154 XCTest sans échec** et
  43 captures. Le test de migration SQLite des anciens coûts et des
  stocks liés a aussi réussi.
  [GitHub Actions](https://github.com/yarobkl/COVI/actions/runs/45940122915)
- Les [captures iPhone](https://github.com/yarobkl/COVI/actions/runs/45940122915/artifacts/15172738754)
  comparées à `9BF220F7` montrent le résumé à 53 500 FCFA, les deux
  liens de suivi et les deux ventes récentes en entier. Le raccourci
  Vendre est visible dans la barre de navigation. Au réglage XXXL,
  la lecture des moyens de paiement se poursuit par défilement.
- La maquette montre l’en-tête de compte et un arrivage en transit.
  La capture de diagnostic commence à Accueil et présente le lien
  Arrivages. La navigation avec PIN, VoiceOver et le rendu de l’en-tête
  sur appareil physique restent à vérifier.

### Lot 3 — Restaurant

- La première grille suit la planche `2A49F962`. Le nom et la capacité
  tiennent sur la même ligne quand la largeur le permet. Les cartes
  distinguent le total en cours du reste dû après demande d’addition.
  VoiceOver annonce le filtre sélectionné.
- Le scénario simulateur `restaurant-tables` utilise le service natif pour
  ouvrir trois tables et demander une addition dans un magasin en mémoire.
  Il inclut une quatrième table libre. Debug, 118 XCTest sans échec et Release ont réussi sur
  simulateur pour la révision [`74b5386`](https://github.com/yarobkl/COVI/actions/runs/45739778882).
- La [capture de Tables](https://github.com/yarobkl/COVI/actions/runs/45739778882/artifacts/15080604096)
  a été comparée à `2A49F962`. Les filtres et leurs compteurs, les capacités,
  la table libre et les montants de 28 500, 64 000 et 19 000 FCFA sont lisibles.
  Les contours et la hauteur des cartes diffèrent encore de la maquette.
  L’en-tête de compte est hors capture. Les QR et le plan de salle configurable
  relèvent du lot 6. La vue Table 01 et le formulaire de commande restent à capturer.

- Sur `9b685f6`, le détail affiche l’heure d’ouverture de la session,
  la capacité et les états des lignes. Commander propose une recherche native
  et des boutons de quantité de 44 points avec des libellés VoiceOver.
  Le total et l’envoi en cuisine restent au bas de la feuille.
- Les scénarios simulateur `restaurant-table` et `restaurant-order` reprennent
  l’écran de session et le formulaire avec une commande de test enregistrée
  et un panier de brouillon. Debug, 118 XCTest sans échec et Release réussis sur
  simulateur ([diagnostic](https://github.com/yarobkl/COVI/actions/runs/45745812693)).
- Les [captures Table 01 et Commander](https://github.com/yarobkl/COVI/actions/runs/45745812693/artifacts/15084050627)
  ont été comparées à `2A49F962`. La session affiche trois lignes, l’état
  des plats et 28 500 FCFA à encaisser. La commande affiche une recherche
  visible, les onglets Plats et Boissons, les quantités 2 et 1, l’article
  épuisé et l’envoi fixe pour 3 articles à 25 500 FCFA. Les photos, le QR,
  le nom du serveur, les convives réels et le parcours de navigation complet
  restent à vérifier ou à intégrer. Les deux vues en capture sont ouvertes
  directement sur simulateur avec des données synthétiques.

### Lot 3 — Salon

- La planche `058F98E6` a été inspectée. L’onglet Aujourd’hui affiche le
  bandeau du jour, les passages spontanés, les rendez-vous à venir et
  les autres rendez-vous du jour. Le chiffre encaissé est réservé au propriétaire et au
  responsable. Agenda place la création en haut et conserve toute l’équipe
  disponible dans l’éditeur lorsqu’un collaborateur est filtré.
- Sur `29f60be`, Debug et Release compilent et les journaux confirment
  **118 XCTest exécutés, 0 échec** sur simulateur
  ([diagnostics macOS](https://github.com/yarobkl/COVI/actions/runs/45750702103)).
- Les [captures iPhone d’Aujourd’hui et Agenda](https://github.com/yarobkl/COVI/actions/runs/45750702103/artifacts/15086390409)
  ont été comparées à `058F98E6`. Aujourd’hui montre l’action RDV, le bandeau
  avec 4 rendez-vous et 15 000 FCFA, le passage spontané et les deux rendez-vous
  à venir. Agenda montre les filtres, les heures, les colonnes et les deux
  premiers rendez-vous. Sarah est accessible par le filtre ou le défilement.
  L’en-tête de compte est hors capture. Les lignes d’Aujourd’hui sont plus hautes
  que sur la maquette ; sur Agenda, le titre, la date et les couleurs des cartes
  diffèrent. Les deux écrans restent à rapprocher de la maquette et à vérifier
  sur appareil physique.
- La gestion explicite des fauteuils, des arrivées, des absences et des
  demandes en ligne reste à traiter dans les lots métier.
- Nouveau rendez-vous regroupe le client, la prestation avec son tarif,
  le collaborateur et le créneau. La date et la durée se règlent depuis
  la ligne Créneau. La confirmation reste au bas de la feuille et dépend
  du contrôle local de disponibilité. Le service revérifie le créneau à
  l’enregistrement.
- Sur `4cbf619`, Debug et Release compilent et les journaux confirment
  **118 XCTest exécutés, 0 échec** sur simulateur
  ([diagnostics macOS](https://github.com/yarobkl/COVI/actions/runs/45759787263)).
- Les [captures de Nouveau rendez-vous](https://github.com/yarobkl/COVI/actions/runs/45759787263/artifacts/15090135910)
  ont été comparées à `058F98E6`. La feuille affiche les deux modes, les
  quatre lignes, le tarif de 25 000 FCFA et le créneau de 15 h à 17 h. Le
  bouton fixe est actif pour le créneau libre. Lorsque le collaborateur
  a déjà un rendez-vous, l’indicateur passe au rouge et les deux actions
  d’enregistrement sont désactivées. Le rendu diffère par l’espacement,
  l’action Enregistrer dans la barre native et le détail en plusieurs
  lignes. Le dépliage du créneau, le passage spontané et l’enregistrement
  de bout en bout restent à vérifier en interaction sur appareil physique.
- Les planches `C0053217` (Clients, Fiche client) et `6155DBBE`
  (Caisse, Catalogue salon) ont été retrouvées et relues.
- Clients affiche les initiales, les visites associées à des encaissements
  distincts, la prochaine réservation ou la dernière prestation, selon
  les données disponibles. La recherche accepte les numéros avec ou
  sans espaces. La fiche groupe les préférences et notes, montre les
  trois prestations les plus récentes et fixe le bouton de réservation.
  Les statuts de fidélité et d’absence restent à modéliser.
- Sur `86c3123`, Debug et Release compilent. Les journaux confirment
  **118 XCTest exécutés, 0 échec** sur simulateur
  ([GitHub Actions](https://github.com/yarobkl/COVI/actions/runs/45762835810)).
- Les [captures Clients et Fiche client](https://github.com/yarobkl/COVI/actions/runs/45762835810/artifacts/15090249769)
  ont été comparées à `C0053217`. La liste montre la recherche, les
  initiales, une réservation à venir et les trois visites de Mireille.
  La fiche affiche les préférences et notes, trois prestations pour
  70 000 FCFA et le bouton de réservation fixe. La liste présente des
  lignes blanches pleine largeur et des initiales de couleur uniforme.
  L’onglet Clients reste visible sur la fiche. L’en-tête de compte est
  hors capture. Les filtres et états de fidélité ou d’absence dépendent
  de données métier supplémentaires. Recherche, modification et
  réservation restent à vérifier en interaction sur appareil physique.
- Prochain écran à rapprocher de sa référence : Caisse du Salon,
  planche `6155DBBE`.

### Catalogue Salon — Durée des prestations

- La planche `6155DBBE` affiche une durée à côté de chaque
  prestation. Le catalogue affiche la durée configurée et la
  suggère lors d’un nouveau rendez-vous. Les prestations
  historiques peuvent rester sans durée configurée.
- Les droits de modification du catalogue et le contrôle de
  chevauchement s’appliquent. Les instantanés CloudKit savent
  distinguer une durée supprimée et un ancien format sans durée.
- Sur `3c365fb`, Debug, Release et **157 XCTest sans échec**.
  Les tests couvrent la saisie et l’effacement de la durée, le
  refus d’une durée hors limites ou sur un produit et la lecture
  d’un ancien instantané conservant la durée locale.
  [GitHub Actions](https://github.com/yarobkl/COVI/actions/runs/45946759975)
- Les [captures iPhone](https://github.com/yarobkl/COVI/actions/runs/45946759975/artifacts/15176196356)
  ont été comparées au Catalogue `6155DBBE` et au formulaire
  `058F98E6`. Le catalogue présente 2 h 30, 45 min et 1 h. Le
  formulaire reprend 15 h–17 h depuis la prestation de 120 min.
  Sur le scénario occupé, les confirmations sont désactivées.
- Le catalogue utilise des pictogrammes. Les photos, l’affectation
  par prestation, la migration et la synchronisation sur appareils
  physiques restent à traiter ou vérifier.

### Salon — Durée sur le ticket et le rendez-vous

- Les planches `6155DBBE` et `058F98E6` affichent la durée de
  prestation dans la caisse et dans le formulaire de rendez-vous.
  Le ticket importé lit la durée du créneau enregistré. Sur une
  vente directe, la durée du catalogue est présentée comme estimation.
- L’import de rendez-vous affiche le service et la durée du créneau.
  La durée ajustée dans le formulaire apparaît à côté du tarif.
  Sur `237280a`, Debug, Release et **158 XCTest sans échec**.
  Le test couvre la durée lue sur le créneau et le rejet d’un
  intervalle vide. [GitHub Actions](https://github.com/yarobkl/COVI/actions/runs/45952983866)
- Les [captures iPhone](https://github.com/yarobkl/COVI/actions/runs/45952983866/artifacts/15178945141)
  montrent 2 h 30 sur le ticket importé (catalogue de test à 2 h),
  un total de 30 000 FCFA et 5 000 FCFA de monnaie. Le formulaire
  affiche 2 h et 25 000 FCFA, avec confirmation disponible ou
  désactivée selon le chevauchement, comme vérifié sur les deux
  scénarios. Au réglage XXXL, le ticket demande un défilement et
  le bouton Encaisser reste visible.
- L’en-tête de commerce et les interactions de sélection, de
  modification et d’encaissement restent à essayer sur appareil.

### Salon — Répertoire et fiche client

- La planche `C0053217` a été relue. Le répertoire reprend les
  filtres en capsules et les cartes indépendantes. Les filtres utilisent
  les visites encaissées distinctes et les rendez-vous à venir. Les
  règles de fidélité et le suivi des absences restent à définir.
- La fiche reprend le bouton de rendez-vous en bas. Aux tailles
  d’accessibilité, le bouton passe en haut et les indicateurs
  s’empilent. La fiche laisse le lien de retour Clients visible.
- Sur `de4a367`, les compilations Debug et Release et les **155 XCTest
  sans échec** ont réussi. Le test distingue le rendez-vous futur
  de l’historique encaissé.
  [GitHub Actions](https://github.com/yarobkl/COVI/actions/runs/45942581991)
- Les [captures iPhone](https://github.com/yarobkl/COVI/actions/runs/45942581991/artifacts/15173594071)
  ont été comparées à `C0053217`. Les capsules et cartes sont
  visibles. « RDV à venir » isole Grâce dans le scénario de test.
  La fiche masque la barre des onglets et affiche le bouton en bas.
  Au réglage XXXL, le bouton plus rejoint « Modifier » en haut et
  les indicateurs s’affichent en colonne. Les notes et l’historique
  demandent alors un défilement.
- L’en-tête complet du salon, les critères de fidélité et le
  suivi des absences restent à traiter. Recherche, édition,
  réservation et VoiceOver restent à essayer sur iPhone physique.

### Agenda Salon — Semaine et liste du jour

- Le volet Salon du concept « Trois écrans, une expérience fluide »
  présente les sept jours, une liste chronologique et une action
  de création fixe. Ces éléments sont repris dans Agenda. La
  planche `058F98E6` conserve la vue par collaborateur, accessible
  depuis la barre de navigation.
- La liste montre les rendez-vous enregistrés, leur heure et leur
  état. Les visites annulées sont exclues. Un rendez-vous futur
  ouvert depuis un jour sélectionné propose 9 h comme heure de
  départ éditable. La disponibilité reste vérifiée à l’enregistrement.
- Sur `e36325c`, Debug, Release et **151 XCTest sans échec**.
  Les [captures iPhone](https://github.com/yarobkl/COVI/actions/runs/45926818262/artifacts/15167189295)
  montrent les sept jours en français, quatre visites avec des états
  distincts et le bouton fixe. La grille présente les filtres et
  colonnes de `058F98E6`. Les photos de clientes et les créneaux
  disponibles dessinés sur la planche restent à traiter avec les
  données et autorisations correspondantes.
- La première capture au réglage XXXL a montré que le bouton fixe
  prenait trop de place. Le correctif déplace l’action dans la
  barre de navigation aux tailles d’accessibilité et rapproche
  le calendrier du titre du jour. Les [nouvelles captures](https://github.com/yarobkl/COVI/actions/runs/45929125528/artifacts/15168637216)
  confirment que l’action est en haut, que le jour actif est
  centré dans la semaine défilante et que le premier rendez-vous
  est visible en entier au réglage XXXL.
- Sur `4cc5bcb`, les compilations Debug et Release, les **151 XCTest
  sans échec** et les captures ont réussi. Les essais de navigation,
  de geste horizontal et de VoiceOver sur iPhone physique restent
  à faire.
  [GitHub Actions](https://github.com/yarobkl/COVI/actions/runs/45929125528)

### Suite du lot 1

Le correctif d’annulation CloudKit `0872560` a également passé la compilation
et l’étape XCTest sur simulateur ([GitHub Actions](https://github.com/yarobkl/COVI/actions/runs/45698668245)).

Auditer la migration SwiftData et les conflits de synchronisation selon le contrat
COVI 2.0, puis ajouter les régressions nécessaires avant les changements d'identité
et d'équipes. Les invitations multi-comptes et le QR restaurant demandent encore
une décision de backend. La conformité visuelle nécessite les références originales.
Le passage TestFlight reste soumis aux validations prévues dans le contrat produit.


Dernier audit : 19 novembre 2026 — dépôt `yarobkl/COVI`, branche source
`feature/covi-native-swiftui-cloud` laissée intacte ; travail isolé sur
`wip/covi-native-20261119-no-testflight` (diagnostic distant).

Le checkout a été reconstruit depuis le dernier commit distant `acd3f383`.
Les changements non publiés du précédent environnement ne figuraient **pas** dans GitHub.
Ce tableau repart donc de l'état **vérifié du code distant**, pas des anciens pourcentages annoncés.

## Critère de notation

- 0 % : absent ; 25 % : squelette ; 50 % : parcours principal partiel ; 70 % : utilisable sur cas normal ;
  90 % : parcours complet, erreurs, états vides et tests compilés ; 100 % : vérifié sur iPhone contre les maquettes.
- **Aucun module ne peut obtenir 90 % sans compilation iOS et tests sur simulateur/iPhone.**
- L'outil Xcode/Swift n'est pas installé dans cet environnement Linux. L'analyse syntaxique locale
  ne remplace pas une compilation ; **les compilations et XCTest réels sont assurés par le workflow
  macOS distinct, sans signature**, détaillé en fin de document.

| Module | Initial distant | Actuel, estimé | Ce qui reste avant 90 % |
| --- | ---: | ---: | --- |
| Coque iOS SwiftUI / navigation | 65 % | 72 % | Validation visuelle iPhone/iPad, tests VoiceOver |
| Accueil et parcours de première ouverture | 55 % | 70 % | Comparaison des 46 écrans approuvés, animations |
| Identité locale sans mot de passe | 0 % | 81 % | Tests XCTest exécutés, récupération/export de compte |
| Connexion native Apple | 0 % | 68 % | Validation réelle Sign in with Apple et profil déjà provisionné |
| Persistance SwiftData locale | 62 % | 70 % | Migration de schéma, tests de corruption/restauration |
| Répertoire d'établissements iCloud privé | 0 % | 65 % | Tests multi-iPhone, collisions et hors-ligne prolongé |
| Journal CloudKit des renommages / remboursements | 40 % | 48 % | Tests de rejeu et résolution des conflits |
| Synchronisation CloudKit **des données métier** | 5 % | 72 % | Schéma préparé en développement dans la console Apple ; pas déployé en production, tests physiques et partage inter-comptes encore nécessaires |
| Multi-appareils propriétaire | 15 % | 74 % | XCTest supplémentaires de convergence et conflits indépendants ; CloudKit réel sur deux iPhone non testé |
| Multi-personnel / rôles | 25 % | 30 % | Invitations, identité stable du personnel, permissions |
| Boutique : catalogue | 65 % | 81 % | Catégories, tests d'usage sur iPhone, synchronisation catalogue |
| Boutique : stock / balles / inventaire | 64 % | 83 % | Historique complet, coût de revient, tests de stock concurrents |
| Boutique : caisse / confirmation manuelle | 75 % | 81 % | Tests physiques, coupure réseau, remboursement partiel |
| Boutique : reçus / historique | 28 % | 84 % | Impression système et tests UI sur iPhone |
| Restaurant : salle et tables | 66 % | 78 % | Réservations, flux multi-serveurs, tests iPhone |
| Restaurant : commandes et cuisine | 64 % | 76 % | Annulation / corrections, calculs avancés, tests |
| Restaurant : règlement en caisse | 66 % | 82 % | Reçu imprimable, tests concurrence et double paiement sur appareil |
| Salon : équipe réelle | 5 % | 79 % | Historique des affectations, rôles, tests UI |
| Salon : agenda / rendez-vous | 61 % | 83 % | Plages horaires avancées, rappels et tests iPhone |
| Salon : catalogue / encaissement | 66 % | 83 % | Corrections et retours avancés, tests multi-iPhone et synchronisation catalogue |
| Salon : clients / fiches | 65 % | 79 % | Consentements, export, suppression, tests iPhone |
| Salon : rapports / commissions | 55 % | 65 % | Périodes, réconciliation financière, tests |
| Dépenses (trois métiers) | 0 % | 82 % | Tests réels multi-iPhone, confidentialité des exports et rapports de marge à ajouter |
| Trésorerie mensuelle multi-métier | 0 % | 79 % | Recoupement sur appareils, tests UI, contrôle des fichiers CSV exportés |
| Paiements externes manuels (sans SDK de paiement) | 65 % | 78 % | Traçabilité du moyen de paiement et reçus réels |
| Sécurité PIN et accès caisse simplifié | 52 % | 76 % | Tests exécutés, parcours d'enrôlement simplifié |
| Aide et accessibilité | 25 % | 30 % | Guide initial, Dynamic Type, VoiceOver, états erreur/vides |
| Conformité aux 46 maquettes | Non vérifiée | Non vérifiée | Maquettes et comparaison sur iPhone indispensables |
| Journal des événements métier local | 30 % | 82 % | Protocole de réplication effectif, purge sécurisée et résolutions de conflits |
| Tests unitaires iOS | 25 % | 90 % | 113/113 XCTest réussis sur `4f037fe` ; parcours physiques et validations CloudKit multi-appareils encore nécessaires |
| Build et tests globaux iOS | 0 % | 86 % | Compilation + 113 XCTest réussis sur macOS sans signature ; tests visuels indisponibles |
| Livraison TestFlight native | En pause | 45 % | Le préflight réel a refusé le profil App Store existant : il ne contient pas les entitlements CloudKit. Archive, schéma Production et traitement Apple restent bloqués ; aucune signature modifiée |

## Changements réellement effectués dans ce lot

1. Restaurer un checkout indépendant du dépôt GitHub d'origine, sans modifier la branche distante.
2. Auditer les instructions de dépôt, schémas, écrans SwiftUI et points d'accès réseau.
3. Remplacer la dépendance Supabase Auth par une session Apple et une identité locale en Keychain.
4. Ajouter le bouton système Sign in with Apple et le contrôle de validité des identifiants restaurés.
5. Fournir un parcours local sans email, mot de passe ni abonnement.
6. Conserver les identifiants locaux entre lancements et éviter l'effacement des données au logout.
7. Supprimer les paramètres Supabase, la vitrine web et les appels REST de la cible iOS.
8. Remplacer la vitrine externe par une fiche native exportable via partage système et QR hors-ligne.
9. Ajouter un répertoire d'établissements privé CloudKit avec fusion prudente et limite 3.
10. Récupérer les établissements après connexion Apple sur un second appareil.
11. Afficher l'état de chargement, l'erreur iCloud et une action de relance.
12. Autoriser la caisse propriétaire sans PIN initial, et imposer le PIN une fois configuré.
13. Fermer la caisse en cas d'erreur Keychain ; valider les quatre chiffres ASCII.
14. Corriger le risque de double décrément de stock par articles dupliqués.
15. Remplacer les collaborateurs fictifs du salon par des fiches SwiftData administrables.
16. Brancher le vrai personnel sur l'agenda, les rendez-vous et les encaissements salon.
17. Préserver l'historique après désactivation d'un collaborateur.
18. Prendre en charge Airtel, MTN, Orange, Moov et espèces avec confirmation en caisse.
19. Construire des reçus natifs vérifiant le total, la remise et les paiements.
20. Brancher le partage des reçus en boutique, restaurant et salon.
21. Ajouter des tests de session, fusion CloudKit, stock, caisse, salon et reçus.
22. Vérifier la syntaxe des fichiers Swift par analyseur syntaxique (aucune erreur détectée).
23. Ajouter une archive iCloud privée immuable des paiements confirmés, indépendante de l'inventaire.
24. Conserver noms, prix unitaires et montants exacts sur les reçus synchronisés.
25. Détecter les doublons, collisions et divergences de montants lors du rejeu de reçus CloudKit.
26. Empêcher qu'une archive distante modifie le stock ou confirme un paiement non enregistré.
27. Ajouter les tests de sérialisation, réimportation idempotente et isolation inter-établissements.
28. Lier définitivement une identité COVI à son compte iCloud privé pour empêcher un changement de compte silencieux.
29. Journaliser la création de produits, les arrivages, les balles et les ajustements de stock boutique.
30. Journaliser la création des tables, les articles de menu et leur disponibilité au restaurant.
31. Journaliser la création, désactivation et réactivation des collaborateurs du salon.
32. Journaliser les créations, modifications et annulations de rendez-vous et de fiches clients salon.
33. Tracer la réception initiale du stock du salon avec un mouvement comptable.
34. Ajouter des tests de cycle restaurant, doubles règlements et événements métier salon.
35. Rendre les journaux Boutique entièrement transactionnels pour création, arrivages et stock.
36. Journaliser les changements de cartes et de tables restaurant, avec retour arrière sur erreur.
37. Associer chaque rendez-vous salon à un acteur et journaliser sa création.
38. Journaliser la modification du profil client salon et les annulations de rendez-vous.
39. Journaliser l'ajout des prestations, produits et quantités initiales du salon.
40. Ajouter un test du parcours complet restaurant : table, commande, cuisine, règlement, idempotence.
41. Empêcher une identité COVI de réutiliser silencieusement le CloudKit privé d'un autre compte iCloud.
42. Persister la fiche de profil locale SwiftData lors de la connexion native.
43. Remplacer les identifiants UUID affichés au personnel par des noms lisibles.
44. Permettre le changement du nom de profil sans connexion réseau et le tester.
45. Déplacer la déconnexion dans les réglages du compte, pour ne pas encombrer l'écran principal.
46. Ajouter une confirmation explicite avant toute déconnexion.
47. Garder l'état de synchronisation discret et compatible avec les petits écrans.
48. Permettre le choix du moyen de paiement réel à la caisse du restaurant.
49. Exiger le montant d'espèces reçu, avec calcul de la monnaie à rendre.
50. Exiger une confirmation humaine explicite pour chaque règlement Mobile Money au restaurant.
51. Refuser le règlement d'une addition vide et toute tentative de deuxième encaissement.
52. Écrire le moyen de règlement effectif et le montant reçu sur le paiement du restaurant.
53. Ajouter des tests pour les espèces insuffisantes, les paiements mobiles non confirmés et les additions vides.
54. Vérifier les détails immuables des reçus iCloud lors de leur réconciliation (libellés, acteurs, périodes, sommes encaissées).
55. Ajouter des tests de divergence entre reçus locaux et reçus déjà archivés.
56. Exécuter pour la première fois l'app et les XCTest en véritable Xcode macOS distant, sans code signing.
57. Isoler la cause des 28 échecs de tests du simulateur : Keychain refuse les opérations sans entitlement (`-34018`).
58. Introduire une abstraction de stockage sécurisé injectable, conservant Keychain dans la production iOS.
59. Remplacer uniquement le stockage des tests par une implémentation mémoire déterministe.
60. Ajouter des scénarios d'échec du stockage sécurisé prouvant que le propriétaire et la session restent bloqués si la clé est inaccessible.
61. Corriger le rafraîchissement de la session PIN pour utiliser la même horloge que les vérifications d'inactivité.
62. Tester précisément la prolongation de session et l'expiration après deux minutes.
63. Permettre au propriétaire de gérer son établissement sans avoir à créer un second code maître.
64. Maintenir la vérification du code maître lorsqu'il a été volontairement configuré.
65. Refuser toute modification sensible lorsque la lecture du stockage sécurisé est indisponible.
66. Distinguer la confirmation d'un remboursement réellement remis de tout paiement automatisé.
67. Ajouter l'édition native des noms et des prix des produits boutique.
68. Refuser les articles dupliqués dans un même établissement (casse et espaces ignorés).
69. Interdire la modification d'un article appartenant à une autre boutique.
70. Conserver les libellés et prix historiques sur les tickets déjà encaissés après modification du catalogue.
71. Journaliser les mises à jour de catalogue de manière transactionnelle.
72. Ajouter des tests pour les changements de prix, les doublons et le cloisonnement des établissements.
73. Afficher les remboursements manuellement confirmés sur les reçus natifs.
74. Conserver l'encaissement d'origine visible même si un remboursement intégral est enregistré.
75. Ajouter la mention de remboursement aux reçus partagés par le système iOS.
76. Vérifier le rattachement du remboursement au bon paiement, propriétaire et établissement.
77. Ajouter des tests de reçu remboursé et de remboursement provenant d'un autre propriétaire.
78. Exiger la confirmation humaine au niveau du service métier salon avant tout encaissement.
79. Tester qu'un paiement salon non confirmé ne touche ni le stock ni les enregistrements de caisse.
80. Ajouter la recherche native de clients salon par nom et téléphone.
81. Afficher des états vides explicites lorsque le salon n'a aucun client ou aucune correspondance.
82. Demander confirmation avant d'annuler un rendez-vous, en conservant son historique.
83. Tester la libération du créneau après annulation et interdire l'annulation d'un rendez-vous encaissé.
84. Ajouter l'édition native des plats, boissons, catégories et prix du restaurant.
85. Protéger les tickets déjà envoyés en cuisine lorsque les prix de la carte changent.
86. Ajouter un test restaurant de mise à jour de menu et de conservation du ticket historique.
87. Ajouter l'édition du nom et de la capacité des tables de restaurant lorsqu'elles sont libres.
88. Bloquer la modification des tables occupées et empêcher les noms de table dupliqués.
89. Vérifier par XCTest que le restaurant interdit le règlement tant que les plats ne sont pas servis.
90. Vérifier par XCTest qu'un plat en rupture ne peut pas être envoyé et qu'aucun ajout n'est possible après l'addition.
91. Obtenir une compilation iOS native sans signature réussie sur un hôte macOS Xcode.
92. Obtenir une exécution complète de 53 XCTest sur simulateur avec zéro échec, zéro code de distribution.
93. Recenser les 23 catégories réelles de dépenses existantes dans la version web COVI.
94. Créer un modèle SwiftData natif pour les dépenses avec montant entier, acteur, catégorie, date et note.
95. Mettre à disposition la saisie des dépenses pour propriétaires et responsables des trois métiers.
96. Construire un journal des dépenses par mois avec total et états vides.
97. Permettre l'annulation non destructive d'une dépense par le propriétaire, en conservant une trace d'audit.
98. Journaliser la saisie et l'annulation de dépense dans l'outbox transactionnelle.
99. Ajouter des tests pour les montants invalides, le cloisonnement, le refus d'annulation non autorisée et l'idempotence.
100. Ajouter un tableau de trésorerie natif utilisable par les trois métiers.
101. Basculer le calcul du chiffre d'affaires sur les paiements réellement confirmés plutôt que les commandes seulement ouvertes.
102. Déduire les remboursements réels et les dépenses actives du mois sélectionné.
103. Regrouper les entrées par moyen de paiement et les sorties par catégorie.
104. Éviter de présenter ce solde net comme un bénéfice comptable ou un solde bancaire.
105. Vérifier la séparation stricte entre établissements et périodes dans les statistiques.
106. Ajouter des tests de calcul et d'exclusion des dépenses annulées.
107. Analyser le diagnostic Xcode de la carte restaurant et corriger la collision entre erreur attrapée et état d'interface.
108. Corriger le même risque d'ombre portée sur les écrans de dépenses ajoutés dans ce lot.
109. Mettre à jour la documentation Xcode pour ouvrir le vrai projet plutôt que recréer un template.
110. Expliquer clairement le mode de diagnostic sans signature ni distribution TestFlight.
111. Ajouter une aide intégrée pour la saisie des dépenses et la lecture du bilan financier.
112. Renforcer les droits d'enregistrement des dépenses : propriétaire ou responsable actif seulement.
113. Ajouter des tests de refus pour les caissiers et les responsables désactivés.
114. Permettre la correction native du nom du client salon sans perdre son historique.
115. Contrôler la longueur des noms, téléphones, notes et préférences avant enregistrement.
116. Tester la modification de fiche client et son journal d'audit.
117. Ajouter les messages d'état vide au catalogue boutique et aux recherches sans résultat.
118. Expliquer clairement l'absence de plats disponibles dans l'éditeur de commande du restaurant.
119. Afficher l'état « aucune commande » dans la cuisine sans laisser un écran vide.
120. Guider le salon lorsque l'équipe, les clients ou le catalogue n'ont pas encore été configurés.
121. Générer un PDF de reçu directement sur l'iPhone avec le moteur PDF natif Apple.
122. Paginer les lignes longues du reçu sans WebView ni bibliothèque externe.
123. Rendre le PDF disponible dans la feuille de partage iOS.
124. Conserver la mention des remboursements dans le PDF partagé.
125. Ajouter un XCTest ouvrant le document PDF avec PDFKit et vérifiant son contenu.
126. Retirer le faux QR de table qui n'effectuait aucune vraie commande native et pouvait troubler le personnel.
127. Remplacer le sélecteur de boutique inutile par un titre simple lorsque le propriétaire n'a qu'un établissement.
128. Réaffirmer la règle produit validée : trois établissements actifs maximum par propriétaire.
129. Unifier cette limite entre l'accueil local, la création SwiftData et le répertoire privé iCloud.
130. Autoriser à nouveau la création après archivage d'un établissement, sans supprimer l'historique.
131. Ajouter un test de la limite multi-établissements et de l'isolation entre propriétaires.
132. Introduire la synchronisation des dépenses entre appareils via CloudKit privé Apple.
133. Répliquer la création d'une dépense comme un fait immuable, sans service web externe.
134. Répliquer séparément son annulation, en conservant la preuve de l'opération initiale.
135. Définir des identifiants déterministes pour rendre le rejeu des annulations idempotent.
136. Gérer les événements CloudKit reçus dans le désordre, grâce à une file locale d'annulations en attente.
137. Refuser les montants, propriétaires, établissements ou contenus contradictoires entre appareils.
138. Lier les marqueurs de dépenses au même compte iCloud privé et conserver un jeton de reprise par établissement.
139. Ajouter des tests de réimportation, désordre des événements, isolation et déterminisme des identifiants.
140. Documenter honnêtement la portée du CloudKit actuel : dépenses et reçus oui, stock et rendez-vous pas encore.
141. Canoniser l'encodage JSON des faits de dépenses pour limiter les divergences de rejeu multi-appareils.
142. Refuser la propagation d'une annulation de dépense émise par une identité autre que le propriétaire.
143. Ajouter un test de rejet des annulations iCloud sans auteur légitime.
144. Signaler à l'utilisateur les annulations de dépenses encore en attente de leur événement d'origine.
145. Ajouter un écran natif d'état des stocks à la boutique.
146. Distinguer quantitativement stock physique, quantités réservées et unités disponibles.
147. Calculer la valeur disponible au prix de vente sans la présenter comme un bénéfice.
148. Signaler les articles faibles et les inventaires incohérents sans fausser les totaux.
149. Ajouter des tests de valorisation, stocks réservés, anomalies et isolation des autres boutiques.
150. Ajouter le changement de créneau d'un rendez-vous salon sans effacer l'historique de réservation.
151. Vérifier les conflits à la fois du client et du collaborateur lors du changement de rendez-vous.
152. Bloquer la modification des rendez-vous annulés ou déjà encaissés.
153. Ajouter un formulaire SwiftUI natif pour déplacer les rendez-vous depuis l'agenda.
154. Préserver le journal métier de modification et l'identifiant stable du rendez-vous.
155. Tester le déplacement, la libération de l'ancien créneau, les collisions et l'accès inter-établissements.
156. Permettre la suspension temporaire des ventes d'un article boutique sans suppression.
157. Préserver les ventes et les mouvements de stock historiques lors de sa désactivation.
158. Interdire toute nouvelle vente d'un article suspendu, même si le panier existait déjà.
159. Permettre la réactivation du catalogue sans recréation ni doublon d'article.
160. Rendre visibles les références suspendues à l'inventaire mais les masquer de la caisse.
161. Journaliser et tester la suspension, la réactivation et l'idempotence des changements d'état.
162. Vérifier que les alertes de stock faible ignorent les références volontairement suspendues.
163. Concevoir un export CSV local iOS ouvrable dans Fichiers, sans service distant.
164. Sérialiser de façon déterministe les colonnes et les lignes de CSV en UTF-8.
165. Échapper correctement les virgules, guillemets et retours à la ligne du contenu.
166. Réduire les risques d'injection de formules dans les tableurs lors d'un export des libellés saisis.
167. Exporter le stock de la seule boutique active, avec ses identifiants et libellés.
168. Inclure le stock physique, les réservations, les disponibilités et les articles suspendus.
169. Exporter le journal mensuel des dépenses avec notes et événements annulés conservés.
170. Ajouter une mise en garde explicite avant la sauvegarde d'un journal pouvant contenir des notes privées.
171. Exporter le bilan financier mensuel dans un tableau CSV cohérent et lisible.
172. Séparer les encaissements, les remboursements, les dépenses et le solde net des flux.
173. Inclure les ventilations par moyen de paiement et catégorie de dépense.
174. Ajouter des tests CSV pour les citations, injections de formules et montants négatifs.
175. Tester l'isolation inter-boutiques lors de l'export des stocks.
176. Tester les exports des dépenses annulées et les agrégats de trésorerie.
177. Centraliser la création de prestations et produits du salon dans un service métier transactionnel.
178. Valider noms, prix, nature de service et niveaux de commission avant création.
179. Interdire les références dupliquées sans distinction de casse ou d'accents.
180. Refuser la modification du catalogue provenant d'un salon différent.
181. Vérifier la commission entre 0 et 100 % pour chaque référence.
182. Distinguer le stock initial des produits physiques et les prestations sans inventaire.
183. Conserver le premier mouvement de stock et sa piste d'audit à la création du produit.
184. Permettre la modification des noms et des prix du catalogue depuis une fiche native.
185. Garder le nom et le prix d'origine sur les tickets déjà encaissés après modification du catalogue.
186. Permettre la correction du taux de commission pour les futures ventes sans réécrire les commissions passées.
187. Conserver l'identifiant du service sur les rendez-vous antérieurs lors d'une édition.
188. Permettre la suspension temporaire d'une prestation ou d'un produit salon sans suppression.
189. Réactiver une référence avec le même identifiant et le même historique.
190. Interdire les nouvelles réservations de prestations suspendues.
191. Interdire l'encaissement direct des références suspendues au niveau du service métier.
192. Préserver la possibilité d'encaisser une prestation déjà réservée avant sa suspension.
193. Afficher la disponibilité dans le catalogue et retirer les références suspendues des sélecteurs de réservation.
194. Ajouter une fiche SwiftUI pour les modifications et la disponibilité des prestations et produits.
195. Permettre le recomptage manuel du stock de soin dans le salon.
196. Interdire un recomptage qui ferait passer le stock physique sous les unités réservées.
197. Consigner les ajustements de stock salon comme mouvements non destructifs avec motif et acteur.
198. Ajouter des tests d'invalidité de catalogue, doublons, limites de taux et isolation inter-salons.
199. Ajouter des tests de prix et commissions historiques ainsi que d'inventaire du salon.
200. Tester le cycle suspension → refus de réservation / vente directe → encaissement d'ancien RDV → réactivation.
201. Éviter le calcul d'un stock négatif ou incohérent lors de l'ajout boutique au panier.
202. Détecter les débordements d'entiers dans l'export CSV d'un inventaire corrompu.
203. Tester l'export d'un inventaire contenant des quantités impossibles sans plantage.
204. Ajouter le franc congolais CDF, le franc rwandais RWF et le franc burundais BIF aux devises initiales.
205. Expliciter la devise de chaque commerce plutôt que de supposer que toute l'Afrique utilise le FCFA.
206. Permettre le choix de la devise dès la création de l'établissement.
207. Empêcher la création dans une devise non prise en charge par les montants entiers.
208. Afficher les devises disponibles dans les réglages propriétaires iOS.
209. Exiger le contrôle du code maître avant une modification de devise existante.
210. Interdire une modification de devise après l'enregistrement de produits, ventes, dépenses ou arrivages.
211. Remplacer les libellés FCFA fixes des prix, remises et reçus boutique par la devise du commerce.
212. Calculer et afficher la monnaie à rendre dans la même devise que l'encaissement boutique.
213. Corriger la devise des coûts de balles, des valorisations et de la saisie de prix.
214. Utiliser la devise de l'établissement pour les prix, additions et montants reçus du restaurant.
215. Utiliser la même devise pour les tickets envoyés en cuisine et les modifications de la carte.
216. Corriger la devise des rendez-vous, encaissements et articles du salon.
217. Corriger la devise du rapport de commissions et des fiches clients salon.
218. Afficher la devise exacte lors de la saisie des dépenses communes aux trois métiers.
219. Ajouter un XCTest de reçu CDF pour vérifier l'absence de conversion ou d'étiquette FCFA erronée.
220. Tester le verrouillage du changement de devise après création d'une dépense ou d'un article, avec isolation inter-commerces.
221. Inclure les arrivages de balles dans le schéma isolé des tests de protection des devises.
222. Vérifier qu'un premier arrivage bloque les changements de devise comme toute autre opération financière.
223. Limiter les collaborateurs affichés dans le rapport salon à la période effectivement sélectionnée.
224. Afficher un état vide explicite lorsqu'un salon n'a ni rendez-vous ni vente dans la période.
225. Préciser que le chiffre après commissions ne déduit pas encore les charges de l'établissement.
226. Définir un format privé CloudKit versionné pour chaque donnée opérationnelle, sans dépendance web.
227. Modéliser les états synchronisables du catalogue, des arrivages et des mouvements de stock immuables.
228. Modéliser les fiches clients, collaborateurs, disponibilités et réservations salon.
229. Modéliser les tables, commandes ouvertes et lignes de préparation du restaurant.
230. Modéliser les historiques de commissions salon et les droits d'accès des responsables.
231. Maintenir les paiements et remboursements dans leurs journaux vérifiés existants plutôt que les déduire d'un état distant.
232. Ajouter un contrôle compare-and-swap CloudKit refusant d'écraser une mise à jour concurrente.
233. Enregistrer localement la dernière version iCloud connue de chaque entité.
234. Refuser une mise à jour distante qui écraserait un changement hors ligne non envoyé.
235. Appliquer les articles et dépendances avant les mouvements, ventes et réservations.
236. Appliquer les entrées de stock une seule fois, sans recopier le compteur physique comme une vérité distante.
237. Vérifier que chaque compteur de stock correspond à la somme de son historique d'entrées et de sorties.
238. Empêcher qu'une quantité incohérente ou concurrente devienne négative après synchronisation.
239. Détecter les rendez-vous en concurrence sur le même créneau, client ou collaborateur.
240. Permettre à un reçu confirmé de terminer une commande restaurant ouverte reçue d'un autre appareil.
241. Refuser le passage de payé à non payé lorsqu'une ancienne commande ouverte arrive en différé.
242. Séparer les synchronisations propres à chaque établissement et à chaque identité iCloud.
243. Intégrer les nouveaux états opérationnels dans la persistance locale SwiftData.
244. Lancer les cycles métiers dans le statut de synchronisation propriétaire sans polling serré.
245. Ajouter des tests de réimportation, inventaires, conflits concurrents et cycle restaurant multi-appareils.
246. Empêcher toute modification rétroactive des mouvements de stock, des balles et des commissions importés.
247. Tester la réplication des annulations de rendez-vous en conservant l'identifiant et l'historique.
248. Tester le refus de deux rendez-vous concurrents pour un même collaborateur.
249. Tester le refus d'une sortie de stock qui ferait passer l'inventaire total sous zéro.
250. Réduire les lectures SwiftData de lignes de cuisine aux seules commandes ouvertes de l'établissement.
251. Conserver exactement les UUID des articles importés afin que stocks, rendez-vous et lignes restent liés.
252. Empêcher qu'un ancien état de table rouvre une addition déjà réglée par un reçu vérifié.
253. Tester l'arrivée du reçu avant un ancien état de salle dans le simulateur.
254. Documenter la réplication CloudKit explicite, les comptes Apple et l'absence de partage du personnel entre identifiants.
255. Auditer les types CloudKit réellement présents dans le conteneur Apple `iCloud.com.covi.app`.
256. Créer les trois types `COVIAccountIndex`, `COVIEvent` et `COVIOperationalState` dans le schéma de développement Apple.
257. Ajouter à chacun un champ `payload` de type `Bytes`, sans toucher aux données métier ni aux profils Apple.
258. Vérifier que le schéma de production est vide et inspecter la prévisualisation de déploiement, sans déployer.
259. Centraliser les noms des record types et du champ `payload` pour éviter des divergences entre le code et CloudKit.
260. Tester deux stocks locaux indépendants avec ventes concurrentes valides et refus de survente du dernier article.
261. Tester les rendez-vous salon concurrents sur deux copies distinctes d'un établissement.
262. Documenter les tests physiques restants et la limite d'ACL de `CKShare` avant toute invitation d'employés.
263. Remplacer la cible hybride de l'ancien workflow TestFlight manuel par le projet SwiftUI/XcodeGen natif, avec préflight XCTest, contrôle du profil CloudKit Production et de Sign in with Apple, version supérieure à 1.0.7 et envoi soumis au drapeau explicite `uploadToTestFlight`. Aucun certificat ni profil Apple n'est créé ou modifié.
264. Exécuter un véritable préflight manuel macOS sans envoi (`uploadToTestFlight=false`, action `44516821945`, commit `8182716`) ; valider l'équipe, le Bundle ID et Sign in with Apple, puis constater le blocage de sécurité : le profil App Store existant ne contient ni conteneur ni service CloudKit ni environnement Production. Arrêt avant compilation/signature/envoi, comme prévu.

## Vérification macOS sans signature (branche de diagnostic uniquement)

Le workflow GitHub Actions `COVI Native iOS Diagnostics` s'exécute sur la branche
`wip/covi-native-20261119-no-testflight`, distincte de la branche Xcode Cloud.
Le second lancement a **compilé l'app et ses tests avec succès** (`build-for-testing`, étape 6).
Il a ensuite exécuté 46 XCTest : 18 réussis, 28 en échec, **dont les erreurs sont toutes liées à
l'accès Keychain non signé** (`OSStatus -34018`, ou refus de caisse qui en découle).
La signature étant volontairement interdite, le stockage sécurisé a été rendu injectable,
avec Keychain inchangé en production et un stockage isolé en mémoire dans les XCTest.
Le troisième lancement de référence (`765f157`, action `44473901012`) a ensuite
**réussi la compilation et les 53 XCTest** sans aucune erreur.
Un quatrième lancement (`b0944ac`) a permis de trouver, au compilateur, deux
affectations ambiguës dans le nouvel éditeur restaurant ; elles ont été corrigées
avant le lancement du lot incluant également dépenses et trésorerie.
Le cinquième lancement (`eebf54c`, action `44475555009`) a **compilé et exécuté
68 XCTest sans aucun échec**. Le lancement ultérieur (`32a49d`, action `44489621987`,
job `135441631979`) a **compilé et exécuté 78 XCTest sans aucun échec**, y compris
le journal CloudKit des dépenses. Les changements de rendez-vous, la suspension boutique
et leurs tests, ainsi que les exports CSV, ont ensuite fait l'objet de
lancements supplémentaires du même workflow de diagnostic.
Depuis, les deux lancements suivants ont également réussi : `3ffe8d4` avec **84/84**
XCTest et `1a6c74e` avec **88/88** XCTest. Le lancement `2b02e7d` a réussi
**92/92 XCTest**, validant le catalogue salon, ses commissions et les blocages
de vente. Le lot de devises d'Afrique centrale et les corrections ajoutées
ensuite ont également été validés : le lancement `68c7de5`, action `44492890062`,
a **compilé l'intégralité du projet et exécuté 97/97 XCTest sans échec** sur
simulateur iPhone macOS, sans signature, sans archive et sans TestFlight.
Ce contrôle ne crée **ni archive de distribution ni provisioning**, et ne valide pas les maquettes.
Le premier lot de miroirs opérationnels (`7b30a00`, action `44500183345`)
**compile sans erreur**, mais son exécution de **108 XCTest présentait 7 échecs**,
liés aux références des articles restaurés avec un identifiant aléatoire.
Le correctif conserve désormais l'identifiant source ; son nouveau contrôle
macOS et le test de table réglée ont ensuite réussi : révision distante
**`2d7e912`**, action **`44501925643`**, job **`135483623881`** :
**build-for-testing réussi et 109/109 XCTest réussis, 0 échec**.
Cette validation couvre la fusion SwiftData en mémoire ; elle ne prouve pas
la disponibilité du CloudKit privé de production ou le partage entre comptes Apple.

L'audit suivant a ouvert **le véritable conteneur Apple** `iCloud.com.covi.app` :
les trois types COVI et leurs champs `payload: Bytes` ont été créés dans le
schéma **Development**. Le schéma **Production** ne comportait aucun type.
La prévisualisation du déploiement annonce trois nouveaux types et des
modifications aux rôles système ; le déploiement a été annulé avant toute
action sur la production. Le protocole détaillé de validation physique et de
partage inter-comptes est dans `native-ios/CLOUDKIT_VALIDATION.md`.
Le lancement de diagnostic suivant, **`4f037fe`**, action GitHub
**`44511213881`** (job `135515635113`), a **compilé sans erreur** et
**exécuté 113/113 XCTest, 0 échec**. Les nouveaux tests valident les deux
bases SwiftData de téléphones simulés, y compris les ventes concurrentes et
l'agenda hors-ligne ; les deux vrais iPhone demeurent nécessaires.

Après l'autorisation de préparer un TestFlight interne, le workflow manuel
`.github/workflows/ios-testflight.yml` a été redirigé vers le projet **natif**
`native-ios/COVI.xcodeproj` (schéma `COVI`). Le mode sans envoi vérifie les
secrets existants, les entitlements du profil de distribution, le projet
généré et les XCTest. Le mode signé est conditionné à une sélection explicite
et contrôle le Bundle ID `com.covi.app`, la version, la signature et l'accès
au CloudKit Production avant transmission. La syntaxe YAML et des 11 scripts
Bash a été vérifiée localement ; **le workflow n'a pas encore été exécuté sur
macOS**, le profil de signature n'est pas encore certifié compatible, et
aucune archive n'a été transmise à Apple.

Le préflight GitHub Actions **`44516821945`** (job `135534878731`) a ensuite
confirmé que la branche et tous les secrets configurés étaient disponibles.
Le profil existant porte le bon Team ID, le Bundle ID `com.covi.app` et
`Sign in with Apple`, mais **aucun des trois droits CloudKit requis**
(identifiant de conteneur, service et environnement `Production`). Le workflow
s'est interrompu avant la compilation et avant tout envoi, conformément aux
protections. Le profil ne sera pas recréé ni modifié par cet agent.

L'inspection du diff **avant** déploiement CloudKit Production a montré que
les trois nouveaux record types recevraient en base **publique** les droits
`GRANT READ TO "_world"`, `GRANT CREATE TO "_icloud"` et
`GRANT WRITE TO "_creator"`. Les zones privées actuellement utilisées par
COVI ne dépendent pas de ces droits publics, mais une publication telle quelle
permettrait de lire les éventuels enregistrements publics de ces types sans
authentification. **Déploiement suspendu** en attendant la confirmation précise
du retrait des droits publics de ces trois types ; le type `Users` préexistant
doit rester inchangé.

## Passage natif lot 3 — Salon Aujourd’hui (29 novembre 2026)

- Reprise au dernier commit distant vert `5b43685`, sans modifier le backend, la signature ou la production.
- Commit fonctionnel `9a35fa0` sur `feature/covi-2-native` : deux identifiants d’accessibilité stables et `SalonTodayInteractionTests.swift` couvrent l’ouverture d’un rendez-vous existant, le retour au tableau de bord et l’ouverture/fermeture du formulaire natif `Nouveau rendez-vous`.
- GitHub Actions [`46250775394`](https://github.com/yarobkl/COVI/actions/runs/46250775394) entièrement vert : build-for-testing, 168 XCTest (0 échec), build Release simulateur, 11 XCUITest standard (0 échec), 2 XCUITest XXXL (0 échec), captures iPhone et captures Salon iPad.
- La capture `salon-today.png` a été contrôlée après le build : résumé `4 rendez-vous`, montant encaissé, sections `Passages spontanés`, `Prochains rendez-vous`, statuts colorés et barre native restent conformes à la structure de la référence `058F98E6`. Cette vérification ne couvre pas VoiceOver ni le toucher sur iPhone physique.
- Preuve visuelle : artefact [`15306876860`](https://github.com/yarobkl/COVI/actions/runs/46250775394/artifacts/15306876860), 41 351 604 octets, empreinte `sha256:6ae6f1a7d78024b1fccf653877fd3a0c52587a0355e283a029893695c7e1cb85`.
- Aucun TestFlight n’a été envoyé : les lots 2 à 9 et les validations physiques restent incomplets.

## Passage natif lot 3 — Salon Clients (29 novembre 2026)

- Reprise au dernier commit distant vert `fafe887`, sans modifier le backend, la signature, CloudKit Production ou TestFlight.
- Le premier contrôle au commit `1597d3f` a validé la création d’un client mais a révélé que l’ouverture d’un rendez-vous depuis la fiche ne transmettait pas la cliente sélectionnée. Le contrôle suivant au commit `6c77212` a confirmé qu’il s’agissait d’un défaut fonctionnel, pas seulement d’un libellé d’accessibilité.
- Correctif final `ea78b00` sur `feature/covi-2-native` : la demande de rendez-vous est désormais un état atomique associant la présentation de la feuille et l’identifiant client. Le tableau de bord et l’agenda conservent leur ouverture sans client, tandis que la fiche transmet la cliente choisie sans course d’état SwiftUI.
- `SalonClientsInteractionTests.swift` couvre deux parcours réels : filtre Absences → fiche Mireille → nouveau rendez-vous avec Mireille présélectionnée ; création d’Ariane M. → compteur du répertoire mis à jour → ouverture de sa fiche.
- GitHub Actions [`46259824741`](https://github.com/yarobkl/COVI/actions/runs/46259824741) entièrement vert : build-for-testing, 168 XCTest (0 échec), build Release simulateur, 13 XCUITest standard (0 échec), 2 XCUITest XXXL (0 échec), captures iPhone et captures Salon iPad.
- Les captures `salon-clients.png`, `salon-clients-absences.png` et `salon-profile.png` ont été contrôlées après le build. Elles conservent la structure de `C0053217` : recherche et filtres, cartes avec visites/absences, fiche avec statistiques, notes techniques, historique et action de rendez-vous. Cette vérification ne couvre pas VoiceOver ni le toucher sur iPhone physique.
- Preuve visuelle : artefact [`15310601847`](https://github.com/yarobkl/COVI/actions/runs/46259824741/artifacts/15310601847), 41 384 834 octets, empreinte `sha256:90eefa0529aed52d0c6f095ab43aac6cc9da0880a09562328b9715ee2d5964c5`.
- Aucun TestFlight n’a été envoyé : le lot 3 et l’ensemble des lots 2 à 9 restent incomplets tant que toutes leurs preuves et validations requises ne sont pas réunies.

## Passage natif lot 3 — Caisse et Catalogue Salon (29 novembre 2026)

- Reprise au dernier commit distant vert `ba37fac`, sans modifier le backend, la signature, CloudKit Production ou TestFlight.
- Commit `a9a768d` : ajout de contrats d’accessibilité stables et de `SalonCheckoutInteractionTests.swift`. Le premier run a confirmé que les parcours atteignaient les bons écrans mais a révélé que la monnaie et le stock physique étaient rendus comme valeurs SwiftUI combinées, impossibles à cibler séparément par XCUITest.
- Correctif final `dd878d6` : la monnaie à rendre et le stock physique disposent d’identifiants, libellés et valeurs accessibles. Le test n’a pas été affaibli ; ces informations sont désormais exposées proprement à VoiceOver et à l’automatisation.
- Deux parcours réels sont couverts : ticket Mireille avec prestation et produit → confirmation espèces → mutation SwiftData et reçu ; Catalogue → filtre Produits → recherche Karité → ouverture de la fiche Sérum avec stock physique.
- GitHub Actions [`46268344615`](https://github.com/yarobkl/COVI/actions/runs/46268344615) entièrement vert : build-for-testing, 168 XCTest (0 échec), build Release simulateur, 15 XCUITest standard (0 échec), 2 XCUITest XXXL (0 échec), captures iPhone et captures Salon iPad.
- Les captures `salon-checkout.png`, `salon-catalog.png` et leurs variantes XXXL ont été contrôlées après le build. Elles conservent la structure de `6155DBBE` : ticket avec durée, produit, paiement, total, monnaie et action fixe ; catalogue avec segments, recherche, durées, tarifs et navigation. En XXXL, le contenu nécessite un défilement et l’encaissement reste fixe. Cette vérification ne couvre pas VoiceOver ni le toucher sur iPhone physique.
- Preuve visuelle : artefact [`15313378141`](https://github.com/yarobkl/COVI/actions/runs/46268344615/artifacts/15313378141), 41 369 211 octets, empreinte `sha256:142a84b93138651eecdb8155961107a0b149c40318dc56d0a9231fa82ed6043d`.
- Aucun TestFlight n’a été envoyé : le lot 3 et l’ensemble des lots 2 à 9 restent incomplets tant que toutes leurs preuves et validations requises ne sont pas réunies.

## Passage natif lot 3 — Salon Plus et Paramètres (29 novembre 2026)

- Reprise au dernier commit distant vert `d00004e`, sans modifier le backend, la signature, CloudKit Production ou TestFlight.
- Le commit `33444c3` ajoute des contrats d’accessibilité stables et deux parcours dans `SalonMoreInteractionTests.swift` : Plus → Catalogue → Fiche établissement → Paramètres ; contrôle de l’état iCloud, de l’accès sécurisé et du profil dans Paramètres.
- Les premiers contrôles ont révélé deux limites réelles : l’appel CloudKit du diagnostic `salon-more` empêchait la route Paramètres de se stabiliser, puis l’ancien écran propriétaire `OwnerSettings`, rattaché à la référence Restaurant `A30B3A65`, ne répondait pas dans ce scénario Salon. Le correctif `8c215f9` isole uniquement les diagnostics DEBUG du simulateur et combine correctement l’état iCloud pour l’accessibilité. Le commit `ffba544` donne aussi un titre explicite « Équipe & Accès » à la destination propriétaire.
- Le parcours `D2C012FF` final reste centré sur la maquette Salon : routes Catalogue, fiche établissement et Paramètres, statut iCloud isolé, contrôle d’accès visible, modification puis sauvegarde réelle du nom de profil. Le commit `1f37f65` rend cette mutation déterministe sans affaiblir le test.
- Le run `46280278162` a exécuté 17/17 XCUITest standard et 2/2 XCUITest XXXL sans échec, mais GitHub a annulé le job après leur réussite car la matrice dépassait sa limite historique de 20 minutes. Le commit `af2839f` porte cette limite à 30 minutes, sans retirer aucun test.
- GitHub Actions [`46282375072`](https://github.com/yarobkl/COVI/actions/runs/46282375072) est entièrement vert : build-for-testing, 168 XCTest (0 échec), build Release simulateur, 17 XCUITest standard (0 échec), 2 XCUITest XXXL (0 échec), captures iPhone et captures Salon iPad.
- Preuve générée : artefact [`15319607728`](https://github.com/yarobkl/COVI/actions/runs/46282375072/artifacts/15319607728), 41 377 313 octets, empreinte `sha256:fb843290805468e06e4032df299b5f1ccee89f97835be227444e2675e725971b`. L’artefact contient les captures récentes `salon-more.png` et `salon-settings.png`.
- Les deux PNG récents ont été rouverts et comparés par leur contenu à `D2C012FF`. `salon-more.png` conserve la palette crème/bleu nuit, le profil propriétaire, les groupes Gestion du salon et Système & Multi-espaces, les pictogrammes et la barre basse avec Plus sélectionné. `salon-settings.png` conserve le retour depuis Plus, la sécurité PIN et la carte de l’établissement actif (ville, devise, règlements et état iCloud). Écarts visibles consignés : les moyens de règlement occupent plusieurs lignes et la section basse de Paramètres demande de défiler ; la densité fine, VoiceOver, le toucher et les flux de déconnexion/iCloud sur iPhone physique restent à vérifier. Cette comparaison ne vaut pas conformité à 100 %.
- Aucun TestFlight n’a été envoyé : le lot 3 et l’ensemble des lots 2 à 9 restent incomplets tant que toutes leurs preuves et validations requises ne sont pas réunies.

## Passage natif lot 3 — Rapport Salon et absences (29 novembre 2026)

- Reprise au dernier commit distant `4a680ff`, après réinspection des captures Salon Plus et Paramètres, sans mutation du backend, de CloudKit Production, de la signature ou de TestFlight.
- Le commit `159308f` ajoute deux parcours dans `SalonReportInteractionTests.swift` et des identifiants d’accessibilité stables : ouverture du rapport réel, passage de la période mensuelle au jour, ouverture de la carte d’absences puis vérification du détail réellement enregistré ; lancement direct du même détail par le diagnostic dédié.
- Le commit `b38b196` stabilise la preuve sans affaiblir les assertions : défilement jusqu’à la carte si nécessaire et contrôle de la ligne d’absence combinée, avec cliente, prestation et collaboratrice.
- GitHub Actions [`46290762855`](https://github.com/yarobkl/COVI/actions/runs/46290762855) est entièrement vert : compilation des tests, 168 XCTest (0 échec), compilation Release simulateur, 19 XCUITest standard (0 échec), 2 XCUITest XXXL (0 échec), captures iPhone et captures Salon iPad.
- Preuve générée : artefact [`15323382362`](https://github.com/yarobkl/COVI/actions/runs/46290762855/artifacts/15323382362), 41 386 719 octets, empreinte `sha256:4724c01246b2d198c13a730ef3a4935757224e93cf54c6c8e3834e9622631b4a`.
- La vue « Demandes en ligne » de `57D4B495` n’est pas présentée comme achevée : le contrat `COVI_2_PRODUCT_SPEC.md` réserve l’unique exception web immédiate au menu/commande Restaurant et reporte le web Salon. Aucun faux backend ni demande publique simulée n’a été ajouté ; une décision de périmètre explicite est nécessaire avant cette autorité Salon.
- Aucun TestFlight n’a été envoyé : le lot 3 et l’ensemble des lots 2 à 9 restent incomplets tant que toutes leurs preuves et validations requises ne sont pas réunies.


## Passage natif lot 3 — Accueil Boutique et parcours réels (2 décembre 2026)

- Reprise au dernier commit distant vert `42290e2`, sans modifier le backend, la signature, CloudKit Production ou TestFlight.
- Le commit `0940a19` ajoute des contrats d’accessibilité stables et deux parcours dans `BoutiqueHomeInteractionTests.swift` : raccourci panier vers le vrai espace Vendre ; contrôle du résumé issu des ventes enregistrées puis ouverture des routes État des stocks, Arrivages et Reçu.
- Le premier run `46303756465` a révélé une seule dépendance d’ordre dans la sélection du reçu : les montants étaient corrects mais la première ligne accessible n’était pas garantie. Le correctif final `d767bd6` exige exactement deux reçus et ouvre l’un d’eux, tandis que les assertions séparées conservent les valeurs métier 53 500 FCFA, 2 ventes, 35 000 FCFA en espèces et 18 500 FCFA en mobile. La preuve n’a pas été affaiblie.
- GitHub Actions [`46305143041`](https://github.com/yarobkl/COVI/actions/runs/46305143041) est entièrement vert : compilation des tests, 168 XCTest (0 échec), compilation Release simulateur, 21 XCUITest standard (0 échec), 2 XCUITest XXXL (0 échec) et captures iPhone.
- Preuve visuelle : artefact [`15327859766`](https://github.com/yarobkl/COVI/actions/runs/46305143041/artifacts/15327859766), 41 342 505 octets, empreinte `sha256:269d94e050fd026c28bdf6161f752f0d822d59b22d5dc90c24537961f5589950`.
- La capture standard `boutique-home.png` a été rouverte et comparée par son contenu à `9BF220F7` : palette crème/bleu nuit, titre Accueil, raccourci panier, synthèse des ventes, stock faible, arrivages, deux ventes récentes et barre native avec Accueil sélectionné. Les montants affichés correspondent aux données contrôlées par XCUITest.
- La capture `boutique-home-accessibility-xxxl.png` conserve le titre, le raccourci, la carte de synthèse et la barre native sans chevauchement. À cette taille, la suite du contenu demande un défilement. Évaluation provisoire : fidélité 3/4, cohérence visuelle 4/4, lisibilité 3/4, interactions 4/4 et accessibilité 3/4, soit 17/20. L’écran n’est pas déclaré conforme à 100 % ; VoiceOver, les photos du commerçant et le toucher sur iPhone physique restent non vérifiés.
- Aucun TestFlight n’a été envoyé : le lot 3 et l’ensemble des lots 2 à 9 restent incomplets tant que toutes leurs preuves et validations requises ne sont pas réunies.


## Passage natif lots 2–3 — Mes espaces et création d’établissement (2 décembre 2026)

- Reprise au dernier commit distant vert `f4e8edd`, sans modifier le backend, CloudKit Production, la signature ou TestFlight.
- Le commit `39d0cb9` ajoute un scénario DEBUG entièrement isolé, des contrats d’accessibilité et `SpacesInteractionTests.swift`. Le parcours utilise la vraie `RootView`, la vraie feuille `COVISpaces`, les vraies règles d’accès et la transaction SwiftData de création.
- Le premier contrôle a détecté un `switch` DEBUG non exhaustif après l’ajout du scénario ; `8f10dce` l’a corrigé sans modifier la Release. Le contrôle suivant a montré que SwiftUI publie les cartes comme libellés accessibles combinés (nom, activité, rôle, ville et devise), et non sous l’identifiant du conteneur. Le commit final `7672ca3` vérifie ce contrat réellement exposé sans affaiblir les assertions.
- Le test bascule de « Le Brazza Grill » vers « Maison Kongo Style », conserve séparément « Studio Élégance » comme accès collaborateur, vérifie que « Ancien espace » révoqué est absent, crée réellement « Studio Lumière » à Pointe-Noire comme troisième établissement détenu puis confirme que l’ajout d’un quatrième disparaît.
- GitHub Actions [`46826104068`](https://github.com/yarobkl/COVI/actions/runs/46826104068) est entièrement vert : compilation des tests, 168 XCTest (0 échec), compilation Release simulateur, 22 XCUITest standard (0 échec), 2 XCUITest XXXL (0 échec), captures iPhone et captures Salon iPad.
- Preuve générée : artefact [`15580180734`](https://github.com/yarobkl/COVI/actions/runs/46826104068/artifacts/15580180734), 41 333 306 octets, empreinte `sha256:53208bba4a7a75481ca9b68bb39a57a2883296a6a765943f0777858c964abfa4`.
- Les comparaisons visuelles antérieures de `17327825` restent applicables : le passage ne modifie ni disposition, ni couleur, ni contenu affiché hors données de test ; il ajoute le contrat d’accessibilité et la preuve de mutation réelle. Les champs adresse, pays, téléphone, GPS et photos de la référence, VoiceOver et le toucher sur appareil physique restent incomplets. L’écran n’est pas déclaré conforme à 100 %.
- Aucun TestFlight n’a été envoyé : les lots 2 à 9 restent incomplets et les contrôles de livraison demeurent actifs.

## Passage natif lots 2–3 — PIN caissier et journal de synchronisation (2 décembre 2026)

- Reprise au dernier commit distant vert `c7774b5`, sans modifier le backend, CloudKit Production, la signature ou TestFlight.
- Le commit `c64f3ab` ajoute des identifiants d’accessibilité ciblés et deux parcours XCUITest sur les vues natives réelles. Le premier run [`46835551112`](https://github.com/yarobkl/COVI/actions/runs/46835551112) a prouvé tout le flux PIN et a signalé une attente de test incorrecte : l’interface expose volontairement « À vérifier » pour un conflit, pas « Conflit ». Le commit final `1ec5aad` réaligne l’assertion sur le libellé produit sans modifier la fonctionnalité ni réduire les contrôles.
- Le parcours PIN démarre avec deux chiffres, saisit un mauvais code, vérifie « Code PIN incorrect. » et la remise à zéro, puis saisit `1234` et confirme l’ouverture réelle de Vendre et du Catalogue pour Marc.
- Le parcours Synchronisation confirme le mode hors ligne, un seul transfert iCloud en attente, l’impossibilité pour un compte local de lancer la synchronisation propriétaire, exactement cinq événements du commerce actif et les états En attente, En cours, À vérifier, Confirmée et Journal local. L’événement injecté pour un autre établissement est explicitement exclu.
- GitHub Actions [`46837431779`](https://github.com/yarobkl/COVI/actions/runs/46837431779) est entièrement vert : compilation des tests, **168 XCTest sans échec**, compilation Release simulateur, **24 XCUITest standard sans échec**, **2 XCUITest XXXL sans échec**, captures iPhone et captures Salon iPad.
- Preuve visuelle : artefact [`15584627467`](https://github.com/yarobkl/COVI/actions/runs/46837431779/artifacts/15584627467), 41 342 722 octets, empreinte `sha256:3fbe64a058b62e48f489f32eee1b7c34d12850b0dc20cf3e3e647daef3c3c447`.
- Les captures finales `cashier-pin.png`, `cashier-pin-accessibility-xxxl.png`, `sync-centre.png` et `sync-centre-accessibility-xxxl.png` ont été rouvertes et comparées par leur contenu à `13FF89C0`. La vue standard conserve l’identité COVI, le commerce, le collaborateur, le clavier natif et ses quatre indicateurs ; le centre conserve le titre, le résumé hors ligne, le compteur, l’action iCloud désactivée et les cinq lignes multistatut. En XXXL, les textes restent lisibles mais la totalité du clavier ou du journal requiert un défilement. Évaluation provisoire : fidélité 3/4, cohérence visuelle 4/4, lisibilité 3/4, interactions 4/4, accessibilité 3/4, soit **17/20**.
- L’écran n’est pas déclaré conforme à 100 % : le sélecteur de collaborateurs, VoiceOver, le toucher sur iPhone physique et la synchronisation CloudKit entre deux vrais appareils restent non vérifiés.
- Aucun TestFlight n’a été envoyé : les lots 2 à 9 restent incomplets et les contrôles de livraison demeurent actifs.

## Passage natif lots 2–3 — Équipe Restaurant et attribution du PIN (2 décembre 2026)

- Reprise au dernier commit distant vert `a6cf28e`, sans modifier Supabase hébergé, CloudKit Production, la signature ou TestFlight.
- Le commit `b8ea24a` ajoute les contrats d’accessibilité et un parcours réel depuis « Équipe & Accès » : quatre accès actifs attendus, exclusion du membre révoqué, fiches Caissier et Cuisine, puis attribution d’un PIN à Patrick. Le run [`46864318929`](https://github.com/yarobkl/COVI/actions/runs/46864318929) a validé Debug, les 168 XCTest, Release et les captures, mais a révélé que l’ancien écran propriétaire général bloquait la boucle UI lors de l’ouverture depuis l’équipe.
- Le changement de type de navigation seul (`ac0c426`) n’a pas corrigé le blocage. Le commit final `d39cf26` sépare un écran SwiftUI « Codes PIN et réglages » limité à l’équipe : membres actifs du commerce, sélection d’opérateur, PIN à quatre chiffres, confirmation propriétaire, vérification d’autorité et écriture dans le stockage sécurisé.
- Le parcours final [`RestaurantTeamInteractionTests` dans le run `46871116705`](https://github.com/yarobkl/COVI/actions/runs/46871116705) passe en 36,6 secondes. Il confirme le propriétaire et trois collaborateurs actifs, l’absence du membre révoqué, les rôles et écrans autorisés d’Aline et Patrick, l’état PIN avant attribution, la confirmation propriétaire, le message « Code attribué. » et l’état PIN configuré après retour dans la fiche.
- Le commit `83ddd7e` ajoute un scénario de capture isolé pour le nouvel écran PIN. Le premier diagnostic [`46881146457`](https://github.com/yarobkl/COVI/actions/runs/46881146457) a détecté un `switch` DEBUG non exhaustif ; le correctif `213404d` ajoute explicitement cette route sans modifier la Release métier ni réduire les contrôles.
- GitHub Actions [`46881699175`](https://github.com/yarobkl/COVI/actions/runs/46881699175) est entièrement vert sur `213404d` : **168 XCTest sans échec**, compilation Release simulateur, **25 XCUITest standard sans échec**, **2 XCUITest XXXL sans échec**, captures iPhone et captures Salon iPad.
- Preuve visuelle : artefact [`15606352953`](https://github.com/yarobkl/COVI/actions/runs/46881699175/artifacts/15606352953), 41 659 907 octets, empreinte `sha256:04be7f02f5009ede77590bc7d370cbf279369b836b2bbf8a408e3affc47ba64f`. Les captures `restaurant-team-pin.png` et `restaurant-team-pin-accessibility-xxxl.png` ont été rouvertes. Le rendu standard conserve la palette ivoire, une hiérarchie native claire, le sélecteur, le champ PIN et l’action désactivée avant saisie. En XXXL, le contenu reste défilable mais le titre de section et l’introduction occupent presque le premier écran ; le sélecteur se compacte fortement. Aucune planche ne montre directement ce sous-écran, donc aucune note de fidélité ni conformité à 100 % n’est attribuée.
- Le backend Supabase d’invitations demeure séparé et testé côté serveur. L’app native ne dispose pas encore d’une session Supabase exploitable pour appeler cette autorité : aucune invitation distante, révocation distante ou synchronisation multi-appareils n’est donc présentée comme livrée.
- Aucun TestFlight n’a été envoyé : les lots 2 à 9 restent incomplets et les contrôles de livraison demeurent actifs.


- Le commit `79fc6f5` adapte l’écran « Codes PIN » aux tailles d’accessibilité sans plafonner Dynamic Type et ajoute un parcours XXXL dédié. Sa tentative GitHub Actions [`46918994730`](https://github.com/yarobkl/COVI/actions/runs/46918994730) reste en file d’attente sans job alloué : le correctif n’est donc pas encore présenté comme vérifié.
- Le commit `d8984c6` poursuit le lot 3 sur Stock boissons : identifiants d’accessibilité stables, test standard de réassort réel (Eau Mayo 2 → 7 unités) et test XXXL couvrant défilement, casse/perte, sélection, quantité et activation de l’enregistrement. La matrice attend désormais 26 XCUITest standard et 4 XCUITest XXXL, mais GitHub Actions n’a pas encore créé de run pour cette tête au moment du contrôle ; ces nombres sont des attentes, pas des résultats.
- Aucun envoi TestFlight, aucune modification Supabase hébergée, CloudKit Production ou signature n’a été effectué pendant ce passage. Les lots 2 à 9 restent incomplets.


## Limites bloquantes

- Une connexion Apple et un compte iCloud ne prouvent **pas** à eux seuls la synchronisation complète :
  les nouveaux miroirs CloudKit exigent encore des essais réels sur deux appareils. Le stockage privé
  du propriétaire ne partage pas automatiquement les données avec le compte Apple d'un employé.
- Les anciens utilisateurs Supabase/Capacitor nécessitent un protocole de migration explicite.
- Les sources des 46 maquettes approuvées ne figurent pas dans ce checkout.
- Aucune archive iOS, aucun fichier de signature ni aucun profil de provisioning n'a été créé ou modifié.
- Aucun push n'a été effectué vers la branche reliée à Xcode Cloud.
