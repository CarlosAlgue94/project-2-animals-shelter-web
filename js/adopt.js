document.addEventListener("DOMContentLoaded", async () => {
    const container = document.getElementById("adopt-animals-container");
    const filterSelect = document.getElementById("animal-filter");

    if (!container) return;

    const lang = document.documentElement.lang || "en";
    const isRoot = lang === "en";
    const xmlPath = isRoot ? "xml/mascotes.xml" : "../xml/mascotes.xml";
    const xslPath = isRoot ? "xml/mascotes.xsl" : "../xml/mascotes.xsl";
    const imgPrefix = isRoot ? "assets/img/" : "../assets/img/";
    const currentYear = 2026;

    // Etiquetas fijas de la tarjeta según el idioma
    const labels = {
        en: {
            species: "Species", cat: "Cat", dog: "Dog",
            sex: "Sex", male: "Male", female: "Female",
            age: "Age", under1: "Under 1 year", oneYear: "1 year", years: "years",
            weight: "Weight", color: "Color",
            vet: "Vet record & care",
            coat: "Coat type", short: "Short", long: "Long", curly: "Curly",
            pedigree: "Pedigree", yes: "Yes", no: "No",
            vaccines: "Vaccination record", noVaccines: "No vaccines recorded yet.",
            nextDose: "Next dose",
            visits: "Veterinary visits", discharged: "Discharged",
            ask: "Ask about"
        },
        ca: {
            species: "Espècie", cat: "Gat", dog: "Gos",
            sex: "Sexe", male: "Mascle", female: "Femella",
            age: "Edat", under1: "Menys d'1 any", oneYear: "1 any", years: "anys",
            weight: "Pes", color: "Color",
            vet: "Fitxa veterinària i cures",
            coat: "Tipus de cabell", short: "Curt", long: "Llarg", curly: "Arrissat",
            pedigree: "Pedigrí", yes: "Sí", no: "No",
            vaccines: "Cartilla de vacunes", noVaccines: "Sense vacunes registrades encara.",
            nextDose: "Pròxima dosi",
            visits: "Visites veterinàries", discharged: "Alta",
            ask: "Pregunta per"
        },
        es: {
            species: "Especie", cat: "Gato", dog: "Perro",
            sex: "Sexo", male: "Macho", female: "Hembra",
            age: "Edad", under1: "Menos de 1 año", oneYear: "1 año", years: "años",
            weight: "Peso", color: "Color",
            vet: "Ficha veterinaria y cuidados",
            coat: "Tipo de pelo", short: "Corto", long: "Largo", curly: "Rizado",
            pedigree: "Pedigrí", yes: "Sí", no: "No",
            vaccines: "Cartilla de vacunas", noVaccines: "Sin vacunas registradas todavía.",
            nextDose: "Próxima dosis",
            visits: "Visitas veterinarias", discharged: "Alta",
            ask: "Pregunta por"
        }
    }[lang];

    try {
        // Cargamos tanto el XML (datos) como el XSL (traducciones)
        const [xmlRes, xslRes] = await Promise.all([fetch(xmlPath), fetch(xslPath)]);
        const parser = new DOMParser();
        const xmlDoc = parser.parseFromString(await xmlRes.text(), "application/xml");
        const xslDoc = parser.parseFromString(await xslRes.text(), "application/xml");

        // Función sencilla que busca cada frase en mascotes.xsl y saca su traducción
        const translate = (text) => {
            const cleanText = text.trim();
            if (lang === "ca") return cleanText;

            const whenBlocks = xslDoc.getElementsByTagNameNS("*", "when");
            for (const block of whenBlocks) {
                const test = block.getAttribute("test") || "";
                if (test.includes(cleanText)) {
                    const innerWhens = block.getElementsByTagNameNS("*", "when");
                    for (const inner of innerWhens) {
                        if ((inner.getAttribute("test") || "").includes(`'${lang}'`)) {
                            return inner.textContent.trim();
                        }
                    }
                }
            }
            return cleanText;
        };

        const mascotes = xmlDoc.querySelectorAll("mascota");
        container.innerHTML = "";

        mascotes.forEach((m) => {
            const id = m.getAttribute("id-mascota");
            if (id.startsWith("adopted-")) return;

            const nom = m.querySelector("nom-mascota").textContent.trim();
            const foto = m.querySelector("foto-mascota").textContent.trim();
            const pes = m.querySelector("pes-mascota").textContent.trim();
            const color = translate(m.querySelector("color-mascota").textContent);
            const birthYear = Number(m.querySelector("data-naixement").textContent.trim().slice(0, 4));
            const pedigri = m.querySelector("te-pedigri").textContent.trim() === "true";

            const species = foto.includes("_cat") ? "cat" : "dog";
            const age = currentYear - birthYear;
            const ageGroup = age >= 7 ? "senior" : age === 0 ? "young" : "adult";
            const ageText = age === 0 ? labels.under1 : age === 1 ? labels.oneYear : `${age} ${labels.years}`;

            const cabell = m.getAttribute("tipus-de-cabell");
            const coatText = cabell === "curt" ? labels.short : cabell === "llarg" ? labels.long : labels.curly;
            const sexText = m.getAttribute("sexe") === "mascle" ? labels.male : labels.female;

            // 1. Vacunas
            const vacunes = Array.from(m.querySelectorAll("vacuna"));
            const vacunesHTML = vacunes.length > 0
                ? `<ul class="vet-entries-list">${vacunes.map((v) => {
                    const nomVac = translate(v.querySelector("nom-vacuna").textContent);
                    const lab = v.getAttribute("laboratori");
                    const dataAnt = v.querySelector("data-anterior-administracio").textContent.trim();
                    const dataProp = v.querySelector("data-propera-administracio")?.textContent.trim();
                    return `<li>
                        <strong>${nomVac}</strong>${lab ? ` (${lab})` : ""} — ${dataAnt}
                        ${dataProp ? `<br><em>${labels.nextDose}: ${dataProp}</em>` : ""}
                    </li>`;
                }).join("")}</ul>`
                : `<p class="vet-empty">${labels.noVaccines}</p>`;

            // 2. Visitas veterinarias
            const visites = Array.from(m.querySelectorAll("visita"));
            const visitesHTML = visites.map((vis) => {
                const dataVis = vis.querySelector("data-visita").textContent.trim();
                const motiu = translate(vis.querySelector("motiu-consulta").textContent);
                const diag = translate(vis.querySelector("diagnostic").textContent);
                const tract = translate(vis.querySelector("tractament").textContent);
                const alta = vis.querySelector("data-alta").textContent.trim();
                return `<li>
                    <strong>${dataVis}: </strong>${motiu}<br>
                    <span>${diag}</span> — <em>${tract}</em>
                    ${alta !== "-" ? `<br><small>${labels.discharged}: ${alta}</small>` : ""}
                </li>`;
            }).join("");

            container.innerHTML += `
                <article class="animal-card" id="${id}" data-species="${species}" data-age="${ageGroup}">
                    <img src="${imgPrefix}${foto}" alt="${nom}" class="animal-image">
                    <h3>${nom}</h3>
                    <ul>
                        <li><strong>${labels.species}:</strong> ${species === "cat" ? labels.cat : labels.dog}</li>
                        <li><strong>${labels.sex}:</strong> ${sexText}</li>
                        <li><strong>${labels.age}:</strong> ${ageText}</li>
                        <li><strong>${labels.weight}:</strong> ${pes} kg</li>
                        <li><strong>${labels.color}:</strong> ${color}</li>
                    </ul>
                    <details class="vet-record-details">
                        <summary><span>${labels.vet}</span></summary>
                        <div class="vet-record-content">
                            <ul class="vet-meta-list">
                                <li><strong>${labels.coat}:</strong> ${coatText}</li>
                                <li><strong>${labels.pedigree}:</strong> ${pedigri ? labels.yes : labels.no}</li>
                            </ul>
                            <h4>${labels.vaccines}</h4>
                            ${vacunesHTML}
                            <h4>${labels.visits}</h4>
                            <ul class="vet-entries-list">${visitesHTML}</ul>
                        </div>
                    </details>
                    <a href="adoption-questionnaire.html?animal=${nom}" class="cta-button">${labels.ask} ${nom}</a>
                </article>
            `;
        });
    } catch (error) {
        console.error("Error cargando mascotas:", error);
    }

    if (filterSelect) {
        filterSelect.addEventListener("change", (e) => {
            const filter = e.target.value;
            container.querySelectorAll(".animal-card").forEach((card) => {
                const match = filter === "all" || card.dataset.species === filter || card.dataset.age === filter;
                card.hidden = !match;
            });
        });
    }
});