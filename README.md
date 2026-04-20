# SnowCrash

## 📋 Description du projet

**SnowCrash** est un projet CTF (Capture The Flag) d'introduction à la cybersécurité de l'école 42. Il se présente sous la forme d'une machine virtuelle ISO contenant **15 niveaux** (level00 à level14) où chaque niveau expose une vulnérabilité de sécurité à exploiter pour progresser.

Le projet adopte une **approche orientée développeur** : comprendre comment de simples erreurs de programmation peuvent créer des failles de sécurité exploitables.

---

## 🎯 Objectifs pédagogiques

- Identifier et exploiter des vulnérabilités dans des programmes réels
- Développer une méthodologie d'analyse de binaires inconnus
- Se familiariser avec plusieurs langages (ASM x86, Perl, PHP, Lua)
- Comprendre les mécanismes de permissions UNIX (setuid, setgid)
- Maîtriser le reverse engineering avec GDB
- Prendre conscience des risques liés aux erreurs de programmation courantes

---

## 🏗️ Structure du projet

### Organisation des niveaux

- **level00 à level09** : partie obligatoire (10 niveaux)
- **level10 à level14** : partie bonus (5 niveaux)

### Utilisateurs système

- **levelXX** : compte utilisateur pour chaque niveau
- **flagXX** : compte cible contenant le flag

### Workflow

1. Se connecter en tant que `levelXX`
2. Trouver une vulnérabilité pour accéder au compte `flagXX`
3. Exécuter `getflag` depuis le compte `flagXX`
4. Utiliser le token obtenu comme mot de passe pour `levelXX+1`

---

## 📚 Notions abordées par niveau

### **Level00** — Reconnaissance système
- **Vulnérabilité** : Fichier caché avec chiffrement Caesar
- **Techniques** : `find`, permissions UNIX, cryptanalyse basique
- **Outils** : Caesar cipher decoder

### **Level01** — Cracking de hash
- **Vulnérabilité** : Hash de mot de passe dans `/etc/passwd`
- **Techniques** : John The Ripper, rainbow tables
- **Outils** : `john`

### **Level02** — Analyse réseau
- **Vulnérabilité** : Capture réseau pcap avec credentials en clair
- **Techniques** : Analyse de trames réseau, protocoles non chiffrés
- **Outils** : Wireshark

### **Level03** — PATH hijacking
- **Vulnérabilité** : Binaire setuid appelant une commande sans chemin absolu
- **Techniques** : Manipulation de la variable PATH, injection de commandes
- **Outils** : `export PATH`, scripts shell

### **Level04** — Injection de commandes web
- **Vulnérabilité** : Script CGI vulnérable à l'injection
- **Techniques** : Command injection via requêtes HTTP
- **Outils** : `curl`, `wget`

### **Level05** — Exploitation de cron job avec ACL
- **Vulnérabilité** : Tâche cron exécutant un script qui lance tous les fichiers d'un répertoire accessible en écriture
- **Techniques** : Analyse de `/var/mail`

### **Level06** — Exploitation de regex Perl/PHP
- **Vulnérabilité** : Validation par regex mal implémentée
- **Techniques** : Bypass de filtres, injection via regex
- **Outils** : regex testers, analyse de code

### **Level07** — Variables d'environnement
- **Vulnérabilité** : Programme utilisant `getenv()` sans validation
- **Techniques** : Manipulation d'environnement, injection via variables
- **Outils** : `export`, `env`

### **Level08** — Race conditions (TOCTOU)
- **Vulnérabilité** : Time-Of-Check-Time-Of-Use avec liens symboliques
- **Techniques** : Exploitation de fenêtres temporelles, symlinks
- **Outils** : `ln -s`, scripts de timing

### **Level09** — Reverse engineering d'algorithme
- **Vulnérabilité** : Algorithme de chiffrement custom
- **Techniques** : Analyse d'algorithme, cryptanalyse, déchiffrement
- **Outils** : GDB, Python pour reproduire l'algo

### **Level10** — Race conditions avancées
- **Vulnérabilité** : `access()` vs `open()` — TOCTOU critique
- **Techniques** : Exploitation de race conditions système
- **Outils** : Scripts shell pour races, timing attacks

### **Level11** — Services réseau vulnérables
- **Vulnérabilité** : Serveur Lua vulnérable à l'injection
- **Techniques** : Exploitation de services réseau, injection Lua
- **Outils** : `netcat`, `telnet`

### **Level12** — Injection Perl complexe
- **Vulnérabilité** : CGI Perl avec validation contournable
- **Techniques** : Bypass de filtres multiples, injection de commandes
- **Outils** : `curl`, manipulation de requêtes HTTP

### **Level13** — Reverse engineering et GDB avancé
- **Vulnérabilité** : Vérification d'UID dans un binaire
- **Techniques** : Manipulation de registres, modification de flow d'exécution
- **Outils** : GDB (breakpoints, `set $eax`)
- 
### **Level14** — Bypass ptrace et manipulation d'UID via GDB
- **Vulnérabilité** : Le binaire `/bin/getflag` utilise `ptrace()` pour détecter les debuggers et vérifie l'UID de l'utilisateur
- **Techniques** : Bypass de protection anti-debug, manipulation de registres CPU (`$eax`), reverse engineering assembleur x86
- **Outils** : GDB (catchpoint, breakpoints, `set $eax`)

---
