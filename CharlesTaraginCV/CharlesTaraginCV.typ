// Charles Taragin — Curriculum Vitae (Typst)
// Build: quarto typst compile --font-path CharlesTaraginCV/fonts CharlesTaraginCV/CharlesTaraginCV.typ CharlesTaraginCV/CharlesTaraginCV.pdf

#let accent = rgb("#0f766e")
#let ink = rgb("#1f2937")
#let body-color = rgb("#374151")
#let muted = rgb("#6b7280")
#let rule-color = rgb("#d1d5db")

#set document(
  title: "Charles Taragin — Curriculum Vitae",
  author: "Charles Taragin",
)

#set page(
  paper: "us-letter",
  margin: (top: 0.68in, bottom: 0.68in, left: 0.72in, right: 0.72in),
  footer: context [
    #set text(font: "Roboto", size: 8pt, weight: "light", fill: muted)
    #grid(
      columns: (1fr, auto, 1fr),
      align: (left, center, right),
      upper(datetime.today().display("[month repr:long] [year]")),
      [CHARLES TARAGIN #h(0.4em) · #h(0.4em) CURRICULUM VITAE],
      [#counter(page).display()],
    )
  ],
)

#set text(
  font: "Roboto",
  size: 9.4pt,
  weight: "light",
  fill: body-color,
  lang: "en",
)

#set par(leading: 0.58em, justify: false)

#show link: it => text(fill: accent, it)

// Section heading with thin rule
#let section(title) = {
  v(1.1em, weak: true)
  block(breakable: false)[
    #grid(
      columns: (auto, 1fr),
      column-gutter: 0.6em,
      align: (left + bottom, left + horizon),
      text(size: 10.5pt, weight: "bold", fill: ink, tracking: 0.06em, upper(title)),
      line(length: 100%, stroke: 0.6pt + rule-color),
    )
  ]
  v(0.65em, weak: true)
}

// Experience / role entry
#let role(org, location, title, dates, bullets) = {
  block(breakable: false)[
    #grid(
      columns: (1fr, auto),
      align: (left, right),
      text(size: 10pt, weight: "bold", fill: ink, org),
      text(size: 9pt, weight: "light", style: "italic", fill: accent, location),
    )
    #v(-0.25em)
    #grid(
      columns: (1fr, auto),
      align: (left, right),
      text(size: 8.2pt, weight: "medium", fill: muted, tracking: 0.04em, upper(title)),
      text(size: 8.5pt, weight: "light", style: "italic", fill: muted, dates),
    )
  ]
  v(0.28em)
  set list(
    marker: text(fill: accent, size: 8pt, "•"),
    indent: 0.35em,
    body-indent: 0.5em,
    spacing: 0.42em,
  )
  for b in bullets [
    - #b
  ]
  v(0.55em)
}

// Compact two-line entry (Education)
#let edu(field, inst, degree, year) = {
  block(breakable: false)[
    #grid(
      columns: (1fr, auto),
      align: (left, right),
      text(size: 9.6pt, weight: "bold", fill: ink, field),
      text(size: 9pt, weight: "light", style: "italic", fill: accent, inst),
    )
    #v(-0.25em)
    #grid(
      columns: (1fr, auto),
      align: (left, right),
      text(size: 8.2pt, weight: "medium", fill: muted, tracking: 0.04em, upper(degree)),
      text(size: 8.5pt, weight: "light", style: "italic", fill: muted, year),
    )
  ]
  v(0.42em)
}

// Single-row compact item (Presentations, Awards)
#let item-row(label, date) = {
  block(breakable: false)[
    #grid(
      columns: (1fr, auto),
      align: (left, right),
      text(size: 9.2pt, weight: "regular", fill: body-color, label),
      text(size: 8.6pt, weight: "light", style: "italic", fill: muted, date),
    )
  ]
  v(0.28em)
}

// Service entry
#let service-entry(title, dates, desc) = {
  block(breakable: false)[
    #grid(
      columns: (1fr, auto),
      align: (left, right),
      text(size: 9.3pt, weight: "medium", fill: ink, title),
      text(size: 8.6pt, weight: "light", style: "italic", fill: muted, dates),
    )
    #v(0.18em)
    #pad(left: 0.85em)[#desc]
  ]
  v(0.42em)
}

