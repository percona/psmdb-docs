(function () {
    function createAIButton() {
        if (document.getElementById("ask-percona-ai")) {
            return;
        }

        const search = document.querySelector(".md-search");

        if (!search || !search.parentNode) {
            return;
        }

        const button = document.createElement("button");

        button.id = "ask-percona-ai";
        button.type = "button";

        button.innerHTML = `
            <span class="percona-star">✨</span>
            <span class="percona-text">Ask Percona AI</span>
        `;

        // Place button AFTER search component
        search.parentNode.insertBefore(button, search.nextSibling);
    }

    createAIButton();

    // Material for MkDocs emits on document$ after every page load
    // (including instant navigation, if it is ever re-enabled)
    if (typeof document$ !== "undefined") {
        document$.subscribe(() => {
            createAIButton();
        });
    }
})();
