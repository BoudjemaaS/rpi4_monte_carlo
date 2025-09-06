# Dossier de conception
## Conception Architecturale :

 ![image_conception](/sae-s5/doc/Conception/conception_archi.PNG)

Dans notre maquette, nous pouvons retrouver trois composants principaux. Le premier étant la page d’accueil que l’on retrouve dans ***“Accueil.html”***, le deuxième la page ***“Module1.html”*** qui sera a venir le module de machine learning et le troisième ***“Module2.html”***.
Les pages ***“Module.html”*** seront utilisées comme redirection lorsqu’un utilisateur cliquera sur le bouton pour accéder aux modules.
Il est possible d’accéder à la page ***“Accueil.html”*** depuis la page ***“Module1.html”*** ou ***“Module2.html”*** et inversement, de ce fait nous pouvons retrouver cette double accession dans le schéma avec un lien sans flèche.




## Contenu de la page Accueil.html : 

- Un logo
- Un titre prinicpal au centre de la page
- Une barre de navigation contenant les modules
- Images et description des modules

## Contenu des pages Module.html : 

- Un logo
- Un titre prinicpal au centre de la page
- La même barre de navigation que la page Accueil.html contenant les modules
- Images qui indique que le module est en cours de développement

## Conception détaillée : 
***page d’accueil :*** 
La page d’accueil est constituée d’un <header> qui contient : 
- Le logo qui est une image <***img***> ,et le titre de la page (balise <***h1***>) 
- Une barre de navigation (balise <***nav***>) qui contient une liste <***ul***> avec les modules. Chaque module de la liste contient un <***div***> “submenu” et des liens <***href***> pour aller sur les pages de module.
- La page a aussi une balise <***div***> qui contient la description général du site ainsi qu’un titre <***h1***> et une description <***p***>
Lorsque l’on clique sur un module la description <***p***> change en fonction du module choisi, celle-ci est accompagnée d’un bouton <***button***> pour aller à la page du module et d’un bouton <***button***> “Retour” pour retourner à la page d’accueil. 


***page module 1 :***
La page module 1 contient le même header avec le logo, le titre correspondant au nom du module 1 et la barre de navigation.
Elle contient également une image <***img***> qui explique que le module est en cours de développement.

***page module 2 :***
Cette page est la même que la page module1, elle contient donc : 
Le même header avec le logo, le titre correspondant au nom du module 1 et la barre de navigation.
Elle contient également une image <***img***> qui explique que le module est en cours de développement.
