/**
 * Charles Taragin Portfolio JavaScript - Premium Site Enhancements
 * ------------------------------------------------------------------
 * Post-processes R Markdown HTML to inject dark mode, search filters,
 * dynamic publication card styling, and interactive abstract toggles.
 */

document.addEventListener("DOMContentLoaded", function () {
    // 1. Decorate Publications & Bibliography (if present)
    decorateBibliography();

});

/**
 * Bibliography dictionary mapping Pandoc Citation Keys to details and abstracts.
 */
const papersDB = {
    "ref-TaraginTaylhardat2025": {
        title: "A distance-based algorithm for defining antitrust markets",
        authors: "Charles Taragin and Marco Taylhardat",
        journal: "Finance Research Letters",
        year: "2025",
        volume: "86",
        pages: "108972",
        doi: "10.1016/j.frl.2025.108972",
        url: "https://doi.org/10.1016/j.frl.2025.108972",
        abstract: "We use the distance between the merging firms’ locations to define a geographic market for each merger. Across more than 1,000 hypothetical bank mergers, the resulting concentration measures generally agree with those based on Federal Reserve market boundaries.",
        tags: ["Market Definition", "Banking", "Spatial Competition"]
    },
    "ref-BensonBordGarnerTaragin2023": {
        title: "Size and Survival of Entrants to Retail Banking",
        authors: "David Benson, Vitaly Bord, Aaron Garner, and Charles Taragin",
        journal: "FEDS Notes",
        publisher: "Board of Governors of the Federal Reserve System",
        year: "2023",
        doi: "10.17016/2380-7172.3345",
        url: "https://doi.org/10.17016/2380-7172.3345",
        abstract: "We tracked U.S. bank branches from 1976 to 2020 to see how quickly they attracted deposits and how long they stayed open. Deposits grew faster at newly formed banks’ branches than at new branches of established banks.",
        tags: ["Banking", "Entrant Survival", "Retail Banking"]
    },
    "ref-PanhansTaragin2023": {
        title: "Consequences of model choice in predicting horizontal merger effects",
        authors: "Matthew T. Panhans and Charles Taragin",
        journal: "International Journal of Industrial Organization",
        year: "2023",
        volume: "89",
        pages: "102986",
        doi: "10.1016/j.ijindorg.2023.102986",
        url: "https://doi.org/10.1016/j.ijindorg.2023.102986",
        abstract: "How much does a merger forecast depend on assumptions about how firms compete? In the 2012 Bazaarvoice–PowerReviews merger, models of price competition, auctions, and bargaining yield substantially different predictions.",
        tags: ["Bargaining", "Merger Simulation", "Model Choice", "Antitrust"]
    },
    "ref-VitaEtAl2022": {
        title: "Economics at the FTC: Estimating Harm from Deception and Analyzing Mergers",
        authors: "Michael Vita, Keith Brand, Miriam Larson-Koester, Nathan Petek, Charles Taragin, William Violette, and Daniel H. Wood",
        journal: "Review of Industrial Organization",
        year: "2022",
        volume: "61",
        number: "4",
        pages: "405-438",
        doi: "10.1007/s11151-022-09883-w",
        url: "https://doi.org/10.1007/s11151-022-09883-w",
        abstract: "We describe how FTC economists estimated the harm to consumers from misleading lease terms and the suppression of negative product reviews. We also examine a semiconductor merger and the challenges of assessing mergers between hospitals that offer complementary services.",
        tags: ["Consumer Protection", "FTC", "Hospital Mergers", "Vertical Mergers"]
    },
    "ref-Sheu2018": {
        title: "Simulating mergers in a vertical supply chain with bargaining",
        authors: "Gloria Sheu and Charles Taragin",
        journal: "The RAND Journal of Economics",
        year: "2021",
        volume: "52",
        number: "3",
        pages: "596-632",
        doi: "10.1111/1756-2171.12385",
        url: "https://onlinelibrary.wiley.com/doi/abs/10.1111/1756-2171.12385",
        abstract: "When suppliers and retailers negotiate wholesale prices, a merger can change both sides’ bargaining power. We model how those negotiations affect the prices consumers pay and apply the model to the proposed Anthem–Cigna merger.",
        tags: ["Bargaining", "Merger Simulation", "Vertical Mergers", "Supply Chain"]
    },
    "ref-Froeb2018": {
        title: "The simple algebra of surplus in private values open auctions: A nested logit merger model",
        authors: "Luke M. Froeb, Vladimir Mares, Steven Tschantz, and Charles Taragin",
        journal: "Economics Bulletin",
        year: "2018",
        volume: "38",
        number: "4",
        pages: "2304-2312",
        url: "https://ideas.repec.org/a/ebl/ecbull/eb-18-00431.html",
        abstract: "We derive a formula for the change in bidders’ expected surplus when two bidders merge in an open auction with private values. We illustrate the method using the proposed Anthem–Cigna merger.",
        tags: ["Auctions", "Nested Logit", "Merger Model"]
    },
    "ref-Froeb2018a": {
        title: "Economics at the Antitrust Division: 2017–2018",
        authors: "Luke M. Froeb, Russell W. Pittman, Charles S. Taragin, Steven Tschantz, and Gregory J. Werden",
        journal: "Review of Industrial Organization",
        year: "2018",
        volume: "53",
        number: "4",
        pages: "637-651",
        doi: "10.1007/s11151-018-9663-7",
        url: "https://doi.org/10.1007/s11151-018-9663-7",
        abstract: "We explain how Justice Department economists assess mergers when firms compete on price, choose how much to produce, or bargain over terms. We also examine what rising concentration tells us about competition.",
        tags: ["Antitrust", "Bargaining", "Concentration", "DOJ"]
    },
    "ref-Borzekowski2009": {
        title: "Competition and price discrimination in the market for mailing lists",
        authors: "Ron Borzekowski, Raphael Thomadsen, and Charles Taragin",
        journal: "Quantitative Marketing and Economics (QME)",
        year: "2009",
        volume: "7",
        number: "2",
        pages: "147-179",
        doi: "10.1007/s11129-009-9050-7",
        url: "https://doi.org/10.1007/s11129-009-9050-7",
        abstract: "Mailing list sellers with more competitors are more likely to charge different prices to different customer groups. They are also more likely to offer several versions of a list at different prices.",
        tags: ["Price Discrimination", "Mailing Lists", "Competition"]
    },
    "ref-TaraginWallaceWatkins2026": {
        title: "Financial structure and mergers",
        authors: "Charles Taragin, Benjamin Wallace, and Eddie Watkins",
        journal: "International Journal of Industrial Organization",
        volume: "107",
        pages: "103302",
        year: "2026",
        doi: "10.1016/j.ijindorg.2026.103302",
        url: "https://doi.org/10.1016/j.ijindorg.2026.103302",
        abstract: "Debt can amplify or dampen price increases after a merger. A firm that combines product lines can use revenue from one product to cover debt payments when demand for another falls. This changes its incentive to raise prices.",
        tags: ["Financial Structure", "Corporate Debt", "Pricing Effects", "Mergers"]
    },
    "ref-HoskenLarsonKoesterTaragin2025": {
        title: "Labor and Product Market Effects of Mergers",
        authors: "Daniel Hosken, Miriam Larson-Koester, and Charles Taragin",
        year: "2025",
        note: "Revise and resubmit, International Journal of Industrial Organization",
        abstract: "We study how mergers between firms that sell competing products affect workers and consumers. We examine how bargaining power shifts when the firms hire workers in the same labor market or in different ones.",
        tags: ["Labor Markets", "Product Markets", "Bargaining", "Worker Welfare"]
    },
    "ref-BensonLoudermilkTaragin2026": {
        title: "Merger Screening Under Uncertain Conduct",
        authors: "David Benson, Margaret Loudermilk, and Charles Taragin",
        year: "2026",
        note: "In progress",
        abstract: "Merger screens use measures such as market shares and concentration to flag deals for closer review. We examine how often these screens miss harmful mergers or flag benign ones when analysts are unsure how firms compete.",
        tags: ["Merger Screening", "Conduct Uncertainty", "Antitrust Policy"]
    },
    "ref-BensonGarnerSheuTaragin2026": {
        title: "Merger Effects and Uncertain Efficiencies: Evidence from Supreme Court Decisions on Banking",
        authors: "David Benson, Aaron Garner, Gloria Sheu, and Charles S. Taragin",
        year: "2026",
        note: "Working paper",
        url: "papers/sc_mergereff.pdf",
        abstract: "A bank merger can harm some income groups even when depositors as a whole break even. We revisit four mergers blocked by the U.S. Supreme Court and estimate how likely the projected efficiencies must be to offset losses in each group.",
        tags: ["Banking Regulation", "Supreme Court", "Efficiencies", "Uncertainty"]
    },
    "ref-LoudermilkSheuTaragin2023": {
        title: "Beyond \"Horizontal\" and \"Vertical\": The Welfare Effects of Complex Integration",
        authors: "Margaret Loudermilk, Gloria Sheu, and Charles Taragin",
        journal: "Finance and Economics Discussion Series, Board of Governors of the Federal Reserve System",
        number: "2023-005",
        year: "2023",
        doi: "10.17016/FEDS.2023.005",
        url: "https://doi.org/10.17016/FEDS.2023.005",
        abstract: "When firms already operate at several stages of a supply chain, a merger can combine rivals as well as suppliers and customers. In our simulations, mergers with both features typically harm consumers.",
        tags: ["Complex Integration", "Conglomerate Mergers", "Welfare Effects"]
    }
};

