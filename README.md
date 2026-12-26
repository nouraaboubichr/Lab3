# Lab Git Avancé

Branches, merge, résolution de conflits, tests Bash et Pull Requests.

## Prérequis

Git (2.30+), Bash (Git Bash sous Windows) et un compte GitHub pour la partie distante.

## Structure

- `greetA.sh` : version finale, contenant les deux fonctionnalités.
- `test_greet.sh` : test automatisé de la fonction greet.
- `exercice-final/hello.sh` : solution de l'exercice final.
- `README.md` : procédure du TP.

## Exécution et résultats attendus

```bash
bash greetA.sh
bash test_greet.sh
bash exercice-final/hello.sh hello
bash exercice-final/hello.sh goodbye
```

```text
Bonjour depuis feature A et B!
Bonjour depuis feature A et B!
TEST OK
Bonjour du Lab – version Hello
Au revoir du Lab – version Goodbye
```

Le ZIP contient le code final, sans répertoire .git. Pour reproduire l'historique, suivre les étapes ci-dessous dans un nouveau dossier.

## 1. Initialisation

```bash
mkdir git-advanced-demo
cd git-advanced-demo
git init -b main
git config user.name "VotreNom"
git config user.email "votre.email@example.com"
echo "# Lab Git Avancé" > README.md
git add README.md
git commit -m "docs: initialisation du projet"
git status
git checkout -b develop
git branch -vv
```

La branche main est stable, develop reçoit les fonctionnalités. Aucun push n'est effectué avant la création d'un remote.

## 2. Création de feature-A

```bash
git checkout -b feature-A
cat > greetA.sh <<'SCRIPT'
function greet() { echo "Bonjour depuis feature A!"; }
SCRIPT
chmod +x greetA.sh
git add greetA.sh
git commit -m "feat: ajout de greetA.sh dans feature-A"
git log --oneline -1
```

## 3. Création parallèle de feature-B

```bash
git checkout develop
git checkout -b feature-B
cat > greetA.sh <<'SCRIPT'
function greet() { echo "Bonjour depuis feature B!"; }
SCRIPT
chmod +x greetA.sh
git add greetA.sh
git commit -m "feat: ajout de greetA.sh dans feature-B"
git branch -vv
git log --oneline --graph --all
```

Chaque branche crée indépendamment le même fichier : le conflit sera de type add/add.

## 4. Merge non-fast-forward

```bash
git checkout develop
git merge --no-ff feature-A -m "merge: intégration de feature-A"
git log --oneline --graph --decorate --all
git diff develop..feature-B
```

`--no-ff` impose un commit de fusion. À l'inverse, une fusion fast-forward (par exemple `git merge --ff-only BRANCHE` si HEAD est un ancêtre) avance le pointeur sans créer de commit de fusion.

## 5. Conflit volontaire et résolution

```bash
git merge feature-B
git status
cat greetA.sh
```

Git signale un conflit add/add. Remplacer le contenu de greetA.sh par la version finale fournie dans le ZIP :

```bash
#!/usr/bin/env bash

function greet() {
  echo "Bonjour depuis feature A et B!"
}

if [[ "${BASH_SOURCE[0]}" == "$0" ]]; then
  greet
fi
```

La condition permet de lancer le script directement sans appeler la fonction automatiquement quand un test le source.

```bash
git add greetA.sh
git commit -m "fix: résolution du conflit sur greetA.sh"
git log --oneline --graph --decorate --all
```

Autres commandes utiles : `git mergetool` pendant un conflit pour utiliser un outil configuré ; `git merge --abort` pour annuler une fusion en cours.

## 6. Tests

Copier test_greet.sh depuis le ZIP vers le dépôt de démonstration.

```bash
chmod +x greetA.sh test_greet.sh
./greetA.sh
./test_greet.sh
git add test_greet.sh
git commit -m "test: validation de la fonction greet"
```

Résultat : Bonjour depuis feature A et B! puis TEST OK pour le test.

## 7. Dépôt GitHub

Créer un dépôt vide nommé git-advanced-lab, sans README automatique, puis remplacer VOTRE-USERNAME dans l'URL.

```bash
git remote add origin https://github.com/VOTRE-USERNAME/git-advanced-lab.git
git push -u origin main
git push -u origin develop
git push -u origin feature-A
git push -u origin feature-B
git branch -vv
```

## 8. Pull Request et revue

Sur GitHub, ouvrir une PR : base main, compare develop.

Titre : Merge develop avec features A et B

Description : intégration des deux fonctionnalités, résolution du conflit greetA.sh et validation avec test_greet.sh.

Un collaborateur vérifie Files changed et le résultat du test, puis approuve via Approve. Si vous êtes seul, réalisez une auto-revue ; une approbation indépendante nécessite un autre compte autorisé. Choisir Create a merge commit, puis Merge pull request et Confirm merge.

```bash
git checkout main
git pull --ff-only origin main
git log --oneline --graph --all
./test_greet.sh
```

Après confirmation de la fusion, les branches de fonctionnalité peuvent être supprimées.

## 9. Exercice final : hello et goodbye

Dans un nouveau dossier, créer un dépôt séparé :

```bash
mkdir my-git-lab
cd my-git-lab
git init -b main
git config user.name "VotreNom"
git config user.email "votre.email@example.com"
printf 'function hello() { echo "Bonjour du Lab!"; }\n' > hello.sh
git add hello.sh
git commit -m "feat: ajout de hello"
git checkout -b develop
git checkout -b feat-hello
printf 'function hello() { echo "Bonjour du Lab – version Hello"; }\n' > hello.sh
git add hello.sh
git commit -m "feat: message hello"
git checkout develop
git checkout -b feat-goodbye
printf 'function hello() { echo "Au revoir du Lab – version Goodbye"; }\n' > hello.sh
git add hello.sh
git commit -m "feat: message goodbye"
git checkout develop
git merge --no-ff feat-hello -m "merge: integration hello"
git merge feat-goodbye
```

Résoudre le conflit en remplaçant hello.sh par le fichier exercice-final/hello.sh du ZIP, qui accepte hello ou goodbye en argument.

```bash
chmod +x hello.sh
git add hello.sh
git commit -m "fix: combiner hello et goodbye"
./hello.sh hello
./hello.sh goodbye
git log --graph --oneline --all
```

Créer un second dépôt GitHub vide nommé my-git-lab, configurer origin, pousser les quatre branches et ouvrir une PR develop vers main comme précédemment.

```bash
git remote add origin https://github.com/VOTRE-USERNAME/my-git-lab.git
git push -u origin main
git push -u origin develop
git push -u origin feat-hello
git push -u origin feat-goodbye
```

## Conclusion

Ce TP illustre la séparation des branches stables et de développement, la fusion non-fast-forward, la résolution manuelle des conflits, les tests et le workflow de revue GitHub.
