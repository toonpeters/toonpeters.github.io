/* Click a figure image in a post to open it full size. */
(function () {
  "use strict";

  var selector = ".post-body figure img";
  var overlay, overlayImg, overlayCaption, closeButton, lastFocused;

  function build() {
    overlay = document.createElement("div");
    overlay.className = "lightbox";
    overlay.hidden = true;
    overlay.setAttribute("role", "dialog");
    overlay.setAttribute("aria-modal", "true");
    overlay.setAttribute("aria-label", "Enlarged image");
    overlay.tabIndex = -1;

    closeButton = document.createElement("button");
    closeButton.type = "button";
    closeButton.className = "lightbox-close";
    closeButton.setAttribute("aria-label", "Close");
    closeButton.innerHTML = "&times;";

    var figure = document.createElement("figure");
    overlayImg = document.createElement("img");
    overlayImg.className = "lightbox-image";
    overlayImg.alt = "";
    overlayCaption = document.createElement("figcaption");
    overlayCaption.className = "lightbox-caption";

    figure.appendChild(overlayImg);
    figure.appendChild(overlayCaption);
    overlay.appendChild(closeButton);
    overlay.appendChild(figure);
    document.body.appendChild(overlay);

    closeButton.addEventListener("click", close);
    overlay.addEventListener("click", function (event) {
      // Clicking the picture itself should not close it.
      if (event.target !== overlayImg) close();
    });
  }

  function open(img) {
    if (!overlay) build();
    lastFocused = img;

    var figure = img.closest("figure");
    var caption = figure ? figure.querySelector("figcaption") : null;

    overlayImg.src = img.currentSrc || img.src;
    overlayImg.alt = img.alt || "";
    overlayCaption.textContent = caption ? caption.textContent.trim() : "";
    overlayCaption.hidden = !overlayCaption.textContent;

    overlay.hidden = false;
    document.body.classList.add("lightbox-open");
    overlay.focus();
  }

  function close() {
    if (!overlay || overlay.hidden) return;
    overlay.hidden = true;
    document.body.classList.remove("lightbox-open");
    overlayImg.removeAttribute("src");
    if (lastFocused) {
      lastFocused.focus();
      lastFocused = null;
    }
  }

  function activate(img) {
    img.tabIndex = 0;
    img.setAttribute("role", "button");
    img.setAttribute("aria-label", "Enlarge image");
  }

  document.addEventListener("DOMContentLoaded", function () {
    var images = document.querySelectorAll(selector);
    if (!images.length) return;
    Array.prototype.forEach.call(images, activate);

    document.addEventListener("click", function (event) {
      var img = event.target.closest(selector);
      if (img) open(img);
    });

    document.addEventListener("keydown", function (event) {
      if (event.key === "Escape") {
        close();
        return;
      }
      if (event.key !== "Enter" && event.key !== " ") return;
      var img = event.target.closest(selector);
      if (img) {
        event.preventDefault();
        open(img);
      }
    });
  });
})();