// Numbered publication item
#let pub(num, content) = {
  grid(
    columns: (1.6em, 1fr),
    align: (right + top, left + top),
    column-gutter: 0.55em,
    text(size: 9pt, weight: "medium", fill: muted)[#num.],
    par(leading: 0.54em)[#content],
  )
  v(0.38em)
}

// =============================================================================
// HEADER
// =============================================================================
#align(center)[
  #text(size: 25pt, weight: "thin", fill: ink, tracking: 0.02em)[Charles ]
  #text(size: 25pt, weight: "bold", fill: ink, tracking: 0.02em)[Taragin]
  #v(-0.25em)
  #text(size: 8.5pt, weight: "bold", fill: accent, tracking: 0.1em)[PRINCIPAL ECONOMIST]
  #v(0.15em)
  #text(size: 8.6pt, weight: "light", style: "italic", fill: muted)[1801 K St NW, Washington, DC 20006]
  #v(0.22em)
  #set text(size: 8.5pt, weight: "regular", fill: body-color)
  734-276-6812 #h(0.6em) #text(fill: rule-color)[|] #h(0.6em)
  #link("mailto:ctaragin@gmail.com")[ctaragin\@gmail.com] #h(0.6em) #text(fill: rule-color)[|] #h(0.6em)
  #link("https://charlestaragin.com")[charlestaragin.com] #h(0.6em) #text(fill: rule-color)[|] #h(0.6em)
  #link("https://github.com/luciu5")[github.com/luciu5] #h(0.6em) #text(fill: rule-color)[|] #h(0.6em)
  #link("https://www.linkedin.com/in/charles-taragin-b950a668")[LinkedIn]
]

#v(0.45em)

// =============================================================================
// PAGE 1 — SUMMARY, EXPERIENCE, EDUCATION
// =============================================================================
#section("Professional Summary")
I have nearly two decades of experience in merger investigations and litigation across three federal agencies. My research focuses on geographic market definition, simulations of horizontal and vertical mergers, and the role of uncertainty in merger review. I develop open-source R software for counterfactual policy simulation, specializing in antitrust and trade.

#section("Experience")

#role(
  "Federal Reserve Board",
  "Washington, DC",
  "Principal Economist",
  "September 2022–present",
  (
    [Lead economic analyses of multiple regional and national bank mergers, including the Board’s joint investigation with the U.S. Department of Justice into the Capital One/Discover merger.],
    [Coordinate with stakeholders throughout merger reviews, including the Federal Reserve Board of Governors, the Federal Reserve Banks, the U.S. Department of Justice, and the Office of the Comptroller of the Currency (OCC).],
    [Conduct research on banking competition, geographic market definition, retail bank entry, corporate financial structure, merger screening, and foundational antitrust legal cases. Publish findings in peer-reviewed journals and the Federal Reserve’s #emph[FEDS] series.],
  ),
)

#role(
  "Federal Trade Commission",
  "Washington, DC",
  "Economist",
  "June 2019–September 2022",
  (
    [Evaluated horizontal and vertical mergers alongside FTC attorneys, including vertical integration in the FTC’s challenge to NVIDIA’s proposed acquisition of Arm.],
    [Served as Acting Advisor to Federal Trade Commissioner Noah Phillips (2020), advising on competition policy and enforcement matters.],
  ),
)

#role(
  "Antitrust Division, U.S. Department of Justice",
  "Washington, DC",
  "Economist",
  "September 2007–May 2019",
  (
    [Worked on merger investigations and litigation involving health insurance (Anthem/Cigna), airlines (American Airlines/US Airways), cinema advertising (National CineMedia/Screenvision), sightseeing buses (Twin America), parking (Standard Parking/Central Parking), and radio advertising.],
    [Modeled how proposed tariffs and import quotas on washing machines and steel would affect prices and welfare during the first Trump administration.],
    [Developed the economic models and wrote core R and Stata code for simulations of horizontal mergers, tariffs, and quotas used in Antitrust Division investigations.],
    [Built web interfaces for merger and tariff simulations.],
    [Designed and maintained databases of more than 10 TB to support antitrust investigations and federal litigation.],
  ),
)

