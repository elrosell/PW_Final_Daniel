
document.addEventListener("DOMContentLoaded", function () {
    // Hace que el body aparezca con fade-in
    document.body.classList.add("loaded");

    // Si quieres, puedes poner la clase "fade-in-up" a cards, formularios, etc.
    const items = document.querySelectorAll(".fade-in-up");
    items.forEach(function (el, index) {
        el.style.animationDelay = (index * 0.06) + "s";
    });
});

