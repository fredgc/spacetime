---
title: Failų Valdymas
---

Kairiajame meniu (Meniu piktograma) pateikiamos failų ir iškarpinės parinktys:

## 1. Failų Parinktys

-   **Naujas**: Išvalo dabartinę sceną naujam brėžiniui.

-   **Atidaryti**: Įkelia brėžinį iš **Naujausi** (įskaitant **Įkelti failą**
    ir **Įkelti iš iškarpinės**), **Vietiniai duomenys** arba **Google Drive**.

-   **Išsaugoti / Išsaugoti kaip**: Išsaugo brėžinį vietoje, iškarpinėje,
    atsisiunčiant arba „Google“ diske.

## 2. Iškarpinės Integracija

-   **Kopijuoti į iškarpinę**: Nukopijuoja sceną kaip JSON tekstą arba kaip
    bendrinamą URL nuorodą su įterptais JSON duomenimis.

-   **Įklijuoti iš iškarpinės**: Įkelia nukopijuotą JSON tekstą arba
    bendrinamą URL nuorodą.

## 3. Diagramų Bendrinimas ir Nuorodos Klasėms {#sharing-links}

Mokytojai ir mokiniai gali dalytis diagramomis kurso programose, mokymosi
sistemose (LMS) ar el. laiškuose nieko nediegdami:

-   **Savarankiškos URL nuorodos (Rekomenduojama klasėms)**: Sukūrę diagramą,
    pasirinkite **Meniu -> Failas -> Išsaugoti -> Kopijuoti URL** (arba
    **Išsaugoti kaip -> Kopijuoti URL**). Nukopijuojama tiesioginė nuoroda
    `https://spacetime.gchouse.org/#/scene?json=...` su visa diagrama. Kiekvienas
    gavėjas ją atidaro iš karto be prisijungimo ar „Google Drive“ leidimų.

-   **Bendrinimas per „Google Drive“**: Išsaugokite `.spacetime` failą „Google“
    diske ir bendrinkite su mokiniais (*Kiekvienas, turintis nuorodą, gali
    peržiūrėti*). Mokiniai turi atidaryti failą [Google
    Drive](https://drive.google.com) per **Atidaryti naudojant -> Spacetime
    Drawing Tool**.

-   **Integruotos pamokos**: Vadovaujamoms pamokoms (vienalaikiškumas, laiko
    lėtėjimas, ilgio trumpėjimas, dvynių paradoksas) nurodykite **Meniu ->
    Pamokos**.

## 4. Įkėlimas / Atsisiuntimas

-   **Įkelti**: **Failas -> Atidaryti -> Naujausi -> Įkelti failą**.

-   **Atsisiųsti**: **Failas -> Išsaugoti kaip -> Naujausi**.

## 5. „Google Drive“ ir Seni Failai {#google-drive-setup}

6 versija naudoja ribotą failo lygio leidimą (`drive.file`). Programa pasiekia
tik šia versija sukurtus arba per **Google Drive -> Atidaryti naudojant ->
Spacetime Drawing Tool** atidarytus failus.

### Autorizavimo Trikčių Šalinimas (iki 6.4) {#troubleshooting}

Jei kyla problemų, atjunkite programą **Google Drive -> Nustatymai -> Tvarkyti
programas**, iš naujo prijunkite **Spacetime Drawing Tool** ir prisijunkite.
Jei matote dvi piktogramas, rinkitės violetinio fono su žaliu tekstu.

### Seni Failai (5 versija ir ankstesnės) {#version-5-files}

5 versijos failai įkeliant konvertuojami automatiškai. Jei objektai atrodo per
maži, atidarykite dešinįjį meniu, pasirinkite **Rodinys** ir spustelėkite
**Pritaikyti sceną**.
