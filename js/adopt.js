document.addEventListener("DOMContentLoaded", async () => {
    const container = document.getElementById("adopt-animals-container");
    const filterSelect = document.getElementById("animal-filter");

    if (!container) return;

    const lang = document.documentElement.lang || "en";
    const isRoot = lang === "en";
    const xmlPath = isRoot ? "xml/mascotes.xml" : "../xml/mascotes.xml";
    const xslPath = isRoot ? "xml/mascotes.xsl" : "../xml/mascotes.xsl";
    const imgPrefix = isRoot ? "assets/img/" : "../assets/img/";

    try {
        const [xmlRes, xslRes] = await Promise.all([
            fetch(xmlPath),
            fetch(xslPath)
        ]);

        if (!xmlRes.ok || !xslRes.ok) {
            throw new Error(`HTTP Error -> XML: ${xmlRes.status}, XSL: ${xslRes.status}`);
        }

        const [xmlText, xslText] = await Promise.all([
            xmlRes.text(),
            xslRes.text()
        ]);

        const parser = new DOMParser();
        const xmlDoc = parser.parseFromString(xmlText, "application/xml");
        const xslDoc = parser.parseFromString(xslText, "application/xml");

        // Comprobar errores de parseo XML/XSL
        const xmlErr = xmlDoc.querySelector("parsererror");
        const xslErr = xslDoc.querySelector("parsererror");
        if (xmlErr) throw new Error("Error en mascotes.xml: " + xmlErr.textContent);
        if (xslErr) throw new Error("Error en mascotes.xsl: " + xslErr.textContent);

        const xsltProcessor = new XSLTProcessor();
        xsltProcessor.importStylesheet(xslDoc);
        xsltProcessor.setParameter(null, "lang", lang);
        xsltProcessor.setParameter(null, "imgPrefix", imgPrefix);
        xsltProcessor.setParameter(null, "currentYear", "2026");
        xsltProcessor.setParameter(null, "mode", "adopt");

        const resultFragment = xsltProcessor.transformToFragment(xmlDoc, document);

        if (!resultFragment) {
            throw new Error("transformToFragment devolvió null. Revisa la sintaxis de mascotes.xsl.");
        }

        container.innerHTML = "";
        container.appendChild(resultFragment);
    } catch (error) {
        console.error("Error aplicando transformación XSLT:", error);
        container.innerHTML = `<p style="color: #b00020; padding: 1rem;">Error cargando mascotas: ${error.message}</p>`;
    }

    if (filterSelect) {
        filterSelect.addEventListener("change", (event) => {
            const filter = event.target.value;
            const cards = container.querySelectorAll(".animal-card");

            cards.forEach((card) => {
                const show =
                    filter === "all" ||
                    card.dataset.species === filter ||
                    card.dataset.age === filter;
                card.hidden = !show;
            });
        });
    }
});