#section("Education")

#edu("Economics", "University of Michigan", "PhD", "2007")
#edu("Economics", "University of Michigan", "Master’s", "2004")
#edu("Public Policy", "University of Chicago", "Master’s", "2000")
#edu("Economics", "University of Chicago", "Bachelor’s", "1999")

#pagebreak()

// =============================================================================
// PAGE 2 — PUBLICATIONS, WORKING PAPERS, SOFTWARE
// =============================================================================
#section("Publications")

#pub(1)[Taragin, C., Wallace, B., & Watkins, E. (2026). Financial structure and mergers. #emph[International Journal of Industrial Organization], 107, 103302. #link("https://doi.org/10.1016/j.ijindorg.2026.103302")[doi.org/10.1016/j.ijindorg.2026.103302]]

#pub(2)[Taragin, C., & Taylhardat, M. (2025). A distance-based algorithm for defining antitrust markets. #emph[Finance Research Letters], 86, 108972. #link("https://doi.org/10.1016/j.frl.2025.108972")[doi.org/10.1016/j.frl.2025.108972]]

#pub(3)[Benson, D., Bord, V., Garner, A., & Taragin, C. (2023). Size and survival of entrants to retail banking. #emph[FEDS Notes], Board of Governors of the Federal Reserve System. #link("https://doi.org/10.17016/2380-7172.3345")[doi.org/10.17016/2380-7172.3345]]

#pub(4)[Panhans, M. T., & Taragin, C. (2023). Consequences of model choice in predicting horizontal merger effects. #emph[International Journal of Industrial Organization], 89, 102986. #link("https://doi.org/10.1016/j.ijindorg.2023.102986")[doi.org/10.1016/j.ijindorg.2023.102986]]

#pub(5)[Vita, M., Brand, K., Larson-Koester, M., Petek, N., Taragin, C., Violette, W., & Wood, D. H. (2022). Economics at the FTC: Estimating harm from deception and analyzing mergers. #emph[Review of Industrial Organization], 61(4), 405–438. #link("https://doi.org/10.1007/s11151-022-09883-w")[doi.org/10.1007/s11151-022-09883-w]]

#pub(6)[Sheu, G., & Taragin, C. (2021). Simulating mergers in a vertical supply chain with bargaining. #emph[The RAND Journal of Economics], 52(3), 596–632. #link("https://doi.org/10.1111/1756-2171.12385")[doi.org/10.1111/1756-2171.12385]]

#pub(7)[Froeb, L. M., Mares, V., Tschantz, S., & Taragin, C. (2018). The simple algebra of surplus in private values open auctions: A nested logit merger model. #emph[Economics Bulletin], 38(4), 2304–2312. #link("https://ideas.repec.org/a/ebl/ecbull/eb-18-00431.html")[ideas.repec.org/a/ebl/ecbull/eb-18-00431.html]]

#pub(8)[Froeb, L. M., Pittman, R. W., Taragin, C. S., Tschantz, S., & Werden, G. J. (2018). Economics at the Antitrust Division: 2017–2018. #emph[Review of Industrial Organization], 53(4), 637–651. #link("https://doi.org/10.1007/s11151-018-9663-7")[doi.org/10.1007/s11151-018-9663-7]]

#pub(9)[Borzekowski, R., Thomadsen, R., & Taragin, C. (2009). Competition and price discrimination in the market for mailing lists. #emph[Quantitative Marketing and Economics], 7(2), 147–179. #link("https://doi.org/10.1007/s11129-009-9050-7")[doi.org/10.1007/s11129-009-9050-7]]

#section("Under Review")

#pub(1)[Hosken, D., Larson-Koester, M., & Taragin, C. (2025). Labor and product market effects of mergers. #emph[International Journal of Industrial Organization] (revise and resubmit).]

#section("Working Papers")

