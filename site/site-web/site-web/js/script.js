// Sélection de  tous les éléments HTML nécessaires
const module1Button = document.querySelector(".module1");
const description = document.querySelector(".description");
const image = document.querySelector(".images");
const module2Button = document.querySelector(".module2");
const module1Description = document.querySelector("#submenu-item-m1");
const module2Description = document.querySelector("#submenu-item-m2");




// Sélection de tous les éléments .submenu-item
const submenuItems = document.querySelectorAll(".submenu-item");

// Ajoute un gestionnaire d'événement pour le clic sur chaque élément d'identifiant submenu-item-m1
    module1Description.addEventListener("click", () => {
        // Change le contenu de la description lorsque l'élément est cliqué
        description.innerHTML = `
            <div class="description-m1">
                <h1>Description du Module 1</h1><br>
                <p>Lorem ipsum dolor sit amet, <br>
                    consectetur adipiscing elit, <br>
                    sed do eiusmod tempor incididunt <br>
                    Ut enim ad minim veniam, quis nostrud 
                </p>
                <div class="button-link">
                    <a href="../html/module1.html">
                        <button id="module-button">Essayer le maintenant ! <i class="fa-solid fa-arrow-right-long"></i></button>
                    </a>
                    <a href="../html/accueil.html">
                        <button id="home-button"> <i class="fa-solid fa-house"></i>  Retour</button>
                    </a>
                </div>
            </div>
        `;
        image.innerHTML = `
            <div class="image-m1">
                <img src="../images/ML.jpg" alt="module 1 image">
            </div>
        `;

        const moduleButtonElement = document.querySelector("#module-button");
        moduleButtonElement.classList.add("button-ml");

        const backButtonElement = document.querySelector("#home-button");
        backButtonElement.classList.add("button-home");
});

// Ajoute un gestionnaire d'événement pour le clic sur chaque élément d'identifiant submenu-item-m2
module2Description.addEventListener("click", () => {
    // Change le contenu de la description lorsque l'élément est cliqué
    description.innerHTML = `
            <div class="description-m1">
                <h1>Description du Module 2</h1><br>
                <p>Lorem ipsum dolor sit amet, <br>
                    consectetur adipiscing elit, <br>
                    sed do eiusmod tempor incididunt <br>
                    Ut enim ad minim veniam, quis nostrud 
                </p>
                <div class="button-link">
                    <a href="../html/module2.html">
                        <button id="module-button">Essayer le maintenant ! <i class="fa-solid fa-arrow-right-long"></i></button>
                    </a>
                    <a href="../html/accueil.html">
                        <button id="home-button"> <i class="fa-solid fa-house"></i>  Retour</button>
                    </a>
                </div>
            </div>
        `;
    image.innerHTML = `
            <div class="image-m1">
                <img src="../images/ia.jpg" alt="module 1 image">
            </div>
        `;
    const moduleButtonElement = document.querySelector("#module-button");
    moduleButtonElement.classList.add("button-ml");

    const backButtonElement = document.querySelector("#home-button");
    backButtonElement.classList.add("button-home");
});


// Fonction pour ouvrir le menu
function openMenu() {
    document.querySelector(".nav-links").classList.add("open");
    document.querySelector(".overlay-menu").classList.add("open");
    document.querySelectorAll(".submenu").forEach(submenu => {
        submenu.classList.add("submenu-open");
    });
}

// Fonction pour fermer le menu
function closeMenu() {
    document.querySelector(".nav-links").classList.remove("open");
    document.querySelector(".overlay-menu").classList.remove("open");
    document.querySelectorAll(".submenu").forEach(submenu => {
        submenu.classList.remove("submenu-open");
    });
}





