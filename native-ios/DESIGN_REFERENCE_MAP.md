# COVI iOS — références visuelles fournies par Rodrin

Source de vérité : **les nouvelles captures partagées dans la conversation du 19 novembre 2026**. Ne pas importer les anciennes planches COVI de Figma, les explorations précédentes ou les chiffres de démonstration dans les données métier.

## Références plus récentes retrouvées le 26 novembre
Deux concepts supplémentaires ont été inspectés dans la discussion : `covi_trois_écrans_une_expérience_fluide.png` (Boutique, Restaurant, Salon) et `application_covi_restaurant_plan_de_salle.png` (Salle). Ils complètent les planches du 19 novembre et priment sur celles-ci pour les éléments explicitement modifiés. Références : navigation basse arrondie et sélection champagne, recherche avec caméra en Boutique, photos réelles, panneau de reconnaissance, plan physique et panneau contextuel, agenda avec états visuels. La disposition exacte des chaises doit suivre la capacité réelle et non les incohérences éventuelles du dessin. Les concepts ne sont pas des captures d'une application compilée. Ne pas déclarer la conformité sans captures et essais. La reconnaissance Boutique est visuelle ; aucun QR article. QR uniquement pour les tables Restaurant.

Les fichiers exacts retrouvés sont « COVI — Trois écrans, une expérience fluide.png »
(SHA-256 commençant par `38512445`) et « Application COVI Restaurant — Plan de salle.png »
(SHA-256 commençant par `e5113fe8`). La [capture Salle sur iPhone simulé](https://github.com/yarobkl/COVI/actions/runs/45858244921/artifacts/15139365423)
a été comparée aux deux fichiers. `RestaurantFloorPlan.swift` reprend les
tables vues de dessus, les chaises par capacité, les états et le panneau
de sélection. Les positions réelles, les actions supplémentaires,
l’en-tête et la barre de navigation ont leurs propres contrôles ci-dessous.

L’[en-tête commun sur iPhone 16 Pro simulé](https://github.com/yarobkl/COVI/actions/runs/46038509254/artifacts/15219799965)
a été comparé aux trois volets du concept `38512445…`. Vendre, Salle
et Agenda montrent leur symbole métier, le nom de l’établissement
et un sélecteur relié à Mes espaces. Le concept ajoute une cloche.
Les [captures de la barre native](https://github.com/yarobkl/COVI/actions/runs/46048544151/artifacts/15224108014)
montrent la capsule champagne derrière Vendre, Tables et Agenda, et
derrière Vendre en XXXL. La barre reste pleine largeur sur iPhone.
Le concept présente un conteneur arrondi.
Les [captures du correctif](https://github.com/yarobkl/COVI/actions/runs/46044396272/artifacts/15222004025)
montrent l’en-tête compact en XXXL, avec le nom du commerce et le bouton
de statut propriétaire. Dans Vendre, le total de 35 000 FCFA et l’action
« Encaisser » s’affichent dans le panier défilant. La taille habituelle
conserve le bloc fixe bas de la planche `9BF220F7`. Dans Agenda, le
premier rendez-vous et son horaire apparaissent sous la semaine en XXXL.
Le sélecteur, le détail du statut et les parcours restent à essayer
sur iPhone physique.

Le [contrôle final de l'en-tête compact](https://github.com/yarobkl/COVI/actions/runs/46198087900/artifacts/15285535976)
montre Cuisine, Vendre, le catalogue Boutique et Agenda sur iPhone simulé.
À taille standard, le symbole métier, le nom du commerce et l'état réel
du compte propriétaire partagent une seule rangée. Le scénario local
affiche « Sur cet iPhone » ; le détail ouvrable conserve « Enregistré sur
cet iPhone · iCloud non activé ». En XXXL, le statut devient une icône
de 44 points et le nom peut s'étendre. Les cinq parcours XCUITest ont
validé la zone tactile, la valeur complète et la rangée commune. La cloche
du concept, VoiceOver et le toucher sur appareil physique restent à vérifier.

Le [contrôle de la cloche et des alertes réelles](https://github.com/yarobkl/COVI/actions/runs/46211387435/artifacts/15290207439)
sur `f90c4fd` complète cette rangée : la cloche ouvre une feuille SwiftUI
alimentée uniquement par l'établissement actif (stock faible ou invalide,
tickets Restaurant prêts ou en attente, visites Salon échues et conflits de
synchronisation). Le parcours Cuisine l'ouvre, vérifie ses deux alertes puis
reprend le flux métier. Les captures standard et XXXL montrent la feuille
lisible et la Cuisine sans régression. Sur l'iPhone standard, « Maison Kaboum »
est abrégé pour conserver ensemble la cloche et l'état « Sur cet iPhone » ; cet
écart de densité, VoiceOver et le toucher sur appareil physique restent à
vérifier. La cloche est locale à l'application et ne constitue pas une preuve
de notifications distantes.

Le volet Boutique du concept a été comparé à [Vendre et Recherche par photo sur iPhone simulé](https://github.com/yarobkl/COVI/actions/runs/45918257137/artifacts/15163907047).
Le bouton de reconnaissance jouxte la recherche. La feuille SwiftUI
affiche la photo source, la fiche avec prix et stock, et le bouton
de confirmation fixe. Le concept présente un panneau court avec le
catalogue en arrière-plan. Les photos et les interactions restent à
essayer sur appareil physique.

Les [filtres du catalogue sur iPhone simulé](https://github.com/yarobkl/COVI/actions/runs/46066156390/artifacts/15231244356)
reprennent « Tous », « Chemises », « Pantalons », « Vestes » et les
autres familles dans un défilement horizontal. Le filtre « Chemises »
affiche le seul article de cette famille dans le scénario. La
[capture XXXL](https://github.com/yarobkl/COVI/actions/runs/46068899593/artifacts/15233046929)
montre la sélection dans un menu, le titre entier, le prix et le stock
dans la fiche verticale. Le toucher pour ajouter un article et le
défilement des filtres restent à essayer sur iPhone physique.

Le panier de [Vendre sur iPhone simulé](https://github.com/yarobkl/COVI/actions/runs/46061919245/artifacts/15229877678)
a été comparé à `9BF220F7`. La miniature enregistrée s’affiche à
gauche de l’article à la taille habituelle. Le deuxième article du
scénario montre le pictogramme prévu sans photo. Les prix, les
quantités et le total fixe sont visibles. En XXXL, le prix total et
l’action restent dans le panier défilant. Restent les essais avec
les photos du commerçant sur iPhone physique.

Le volet Agenda du concept a été comparé à la [liste du jour et au rendu d’accessibilité sur iPhone simulé](https://github.com/yarobkl/COVI/actions/runs/45929125528/artifacts/15168637216).
La semaine, le jour sélectionné, les cartes colorées selon l’état
et l’action fixe sont visibles en taille habituelle. Au réglage XXXL,
l’action passe dans la barre de navigation et le premier rendez-vous
reste entièrement visible. Les portraits et la disponibilité des
créneaux requièrent les données et autorisations correspondantes.
La grille par collaborateur a été comparée à la référence `058F98E6`
et reste accessible depuis la barre de navigation.

Le commit `74f332e` ajoute deux parcours XCUITest ciblés sur cette
navigation : liste du jour vers planning des trois collaborateurs puis
retour, ouverture du calendrier natif et ouverture du vrai formulaire
de rendez-vous. Les contrôles ont des identifiants d’accessibilité stables.
Le [contrôle macOS du dernier commit](https://github.com/yarobkl/COVI/actions/runs/46232137512)
a compilé ces tests et validé les deux parcours sans échec, au sein de
9 tests d’interface standard et 2 tests d’interface XXXL tous verts.
Les 168 XCTest métier, les compilations Debug/Release et les captures
iPhone/iPad sont également vertes. L’artefact iPhone `15299375519`
(`sha256:eb9d29e10b0cc00456711b2508059ecf0c6179933ecb4ac7c0898adf6177362f`)
conserve la liste chronologique, les états colorés et la grille comparées
aux références. Cette preuve couvre le simulateur ; les gestes, VoiceOver
et la présentation sur iPhone physique restent à vérifier.

Les [captures de Salle et de son éditeur](https://github.com/yarobkl/COVI/actions/runs/45863543305/artifacts/15140357118)
montrent le déplacement de Table 10 dans la grille et l’orientation de
Table 6. La planche prévoit « Déplacer » dans le panneau contextuel.
L’écran SwiftUI ouvre depuis ce panneau un formulaire de forme, rotation
et position enregistré sur l’appareil. Le décor de la salle, le placement
libre et les commandes annexes de la maquette restent à intégrer.

Le sélecteur des salles et terrasses reprend le nom d’espace de la
planche. La [capture Terrasse](https://github.com/yarobkl/COVI/actions/runs/45871562740/artifacts/15144681293)
montre deux tables, leurs chaises et les compteurs de l’espace. Le
sélecteur et le taux de zoom restent visibles au-dessus du défilement
sur les [captures de contrôle](https://github.com/yarobkl/COVI/actions/runs/45883406937/artifacts/15149342069)
comparées à la planche. À 150 %, le cadre montre une portion du plan.
Les gestes et les interactions sur appareil restent à essayer.

Les [captures Salle et détail Table](https://github.com/yarobkl/COVI/actions/runs/45887113085/artifacts/15150439012)
reprennent deux informations distinctes de la planche. La capacité
vient de la configuration et le nombre de places occupées du décompte
confirmé. Le résumé Table 10 montre 0 sur 10. Table 3 illustre 2 sur 3.
La feuille de confirmation et la synchronisation sur appareil restent
à essayer.

Le [détail Table 01 après règlement](https://github.com/yarobkl/COVI/actions/runs/45893079833/artifacts/15152629880)
reprend la carte d’état de Salle et le montant de l’encaissement
`A2188A03`. L’état « Réglée · occupée » et l’action de départ suivent
le contrat produit. Les références n’incluent pas de planche dédiée à
cet état. La confirmation tactile reste à essayer sur appareil.

Le [raccourci Encaisser dans Salle](https://github.com/yarobkl/COVI/actions/runs/46073417621/artifacts/15234009981)
reprend l’action du volet Restaurant de `38512445…`. Le résumé du
scénario montre Table 6 à encaisser et sa feuille affiche le même reste
dû de 16 000 FCFA. En [XXXL](https://github.com/yarobkl/COVI/actions/runs/46076063399/artifacts/15235182759),
la salle et le début du résumé sont visibles. Le libellé des places
occupées se coupe et les actions demandent de défiler. Les appuis
sur appareil et les autres commandes du concept restent à traiter.

Les [captures « Prendre une commande »](https://github.com/yarobkl/COVI/actions/runs/46149542712/artifacts/15266032364)
ont été comparées à la planche Salle `e5113fe8…`. Le résumé sur
iPhone simulé affiche Table 10, sa capacité de 10 places, une
occupation à 0 sur 10 et l’action principale de la planche.
Le formulaire natif demande le nombre de convives avant l’ouverture
de la carte. Cette capture précède l’ajout du menu « Plus ».
Sur la capture XXXL de Table 6,
« Places occupées » tient sur deux lignes et « 3 sur 6 » est
entièrement visible. Le solde et les actions se trouvent plus bas.
Deux [tests d’interaction sur simulateur](https://github.com/yarobkl/COVI/actions/runs/46149682300/job/140993385571)
confirment les parcours de commande et d’encaissement. La comparaison
avec la planche et ces essais couvrent le simulateur iPhone.

Le [nouveau résumé de Table 10](https://github.com/yarobkl/COVI/actions/runs/46151887464/artifacts/15266802120)
reprend la vignette à dix chaises de la planche `e5113fe8…`.
« Déplacer » et « Plus » sont côte à côte sous « Prendre une commande ».
Le dessin du plan reprend la capacité et l’orientation, avec les
couleurs d’état de l’application. À XXXL, la capture de Table 6
conserve le nom, la capacité et les places occupées en pleine largeur.
Un [test d’interaction](https://github.com/yarobkl/COVI/actions/runs/46151887464/job/141000100101)
ouvre la bonne fiche depuis « Plus ». L’action « Réserver », la
vue simultanée de toutes les tables et l’essai sur iPhone physique
restent à traiter.

La [vue compacte de Salle](https://github.com/yarobkl/COVI/actions/runs/46159605617/artifacts/15269787299)
montre les huit tables sur trois rangées, avec le résumé et la prise
de commande visibles en même temps. Comme sur `e5113fe8…`, Table 10
garde sa capacité, ses chaises et sa position. Le sélecteur masque
encore le haut des compteurs et le texte de la Table 6 pivotée est
abrégé. En XXXL, l’occupation de Table 6 reste lisible dans le résumé.

La [capture de Salle avec les commandes regroupées](https://github.com/yarobkl/COVI/actions/runs/46161856996/artifacts/15270439743)
montre maintenant les quatre compteurs, les huit tables et le résumé
dans la même vue, comme la planche `e5113fe8…`. Le même cadrage
est visible avec Table 6 à encaisser. « Déplacer » et « Plus »
sont alignés avec l’action principale. La commande et deux compteurs
tiennent sur deux lignes. Le libellé de la Table 6 pivotée reste
abrégé. La réservation, les éléments de décor et l’essai sur
iPhone physique restent à traiter.

Dans les [captures de la Table 6 pivotée](https://github.com/yarobkl/COVI/actions/runs/46172214618/artifacts/15274557993),
le nom est lisible sous le dessin et le pictogramme de capacité reste
dans la table. La planche `e5113fe8…` montre ce nom à l’intérieur
d’une table horizontale. La variante pivotée conserve les six chaises,
la couleur d’état et le résumé sélectionné. La comparaison porte sur
l’iPhone simulé.

## Reprise du lot visuel COVI 2.0

- Le build TestFlight 1.0.13 (10051), issu du commit `6eb37ed`, valide la
  chaîne de livraison. Le lot de refonte visuelle reste en cours.
- La planche `5AD6CB67-3D94-4E19-90A7-FDF8F948CAC6.jpeg` contient le lancement
  et l’accueil. Le titre, le texte et les deux actions correspondent au
  texte SwiftUI actuel. La comparaison du rendu sur iPhone reste à faire.
- La planche `6906CB2C-1753-474A-A3CF-D5121DE79AE7.jpeg` et ses trois copies
  retrouvées affichent **Connexion et Inscription**. La correspondance
  Boutique de l’inventaire historique est erronée. La planche Boutique est
  `9BF220F7-9267-451E-9183-0A9276F2C201.jpeg`, vérifiée par son contenu.

## Inventaire vérifié

Les correspondances du tableau ont été recoupées avec les textes visibles des
planches retrouvées. La comparaison du rendu SwiftUI reste à faire écran par écran.

Les pièces jointes accessibles dans ce lot comprennent **16 fichiers JPEG composites, dont 15 différents**. Elles présentent **35 captures d'écran iPhone au total**, avec des variantes de trois vues Restaurant. Le projet mentionne historiquement « 20 lots / 46 écrans » : cette totalité n'est **pas attestée par les fichiers actuellement reçus**.

| Référence jointe (identifiant du fichier) | Vues représentées | SwiftUI de référence | État de reproduction |
| --- | --- | --- | --- |
| `9BF220F7` | Boutique : Accueil, Vendre, Encaissement | `BoutiqueSpace.swift` | Le commit `d767bd6` est couvert par [GitHub Actions 46305143041](https://github.com/yarobkl/COVI/actions/runs/46305143041) et son [artefact iPhone](https://github.com/yarobkl/COVI/actions/runs/46305143041/artifacts/15327859766). La capture standard montre le résumé réel de 53 500 FCFA et 2 ventes, la ventilation Espèces 35 000 FCFA / Mobile Money 18 500 FCFA, le stock faible, les arrivages et deux reçus. Deux XCUITest ouvrent les routes réelles État des stocks, Arrivages, Reçu et Vendre ; la matrice compte 21 tests standard et 2 XXXL, sans échec. En XXXL, le titre, la carte de synthèse et la barre native restent lisibles sans chevauchement, mais les éléments suivants demandent de défiler. Évaluation provisoire : fidélité 3/4, cohérence 4/4, lisibilité 3/4, interactions 4/4, accessibilité 3/4, soit 17/20. L’écran n’est donc pas déclaré conforme à 100 % ; VoiceOver, les photos du commerçant et le toucher sur iPhone physique restent à vérifier. Vendre et Encaissement conservent leurs preuves antérieures sur simulateur. |
| `17327825` | Votre établissement, Mes espaces | `RootView.swift` | [Mes espaces](https://github.com/yarobkl/COVI/actions/runs/45984917080/artifacts/15192541606) et [Votre établissement](https://github.com/yarobkl/COVI/actions/runs/45992972157/artifacts/15195946751) restent les comparaisons visuelles de référence sur iPhone simulé : choix d’activité, carte d’informations, bouton de création et adaptation XXXL. Le commit `7672ca3` ajoute une [preuve d’interaction réelle](https://github.com/yarobkl/COVI/actions/runs/46826104068) : bascule du Restaurant vers la Boutique, séparation d’un accès collaborateur actif, exclusion d’un accès révoqué, création SwiftData d’un troisième établissement Salon, activation immédiate de celui-ci et disparition de l’action d’ajout au plafond de trois. La matrice passe 22 XCUITest standard et 2 XXXL sans échec, ainsi que 168 XCTest et la compilation Release. Le changement ne modifie pas la géométrie des écrans ; l’artefact actuel `15580180734` régénère les captures. Adresse, pays, téléphone, GPS, photos, VoiceOver et interactions physiques restent à traiter ou vérifier ; aucune conformité à 100 % n’est déclarée. |
| `5AD6CB67` | Écran de lancement, Présentation COVI | `RootView.swift` | [Captures standard et XXXL sur iPhone simulé](https://github.com/yarobkl/COVI/actions/runs/46227821809/artifacts/15297520808) contrôlées sur `8ad2280`. Logo, titre, texte, trois métiers et deux actions sont présents. Les actions suivent désormais l’image sans grand vide et ouvrent les vraies routes. L’ouverture XXXL conserve la marque et le titre, puis les actions sont atteintes par défilement testé. Score simulateur 18/20 ; netteté des JPEG, VoiceOver et toucher sur appareil physique restent à vérifier. |
| `13FF89C0` | Code PIN collaborateur, Synchronisation | `PINEntryView.swift`, `MoreSpace.swift` | [Contrôle final PIN et Synchronisation](https://github.com/yarobkl/COVI/actions/runs/46837431779) au commit `1ec5aad` : le caissier saisit d’abord un code erroné, voit le refus et la remise à zéro, puis déverrouille réellement Vendre avec `1234`. Le Centre de synchronisation reste isolé à l’établissement actif : cinq lignes seulement, les états En attente, En cours, À vérifier, Confirmée et Journal local, tandis que l’événement injecté pour un autre commerce est absent. Le compte local ne peut pas déclencher la synchronisation iCloud propriétaire. Les captures finales `cashier-pin.png`, `cashier-pin-accessibility-xxxl.png`, `sync-centre.png` et `sync-centre-accessibility-xxxl.png` ont été rouvertes dans l’[artefact `15584627467`](https://github.com/yarobkl/COVI/actions/runs/46837431779/artifacts/15584627467), empreinte `sha256:3fbe64a058b62e48f489f32eee1b7c34d12850b0dc20cf3e3e647daef3c3c447`, et comparées par leur contenu à la planche : identité COVI, titre, clavier PIN, quatre indicateurs, mode hors ligne, compteur, action désactivée et journal multistatut sont présents. Le mode XXXL exige un défilement pour atteindre la totalité du clavier ou du journal. Sélecteur de collaborateurs, VoiceOver, interactions physiques et véritable synchronisation CloudKit sur deux iPhone restent à traiter ou vérifier ; aucune conformité à 100 % n’est déclarée. |
| `6906CB2C` | Connexion, Création de compte | `AppSession.swift`, `RootView.swift` | [Comparaison sur iPhone simulé](https://github.com/yarobkl/COVI/actions/runs/45997721716/artifacts/15197349314) en taille standard et XXXL. Logo, titres, retour et navigation vers la création. Apple et espace local disponibles. Connexion distante, Google, mot de passe, confirmation e-mail et interactions physiques restent à traiter ou vérifier. |
| `2A49F962` | Restaurant : Tables, Table 01, Commander | `RestaurantSpace.swift`, `RestaurantMenu.swift` | Tables, Table 01 et [Commander](https://github.com/yarobkl/COVI/actions/runs/46036404263/artifacts/15218612657) comparés sur iPhone simulé. Les catégories, quantités, prix et l’envoi fixe sont visibles en taille standard. Les stocks affichés sont calculés. En XXXL, les touches et la quantité de la première boisson sont distinctes et l’envoi demande de défiler. En-tête, photos, QR et navigation sur appareil à traiter ou vérifier. |
| `A30B3A65` | Restaurant : Équipe & Accès, Rapports service | `OwnerSettings.swift`, `MoreSpace.swift` | Rapports service et icônes restent comparés sur [simulateur iPhone](https://github.com/yarobkl/COVI/actions/runs/45799016253/artifacts/15108775726), avec le [compteur d’incidents du mois](https://github.com/yarobkl/COVI/actions/runs/45914872944/artifacts/15162655753). Le contrôle Équipe final du commit `d39cf26` est confirmé par [GitHub Actions `46881699175`](https://github.com/yarobkl/COVI/actions/runs/46881699175) au commit `213404d` : l’écran expose le propriétaire et trois membres actifs, exclut l’accès révoqué, ouvre les fiches Caissier et Cuisine avec leurs écrans autorisés et leur état PIN, puis attribue réellement un nouveau PIN à Patrick après confirmation propriétaire et relit son état depuis le stockage sécurisé. Un premier parcours avait détecté le blocage de l’ancien écran propriétaire général ; le flux a été séparé dans une destination SwiftUI ciblée « Codes PIN et réglages ». La matrice finale passe 168 XCTest, 25 XCUITest standard, 2 XCUITest XXXL et la compilation Release sans échec. Les captures `restaurant-team-pin.png` et `restaurant-team-pin-accessibility-xxxl.png` ont été rouvertes depuis l’[artefact `15606352953`](https://github.com/yarobkl/COVI/actions/runs/46881699175/artifacts/15606352953), empreinte `sha256:04be7f02f5009ede77590bc7d370cbf279369b836b2bbf8a408e3affc47ba64f`. Le rendu standard est lisible et conserve la palette ivoire, la hiérarchie native, le sélecteur d’opérateur, le champ PIN et l’action désactivée avant saisie. En XXXL, le contenu reste défilable mais le titre de section et le texte introductif occupent presque tout le premier écran, tandis que le sélecteur se compacte fortement. La planche ne fournit pas de sous-écran PIN directement comparable : aucune note de fidélité ni conformité à 100 % n’est attribuée. Invitations Supabase dans l’app, révocation distante, VoiceOver et appareil physique restent à traiter ou vérifier. |
| `058F98E6` | Salon : Aujourd’hui, Agenda, Nouveau rendez-vous | `SalonSpace.swift` | Aujourd’hui et Agenda ont été comparés sur [simulateur iPhone](https://github.com/yarobkl/COVI/actions/runs/45750702103/artifacts/15086390409). Le [contrôle Agenda](https://github.com/yarobkl/COVI/actions/runs/46232137512) valide liste, planning par collaborateur, calendrier et formulaire de rendez-vous. Le [contrôle Aujourd’hui](https://github.com/yarobkl/COVI/actions/runs/46250775394) au commit `9a35fa0` ouvre un rendez-vous réel, revient au tableau de bord et ouvre le formulaire natif depuis `RDV` : 11 tests d’interaction standard et 2 tests XXXL, 0 échec. Sa capture iPhone actuelle conserve la hiérarchie de la référence (résumé, passages spontanés, prochains rendez-vous, statuts et navigation) dans l’[artefact `15306876860`](https://github.com/yarobkl/COVI/actions/runs/46250775394/artifacts/15306876860), empreinte `sha256:6ae6f1a7d78024b1fccf653877fd3a0c52587a0355e283a029893695c7e1cb85`. Nouveau rendez-vous reste comparé avec ses créneaux libre et occupé sur [simulateur iPhone](https://github.com/yarobkl/COVI/actions/runs/45759787263/artifacts/15090135910). Densité fine, VoiceOver et affichage sur appareil physique restent à vérifier. |
| `C0053217` | Salon : Clients, Fiche client | `SalonSpace.swift` | Le [contrôle Clients](https://github.com/yarobkl/COVI/actions/runs/46259824741) au commit `ea78b00` filtre le répertoire, ouvre la fiche de Mireille, lance un rendez-vous avec cette cliente présélectionnée, crée Ariane puis ouvre sa fiche : 13 tests d’interaction standard et 2 tests XXXL, 0 échec. Les captures `salon-clients.png`, `salon-clients-absences.png` et `salon-profile.png` montrent recherche, filtres, pastilles, statistiques, notes, historique et action de rendez-vous conformément à la structure de la référence dans l’[artefact `15310601847`](https://github.com/yarobkl/COVI/actions/runs/46259824741/artifacts/15310601847), empreinte `sha256:90eefa0529aed52d0c6f095ab43aac6cc9da0880a09562328b9715ee2d5964c5`. Les absences enregistrées alimentent la pastille et le filtre ; la présentation XXXL reste couverte. VoiceOver et les interactions sur iPhone physique restent à vérifier. |
| `6155DBBE` | Salon : Caisse, Catalogue | `SalonCheckout.swift` | Le [contrôle Caisse/Catalogue](https://github.com/yarobkl/COVI/actions/runs/46268344615) au commit `dd878d6` encaisse le ticket importé de Mireille, confirme le paiement espèces, enregistre le reçu, filtre les produits, recherche le Sérum et ouvre sa vraie fiche catalogue : 15 tests d’interaction standard et 2 tests XXXL, 0 échec. Les captures `salon-checkout.png` et `salon-catalog.png` montrent ticket, durées, produit, paiement, total, monnaie, action fixe, segments, recherche et tarifs conformément à la structure de la référence dans l’[artefact `15313378141`](https://github.com/yarobkl/COVI/actions/runs/46268344615/artifacts/15313378141), empreinte `sha256:142a84b93138651eecdb8155961107a0b149c40318dc56d0a9231fa82ed6043d`. En XXXL, le ticket et le catalogue nécessitent un défilement ; l’action d’encaissement reste fixe. Photos, affectation par prestation, VoiceOver et interactions sur appareil physique restent à vérifier. |
| `A2188A03` | Restaurant : Cuisine, Encaissement partiel, Incident | `RestaurantSpace.swift`, `RestaurantKitchenBoard.swift`, `RestaurantCheckout.swift`, `RestaurantService.swift` | Les [captures finales Cuisine et Prêts](https://github.com/yarobkl/COVI/actions/runs/46201644363/artifacts/15286343855) montrent les trois cartes, leurs actions et les durées « Reçu · 12 min », « Pris en charge · 7 min » et « Prêt · 2 min » au-dessus de la barre basse, comme la structure de la planche. Le sélecteur et le statut réel « Sur cet iPhone » partagent la rangée supérieure ; le compteur reste lié aux données. Les parcours automatisés ouvrent le détail réel de synchronisation et, en XXXL, sélectionnent tactilement « Prêts (1) » puis atteignent « Marquer servi ». Le [contrôle `f90c4fd`](https://github.com/yarobkl/COVI/actions/runs/46211387435/artifacts/15290207439) ajoute la cloche fonctionnelle du concept, ouvre deux alertes Cuisine réelles et confirme que les trois cartes restent entièrement visibles. Score simulateur conservé à 18/20 : VoiceOver, l'appareil physique et la densité des noms longs restent à vérifier. [Encaissement partiel](https://github.com/yarobkl/COVI/actions/runs/45841893290/artifacts/15130376132) comparé sur iPhone simulé, avec reste dû, choix partiel/complet et bouton de confirmation visible dans la zone sûre. [Formulaire Incident](https://github.com/yarobkl/COVI/actions/runs/45914872944/artifacts/15162655753) comparé sur iPhone simulé, avec plat, montant, état servi, motif et bouton visible. Photo, position du badge, remboursement, plafond et interactions sur appareil restent à traiter ou vérifier. |
| `57D4B495` | Salon : Demandes en ligne, Rapports salon | `SalonCheckout.swift`, `SalonLedger.swift` | Le [contrôle `b38b196`](https://github.com/yarobkl/COVI/actions/runs/46290762855) ouvre le vrai rapport Salon, change la période, atteint la carte d’absences puis le détail d’une absence enregistrée ; le diagnostic direct ouvre le même détail. Les 19 XCUITest standard et 2 XXXL passent sans échec. L’[artefact `15323382362`](https://github.com/yarobkl/COVI/actions/runs/46290762855/artifacts/15323382362), empreinte `sha256:4724c01246b2d198c13a730ef3a4935757224e93cf54c6c8e3834e9622631b4a`, conserve les captures rapport/détail sur iPhone simulé. La vue « Demandes en ligne » n’est pas déclarée achevée : le contrat produit réserve l’unique exception web immédiate au menu/commande Restaurant et reporte le web Salon ; une décision de périmètre est requise avant toute autorité publique Salon. VoiceOver et les interactions sur iPhone physique restent à vérifier. |
| `683EE982` | Restaurant : Gestion de la carte, Stock boissons | `RestaurantMenu.swift`, `RestaurantDrinkStock.swift` | [Gestion de la carte](https://github.com/yarobkl/COVI/actions/runs/45821233757/artifacts/15120090159) et [Stock boissons](https://github.com/yarobkl/COVI/actions/runs/45831958162/artifacts/15124672832) comparés sur simulateur iPhone. [Réservation et déduction des boissons suivies](https://github.com/yarobkl/COVI/actions/runs/45965542345/artifacts/15183503965) comparées sur iPhone simulé. Les soldes proviennent de commandes et services enregistrés dans le scénario. Photos, sous-catégories, défilement XXXL et interactions physiques restent à traiter ou vérifier. Le commit `d8984c6` ajoute des identifiants d’accessibilité stables aux lignes, aux actions et au formulaire, un parcours standard qui doit réassortir réellement l’eau Mayo de 2 à 7 unités, et un parcours XXXL dédié à la liste, à la casse/perte et au réassort. Ces nouveaux contrôles restent **à vérifier en CI** : aucun résultat ni conformité supplémentaire n’est déclaré tant qu’un runner macOS n’a pas exécuté cette tête. |
| `657B79B7` | Variante Restaurant : Tables, Table 01, Commander | `RestaurantSpace.swift`, `RestaurantMenu.swift` | Variante à conserver comme référence distincte de `2A49F962` |
| `D2C012FF` | Salon : Plus, Paramètres | `MoreSpace.swift`, `SystemSettings.swift` | Les captures récentes `salon-more.png` et `salon-settings.png` de l’[artefact `15319607728`](https://github.com/yarobkl/COVI/actions/runs/46282375072/artifacts/15319607728) ont été rouvertes et comparées par leur contenu à `D2C012FF`. Plus conserve la hiérarchie crème/bleu nuit, le profil propriétaire, les groupes Gestion du salon et Système & Multi-espaces, les pictogrammes et la navigation basse avec Plus sélectionné. Paramètres conserve le retour depuis Plus, la sécurité PIN et la carte de l’établissement actif avec ville, devise, moyens de règlement et état iCloud. Le [contrôle d’interaction `af2839f`](https://github.com/yarobkl/COVI/actions/runs/46282375072) ouvre le Catalogue, la fiche établissement et Paramètres, expose l’état iCloud comme un seul élément accessible et enregistre réellement un nouveau nom de profil : 17 XCUITest standard et 2 XXXL, 0 échec. Écarts observés : la liste des moyens de règlement s’étend sur plusieurs lignes et la section basse de Paramètres sort du cadre initial ; la densité fine, la déconnexion, VoiceOver et les interactions sur iPhone physique restent à vérifier. Aucune conformité à 100 % n’est déclarée. |

Le fichier `D2C012FF…(20261119-142926).jpeg` est identique au précédent et n’est **pas un seizième lot distinct**.

## Critères de validation encore obligatoires

1. Capturer chaque vue sur iPhone de même taille et comparer **typographie, textes, couleurs, espacement, images, états, boutons et flux** à la maquette retenue.
2. Vérifier que chaque contrôle visible déclenche une vraie route, lecture, sauvegarde ou mutation autorisée ; ne pas simuler les paiements ni les connexions externes.
3. Tester les rôles, le PIN, les refus, les stocks, les remboursements, la prise de rendez-vous et la synchronisation entre deux vrais iPhone.
4. Ne déclarer aucun des 46 écrans « conforme à 100 % » avant ces contrôles.
5. Ne pas envoyer de version en distribution publique pour valider seulement l'apparence.
