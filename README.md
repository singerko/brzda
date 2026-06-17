# Okenna brzda: od rucnej skice po 3D tlac

Tento projekt ukazuje pouzitie AI pri tvorbe praktickeho 3D modelu. Vstupom bola jednoducha rucna skica okennej brzdy. Obrazok so zadanim som vlozil do Claude a doplnil ho textom zadania pre AI:

```text
Potrebujem z tohto modelu vytvorit model pre 3D tlaciaren. Celok sa sklada zo spodnej plosiny a vrchneho vrutu. Vrch sa da zaskrutkovat do spodnej casti. Najlepsi by bol OpenSCAD model.
```

Claude nasledne vygeneroval OpenSCAD projekt. Model sa potom doladil upravou parametrov v OpenSCAD, exportoval do STL a vytlacil na 3D tlaciarni.

Vysledkom je parametricky OpenSCAD model jednoduchej okennej brzdy. Diel sa sklada z dvoch casti:

- horna cast: U-tvarovy vrut so zavitom,
- spodna cast: stvorcova doska s valcom a vnutornym zavitom.

Horna cast sa zaskrutkuje do spodnej casti. Otacanim sa da menit vyska a pritlak brzdy podla konkretneho okna.

> Video navod bude doplneny neskor: `TODO: vlozit YouTube odkaz`

## Nahlady

Prvy krok: rucne nakreslena skica zadania.

![Skica okennej brzdy](images/skica.webp)

Nasledne vygenerovany a doladeny OpenSCAD model.

![Nahlad riesenia](images/nahlad_riesenia.jpg)

OpenSCAD projekt je v subore [`brzda.scad`](brzda.scad). Anglicka verzia rovnakeho modelu s prelozenymi komentarmi je v [`brzda.en.scad`](brzda.en.scad).

## Pre koho je tento projekt

Tento repozitar je urceny pre ludi, ktori si chcu vyskusat workflow od napadu po funkcny 3D vytlacok pomocou AI. Zaroven je prakticky pouzitelny pre tych, ktori si chcu vytlacit vlastnu okennu brzdu a upravit si ju na rozmery svojho okna.

Model je kodovy a parametricky, preto sa rozmery nemenia tahanim objektov v grafickom editore, ale prepisanim cisel v subore `brzda.scad`.

## Ako vznikol model

Postup bol zamerne jednoduchy a opakovatelny:

1. Rucne sa nakreslila zakladna predstava dielu.
2. Obrazok so zadanim som vlozil do Claude a pridal text zadania pre AI.
3. AI vygenerovala prvy OpenSCAD projekt.
4. V OpenSCAD sa upravili rozmery, vole a parametre zavitu.
5. Model sa vyrenderoval a jednotlive casti sa exportovali do STL.
6. STL subory sa pripravili v sliceri.
7. Diely sa vytlacili na 3D tlaciarni a otestovali na okne.

Cielom nebolo kreslit finalny model rucne v CAD programe, ale pouzit AI ako most medzi jednoduchou skicou a presnym parametrickym modelom.

## Preco OpenSCAD

OpenSCAD je vhodny na takyto typ modelu, pretoze 3D objekt je definovany kodom. To ma viac vyhod:

- rozmery su presne a lahko opakovatelne,
- zmena rozmeru znamena zmenu parametra, nie rucne prekreslovanie modelu,
- subor sa dobre verzionuje v Gite,
- AI vie vyrazne pomoct s generovanim a upravou modelu, pretoze pracuje s textovym kodom,
- rovnaky zaklad modelu sa da rychlo prisposobit inym oknam alebo tlaciarniam.

## Zadanie pre AI

Ak chcete podobny model vytvorit alebo dalej upravovat cez AI asistenta, pouzite napriklad toto zadanie:

```text
Potrebujem z tohto modelu vytvorit model pre 3D tlaciaren. Celok sa sklada zo spodnej plosiny a vrchneho vrutu. Vrch sa da zaskrutkovat do spodnej casti. Najlepsi by bol OpenSCAD model.
```

V praxi je dobre AI poziadat aj o parametricky model, aby sa dali neskor lahko menit rozmery:

```text
Vytvor OpenSCAD projekt tak, aby boli hlavne rozmery na zaciatku suboru ako parametre. Chcem vediet menit sirku U vyrezu, vysku dielu, priemer zavitu, dlzku zavitu, velkost spodnej dosky a volu medzi zavitmi.
```

## Subory

- `brzda.scad` - parametricky OpenSCAD model brzdy so slovenskymi komentarmi.
- `brzda.en.scad` - rovnaky OpenSCAD model s anglickymi komentarmi.
- `images/skica.webp` - vstupna skica.
- `images/nahlad_riesenia.jpg` - nahlad navrhnuteho riesenia.
- `README.md` - slovensky navod.
- `README.en.md` - anglicky navod.

## Co potrebujete

- 3D tlaciaren.
- Filament, napriklad PETG alebo PLA.
- OpenSCAD: <https://openscad.org/downloads.html>
- Knižnicu BOSL2 pre OpenSCAD: <https://github.com/BelfrySCAD/BOSL2>
- Slicer, napriklad PrusaSlicer, OrcaSlicer alebo Cura.

PETG je vhodnejsi pre prakticke pouzitie pri okne, pretoze lepsie znasa teplo a mechanicke namahanie. PLA je pouzitelne na prototyp, ale pri vyssich teplotach sa moze deformovat.