/**
 * Restructures Plain Bibliography outputs into styled, interactive cards.
 * Also appends a real-time keyword search box at the top.
 */
function decorateBibliography() {
    const refsContainer = document.getElementById("refs");
    if (!refsContainer) return;

    // Get list of all plain bibliography items
    const entries = refsContainer.querySelectorAll(".csl-entry");
    if (entries.length === 0) return;

    // 1. Ingest all current references and map them
    const cardsList = [];
    
    entries.forEach(entry => {
        const id = entry.id;
        const rawHTML = entry.innerHTML;
        let paperData = papersDB[id];

        // If paper not in our database, parse standard details from raw HTML
        if (!paperData) {
            paperData = parseRawCitation(entry);
        }

        cardsList.push({
            id: id,
            element: entry,
            data: paperData
        });
    });

    // 2. Inject Search box above bibliography container
    const searchWrapper = document.createElement("div");
    searchWrapper.className = "research-controls";
    searchWrapper.innerHTML = `
        <div class="search-wrapper">
            <i class="fa-solid fa-magnifying-glass"></i>
            <input type="text" class="search-input" id="bib-search" placeholder="Search publications by title, author, or keyword...">
        </div>
    `;
    
    refsContainer.parentNode.insertBefore(searchWrapper, refsContainer);

    // 3. Render gorgeous custom card inside each csl-entry container
    cardsList.forEach(item => {
        const entry = item.element;
        const d = item.data;

        // Build HTML for tags
        let tagsHTML = "";
        if (d.tags && d.tags.length > 0) {
            tagsHTML = `<div style="display: flex; gap: 8px; flex-wrap: wrap; margin-top: 10px;">
                ${d.tags.map(t => `<span class="skill-tag" style="font-size: 0.75rem; padding: 2px 8px; background: var(--bg-secondary); border-radius: 4px; font-weight: 500; color: var(--text-muted);">${t}</span>`).join('')}
            </div>`;
        }

        // Build HTML for Abstract toggle button & container
        let abstractHTML = "";
        if (d.abstract) {
            abstractHTML = `
                <button class="abstract-toggle-btn" data-target="${item.id}-abstract">
                    <i class="fa-solid fa-file-text"></i> View summary <i class="fa-solid fa-chevron-down" style="font-size: 0.7rem; transition: transform 0.2s;"></i>
                </button>
                <div class="paper-abstract" id="${item.id}-abstract">
                    ${d.abstract}
                </div>
            `;
        }

        // Build Link buttons
        let linksHTML = "";
        if (d.url || d.doi) {
            linksHTML = `<div class="paper-links">`;
            if (d.doi) {
                linksHTML += `
                    <a href="https://doi.org/${d.doi}" target="_blank" class="paper-link-btn">
                        <i class="fa-solid fa-fingerprint"></i> DOI
                    </a>
                `;
            } else if (d.url) {
                linksHTML += `
                    <a href="${d.url}" target="_blank" class="paper-link-btn">
                        <i class="fa-solid fa-arrow-up-right-from-square"></i> Read paper
                    </a>
                `;
            }
            linksHTML += `</div>`;
        }

        // Highlight Charles Taragin in author list
        let formattedAuthors = d.authors;
        formattedAuthors = formattedAuthors
            .replace("Charles Taragin", "<strong>Charles Taragin</strong>")
            .replace("Charles S. Taragin", "<strong>Charles S. Taragin</strong>")
            .replace("Taragin, Charles", "<strong>Taragin, Charles</strong>")
            .replace("Taragin, Charles S.", "<strong>Taragin, Charles S.</strong>");

        // Format publication details line
        let detailLine = "";
        if (d.journal) {
            detailLine += `<em>${d.journal}</em>`;
            if (d.volume) detailLine += `, Vol. ${d.volume}`;
            if (d.number) detailLine += `, No. ${d.number}`;
            if (d.pages) detailLine += `, pp. ${d.pages}`;
            if (d.year) detailLine += ` (${d.year})`;
        } else if (d.note) {
            detailLine += `<strong>${d.note}</strong>`;
            if (d.year) detailLine += ` (${d.year})`;
        } else if (d.year) {
            detailLine += `Manuscript (${d.year})`;
        }

        // Assemble the card layout
        entry.innerHTML = `
            <span class="paper-title">${d.title}</span>
            <span class="paper-authors">${formattedAuthors}</span>
            <span class="paper-journal">${detailLine}</span>
            ${tagsHTML}
            ${abstractHTML}
            ${linksHTML}
        `;
    });

    // 4. Implement Abstract toggle accordion slide animations
    const toggleBtns = refsContainer.querySelectorAll(".abstract-toggle-btn");
    toggleBtns.forEach(btn => {
        btn.addEventListener("click", function () {
            const targetId = this.getAttribute("data-target");
            const abstractDiv = document.getElementById(targetId);
            const icon = this.querySelector(".fa-chevron-down");

            if (abstractDiv.classList.contains("show")) {
                abstractDiv.classList.remove("show");
                if (icon) icon.style.transform = "rotate(0deg)";
            } else {
                abstractDiv.classList.add("show");
                if (icon) icon.style.transform = "rotate(180deg)";
            }
        });
    });

    // 5. Implement real-time Search input listener
    const searchInput = document.getElementById("bib-search");
    if (searchInput) {
        searchInput.addEventListener("input", function () {
            const query = this.value.toLowerCase().trim();

            cardsList.forEach(item => {
                const el = item.element;
                const d = item.data;
                
                const matchesSearch = 
                    d.title.toLowerCase().includes(query) ||
                    d.authors.toLowerCase().includes(query) ||
                    (d.journal && d.journal.toLowerCase().includes(query)) ||
                    (d.abstract && d.abstract.toLowerCase().includes(query)) ||
                    (d.tags && d.tags.some(tag => tag.toLowerCase().includes(query)));

                if (query === "" || matchesSearch) {
                    el.style.display = "block";
                } else {
                    el.style.display = "none";
                }
            });
        });
    }
}

/**
 * Fallback parser that attempts to parse citation items if they aren't in database.
 */
function parseRawCitation(entry) {
    const rawText = entry.textContent || "";
    // Crude parser fallback
    return {
        title: rawText.split("(")[1] ? (rawText.split(")")[1] || "").split(".")[0].trim() : "Working Paper",
        authors: rawText.split("(")[0].trim() || "Charles Taragin",
        journal: "",
        year: rawText.match(/\((\d{4})\)/)?.[1] || "",
        abstract: "",
        tags: []
    };
}