#pub(1)[Benson, D., Garner, A., Sheu, G., & Taragin, C. S. (2026). Merger effects and uncertain efficiencies: Evidence from Supreme Court decisions on banking. #link("https://charlestaragin.com/papers/sc_mergereff.pdf")[charlestaragin.com/papers/sc\_mergereff.pdf]]

#section("In Progress")

#pub(1)[Benson, D., Loudermilk, M., & Taragin, C. (2026). Merger screening under uncertain conduct.]

#pub(2)[Loudermilk, M., Sheu, G., & Taragin, C. (2023). Beyond “Horizontal” and “Vertical”: The welfare effects of complex integration. #emph[Finance and Economics Discussion Series] 2023-005, Board of Governors of the Federal Reserve System. #link("https://doi.org/10.17016/FEDS.2023.005")[doi.org/10.17016/FEDS.2023.005]]

#section("Open-Source Software")

I develop the #link("https://charlestaragin.com/software.html")[ioverse], a collection of seven R packages coordinated under the #link("https://github.com/oligopod")[oligopod] GitHub organization. Each package is under active development in its own repository and is available separately through #link("https://oligopod.r-universe.dev/packages")[R-universe].

#v(0.25em)
#set list(
  marker: text(fill: accent, size: 8pt, "•"),
  indent: 0.35em,
  body-indent: 0.5em,
  spacing: 0.38em,
)
- *antitrust*, *coordination*, and *vertical* model horizontal mergers, coordinated effects, and bargaining in supply chains.
- *trade* simulates the effects of tariffs and quotas.
- *financial* models the role of debt and bank liquidity in mergers.
- *antitrustBayes* combines predictions from different models of competition using Bayesian methods.
- *competitiontoolbox* provides a graphical interface for merger and trade policy simulations.

#pagebreak()

// =============================================================================
// PAGE 3 — PRESENTATIONS, SERVICE, AWARDS, TECHNICAL SKILLS
// =============================================================================
#section("Presentations")

#item-row("Federal Trade Commission", "11/2025")
#item-row("DC IO Day", "5/2019")
#item-row("International Industrial Organization Conference", "4/2019")
#item-row("Federal Trade Commission", "6/2018, 7/2018")
#item-row("International Competition Network", "2018")
#item-row("International Industrial Organization Conference", "2018")
#item-row("Federal Communications Commission", "8/2018, 2013")
#item-row("U.S. Department of Justice", "2012, 2017")

#section("Service")

#service-entry(
  "U.S. DOJ/KFTC Knowledge Exchange Program",
  "2018",
  [Organized, co-wrote, and co-taught a three-day course on horizontal merger analysis for new economists at the Korea Fair Trade Commission (KFTC).],
)

#service-entry(
  "Algorithmic Document Review",
  "2017",
  [Trained machine learning models to identify documents relevant to Antitrust Division investigations.],
)

#service-entry(
  "R Training",
  "2012–present",
  [Wrote and co-taught short courses for economists and research analysts on using R for data analysis, visualization, regression, mapping, database access, and antitrust analysis.],
)

#section("Awards")

#item-row("Team Special Achievement Award for work on the Capital One/Discover merger", "2025")
#item-row("EAG Management Award for Positive Externality", "2019")
#item-row("Team Award for work on Anthem/Cigna litigation", "2017")
#item-row("EAG Management Award for Extraordinary Achievement", "2016")
#item-row("Team Award for work on National CineMedia/Screenvision litigation", "2015")
#item-row("Team Award for work on American/US Airways litigation", "2014")
#item-row("EAG Management Award for Pushing Frontiers", "2010")

#section("Technical Skills")

#grid(
  columns: (7.5em, 1fr),
  row-gutter: 0.45em,
  column-gutter: 0.8em,
  align: (left + top, left + top),
  text(weight: "medium", fill: ink)[Methods],
  [Merger simulation, structural econometrics, geographic market definition, bargaining models],
  text(weight: "medium", fill: ink)[Programming],
  [R (package development), Python, C++, Java],
  text(weight: "medium", fill: ink)[Databases],
  [PostgreSQL, DuckDB, SQLite, PostGIS, MySQL],
)