## Instalacia BOSL2

Model pouziva BOSL2 pre skutocny zavit. Bez tejto kniznice OpenSCAD model nevyrenderuje.

1. Stiahnite BOSL2 ako ZIP: <https://github.com/BelfrySCAD/BOSL2/archive/refs/heads/master.zip>
2. Rozbalte ZIP subor.
3. Vzniknuty priecinok `BOSL2-master` premenujte na `BOSL2`. Nazov je dolezity, pretoze `brzda.scad` obsahuje riadky:

   ```openscad
   include <BOSL2/std.scad>
   include <BOSL2/threading.scad>
   ```

4. Presunte priecinok `BOSL2` do OpenSCAD library priecinka.

Typicke umiestnenia library priecinka:

- Linux: `~/.local/share/OpenSCAD/libraries/`
- Windows: `Documents\OpenSCAD\libraries\`
- macOS: `~/Documents/OpenSCAD/libraries/`

Ak priecinok `libraries` neexistuje, vytvorte ho.

## Nastavenie rozmerov

Vsetky hlavne rozmery su na zaciatku suboru `brzda.scad` a su v milimetroch:

```openscad
body_w       = 30;
body_d       = 30;
body_h       = 15;
slot_w       = 18;
slot_depth   = 10;
screw_d      = 20;
screw_len    = 15;
pitch        = 2.5;
wall         = 3;
cyl_h        = 15;
plate_t      = 4;
plate_size   = 40;
clearance    = 0.4;
```

Vybrane parametre:

- `body_w`, `body_d`, `body_h` - rozmery horneho U tela.
- `slot_w` - sirka vyrezu v hornej casti.
- `slot_depth` - hlbka vyrezu.
- `screw_d` - menovity priemer zavitu.
- `screw_len` - dlzka zavitovej casti.
- `pitch` - stupanie zavitu. Vacsi zavit sa tlaci spolahlivejsie.
- `wall` - hrubka steny valca v spodnom diele.
- `plate_size` - velkost spodnej stvorcovej dosky.
- `clearance` - vola medzi vonkajsim a vnutornym zavitom.

Pred tlacou si odmerajte svoje okno a upravte rozmery. Najdolezitejsie su rozmery U vyrezu, vyska dielu, dlzka zavitu a velkost spodnej dosky.

## Zobrazenie a export dielov

V subore `brzda.scad` je parameter:

```openscad
part = "both";
```

Mozne hodnoty:

- `"both"` - zobrazi oba diely vedla seba pre kontrolu.
- `"top"` - zobrazi iba horny U-vrut v orientacii vhodnej na tlac.
- `"bottom"` - zobrazi iba spodnu dosku s valcom.

Postup exportu:

1. Otvorte `brzda.scad` v OpenSCAD.
2. Nastavte `part = "top";`.
3. Stlacte `F6` alebo zvolte `Design -> Render`.
4. Exportujte STL cez `File -> Export -> Export as STL`.
5. Ulozte diel napriklad ako `brzda-top.stl`.
6. Nastavte `part = "bottom";`.
7. Znova vyrenderujte cez `F6`.
8. Exportujte druhy STL napriklad ako `brzda-bottom.stl`.

Volba `part = "both";` je iba na kontrolu modelu. Na tlac exportujte diely samostatne.

## Odporucane nastavenia tlace

Zacnite tymito nastaveniami a podla tlaciarne ich upravte:

- material: PETG pre finalny diel, PLA pre skusobny prototyp,
- vyska vrstvy: `0.20 mm`,
- perimetre: aspon `4`,
- vypln: `30-50 %`,
- horne a spodne vrstvy: aspon `5`,
- podpory: zvycajne nie su potrebne, ale overte v sliceri,
- brim: odporucany pri spodnej doske, ak sa rohy odliepaju.

Zavit tlacte pomalsie ako bezne dekoracne diely. Ak sa diely tazko skrutkuju, zvacte `clearance`, napriklad z `0.4` na `0.5` alebo `0.6`.

## Testovanie po vytlaceni

1. Odstrante pripadne drobne nite a nerovnosti zo zavitu.
2. Skuste zaskrutkovat horny diel do spodneho mimo okna.
3. Ak ide zavit prilis tazko, jemne ho prejdite opakovanym zaskrutkovanim a vyskrutkovanim.
4. Ak je zavit stale prilis tesny, upravte `clearance` v `brzda.scad` a vytlacte diely znovu.
5. Otestujte brzdu na okne najprv s malym pritlakom.

## Bezpecnost

Toto je jednoduchy domaci 3D tlaceny diel. Pred pouzitim skontrolujte, ci je dostatocne pevny pre vase okno a sposob pouzitia. Nepouzivajte ho ako bezpecnostny prvok proti padu, vlupaniu alebo ako nahradu certifikovaneho kovania.

## Rychly pracovny postup

1. Nakreslite alebo odfotografujte jednoduchu skicu dielu.
2. Popiste poziadavku AI asistentovi a poziadajte o OpenSCAD model.
3. Nainstalujte OpenSCAD.
4. Nainstalujte BOSL2 do OpenSCAD `libraries`.
5. Otvorte `brzda.scad`.
6. Upravte parametre podla svojho okna.
7. Skontrolujte model cez `part = "both";`.
8. Exportujte `top` a `bottom` ako samostatne STL.
9. V sliceri nastavte material a parametre tlace.
10. Vytlacte diely.
11. Otestujte zavit a brzdu na okne.
