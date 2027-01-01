#import "../template.typ": *

= Liike

== Nopeus

Kappaleen nopeus on suure, joka ilmaisee kuinka pitkän matkan kappale kulkee yhden aikayksikön aikana. Yleisesti käytettyjä nopeuden yksiköitä ovat $"m/s"$  (metriä sekunnissa) ja $"km/h"$ (kilometriä tunnissa). 

#important[Nopeuden SI-järjestelmän mukainen yksikkö on *metriä sekunnissa*:
$
  "m"/"s"
$
]

Kappaleen nopeus voidaan laskea seuraavasti:
$
  "nopeus" = frac("matka", "aika")
$

#numbered-example[
  100 metrin juoksun maailmanennätys on Usain Boltin nimissä. Hänen ennätysaikansa on 9,58 sekuntia. Usain Boltin nopeus 100 metrin matkalla voidaan laskea seuraavasti:
  $
    frac("100 m", "9.58 s") = 10.438..."m"/"s" approx 10.4 med "m"/"s"
  $
]

Edellä on tarkemmin sanottuna laskettu juoksijan *keskinopeus*. Pikajuoksijan nopeus ei ole koko matkan ajan vakio. Juoksija lähtee paikoiltaan liikkeelle, joten alussa juoksija kiihdyttää, kun taas loppuvaiheessa nopeus pienenee juoksijan väsyessä.

Edellä esitetty määritelmä kappaleen nopeudelle voidaan esittää käyttämällä hyväksi *suureen tunnuksia*. Fysiikassa nopeudelle on tapana käyttää tunnusta $v$ (engl. _velocity_), ajalle tunnusta $t$ (_time_) ja matkalle tunnusta $s$ (_space_ = välimatka). 

#important[
  *Nopeuden määritelmä*:
  $
    "nopeus" = frac("matka", "aika") quad => quad v = s/t
  $
  Yllä olevassa yhtälössä $v$ = nopeus, $t$ = aika ja $s$ = matka.
]


*Huom*! Tässä kirjassa noudatetaan standardin mukaista merkintätapaa: suureen tunnukset kirjoitetaan _kursiivilla_, kun taas yksiköt kirjoitetaan tavallisella kirjasintyylillä.
  


#extra(title: "Vauhti ja nopeus")[#set text(size: 9.9pt)


  Joskus yläkoulun fysiikan kirjoissa käytetään erikseen termejä vauhti ja nopeus. Lyhyesti: Vauhti on *skalaarisuure*, jolla on ominaisuutena ainoastaan suuruus. Nopeus taas on *vektorisuure*, jolla on ominaisuuksina suuruus ja suunta. Tässä materiaalissa on hieman oikaistu ja käytetään termiä nopeus kuvaamaan myös edellä mainittua skalaarisuuretta eli vauhtia.

]

#numbered-example[
  Alicen kävelynopeus on n. 1,3 m/s. Lasketaan kuinka pitkän matkan Alice kävelee puolen tunnin aikana.

  $v = 1.3 med "m/s"$
  
  $t = 30 min = 30 dot 60 "s" = 1800 "s"$

  $
    s = v dot t = 1.3 thin "m"/"s" dot 1800 "s" = 2340 "m" approx 2.3 "km"
  $
]

#numbered-example[
  Alicen kävelynopeus on n. 1,3 m/s. Lasketaan kuinka kauan Alicelta kuluu kävellä Alepaan, joka on 950 metrin päässä.

  $v = 1.3 med "m/s"$
  
  $s = 950 "m"$

  $
    t = s/v= frac(950 "m", 1.3 med "m/s") = 730.769... "s" approx 12 "min"
  $
]

== Liikkeen lajit

Liike voidaan luokitella eri lajeihin. Esimerkiksi kärpäsen pörrääminen sinne sun tänne on kolmiulotteista liikettä. Pöydällä kipittävän mutkittelevan leppäkertun liike taas on kaksiulotteista liikettä. Yläkoulun fysiikassa käsittelemme usein vain yksiulotteista liikettä eli tapausta, jossa kappale liikkuu suoraviivaisesti.

Yleisemmin kappaleen liike voidaan luokitella kahteen ryhmään. Joko kappaleen liikkeessä ei tapahdu muutoksia (_tasainen liike_) tai sitten kappaleen liike muuttuu (_kiihtyvä liike_). Kiihtyväksi liikkeeksi luokitellaan myös liike, jossa liikesuunta muuttuu.

#figure(
  image("../images/motion/categories of motion.png", width: 80%),
  caption: [Liike voidaan luokitella sen mukaan tapahtuuko kappaleen liikkeessä muutoksia vai ei.]
)

#pagebreak()

== Tasainen liike

#important[Jos kappaleen liike on suoraviivaista ja kappale liikkuu yhtä pitkinä aikaväleinä yhtä pitkän matkan, kappaleen liike on *tasaista* eli kappale liikkuu *vakionopeudella*.]

On huomattava että tasainen liike on *malli*, jonka avulla kappaleen liikettä voidaan kuvata. Minkään kappaleen liike ei voi olla absoluuttisen tarkasti tasaista liikettä.

#figure(
  image("../images/motion/uniform motion.png", width: 85%), caption: [Leppäkerttu juoksee suoraviivaisesti viivoittimen reunaa myöden. Leppäkertun sijainnit on merkitty kuvaan sekunnin välein. ]
)<uniform_motion>

Kuvassa #fig_num(<uniform_motion>) on merkitty sekunnin välein, missä kohtaa viivoitinta leppäkerttu on. Voidaan havaita että ainakin likimain leppäkerttu liikkuu sekunnin välein yhtä pitkän matkan (n. 3 cm). Leppäkertun liikettä voidaan siis *mallintaa* tasaisena liikkeenä.


#figure(
  kind: image,
  grid(
  columns: (0.8fr, 1fr),
  gutter: 1em,
  [ 
    #set text(size: 8.5pt)

    #table(columns: (6em, 8em),
          stroke: 0.5pt,
          [*aika* 
          (s)],[*matka*  (cm)  ],
          [0], [0], 
          [1], [3,3], 
          [2], [6,2], 
          [3], [8,9], 
          [4], [12,2], 
          [5], [15,0], 
          [6], [17,8]
          )
        ],
    [
    #let data = (
      (0, 0),
      (1, 3.3),
      (2, 6.2),
      (3, 8.9),
      (4, 12.2),
      (5, 15.0),
      (6, 17.8),
    )
    #cplot(
      xmin: 0, xmax: 6,
      ymin: 0, ymax: 18,
      xtick-step: 1,
      xlabel: "aika (s)",
      ylabel: "matka (cm)",
      show-grid: "both",
      minor-grid-step: 1,
      axis-x-pos: "bottom",
      axis-y-pos: "left",
      (fn: x => 3*x, stroke: blue + 1.5pt),
      scatter(
        data,
        mark: "*",
        mark-fill: red,
        mark-stroke: red,
        mark-size: 0.15,
      ),
      width: 5,
      height: 5
      
    )
  ]), caption: [Leppäkertun kulkemat matkat taulukoituna. Taulukon arvot on piirretty koordinaatistoon. Pisteisiin on sovitettu suora eli liikettä on mallinnettu tasaisena liikkeenä.]
)


Leppäkerttuesimerkin perusteella voidaankin päätyä seuraavanlaiseen havaintoon:
#important[#align(center)[Tasaisen liikkeen kuvaaja on _aika-matka_–koordinaatistossa *suora*.]]

== Nopeuden määritys kuvaajasta

Kun kappaleen liike on tasaista, _aika-matka_–koordinaatistosta voidaan määrittää kappaleen nopeus valitsemalla mikä tahansa piste suoralta, kunhan suora kulkee *origon* kautta. 
#numbered-example(label: <determine_velocity_from_graph>)[
#figure(
  grid(
    columns: (1fr, 1fr),
    gutter: 0em,
    [
      #cplot(
      xmin: 0, xmax: 6,
      ymin: 0, ymax: 16,
      xtick-step: 1,
      xlabel: "aika (s)",
      ylabel: "matka tai sijainti (cm)",
      show-grid: "both",
      minor-grid-step: 1,
      axis-x-pos: "bottom",
      axis-y-pos: "left",
      (fn: x => 2.5*x, stroke: blue + 1.5pt),
      line-plot(
        ((4,0), (4, 10), (0, 10)), mark-size: 0, stroke: (paint: black, dash: "dashed")
      ),
      scatter(
        ((4, 10),),
        mark: "*",
        mark-fill: black,
        mark-stroke: black,
        mark-size: 0.1,
      ),
      width: 5,
      height: 5
      )
    ],[
      \
      
      #align(left)[
      $s = 10 "cm"$
      
      $t = 4 "s"$
        ]
      $
        v = s/t = frac(10 "cm", 4 "s")= 2.5 med "cm"/"s"
      $
      
      #align(left)[
      *Vinkki!*      
      Kannattaa aina valita *kiva piste#super[TM]*, eli suoralta piste, jonka koordinaatti on helppo lukea.
    ]
    ], 
  )
)<determine_velocity>
]
== Kappaleen liike koordinaatistossa

#grid(columns: (1fr, 1fr), gutter: 1.5em, [
Mikäli kappaleen liikettä halutaan kuvata täsmällisesti, ollaan kiinnostuneita siitä mikä kappaleen *sijainti* on tietyllä ajanhetkellä.

#important[Kappaleen *sijainnin* määrittämiseksi täytyy määritellä nollapiste eli *origo*, jonka suhteen kappaleen sijainti ilmoitetaan. ]

Kappaleen sijainti on siis koordinaatti jonkinlaisessa _valitussa_ koordinaatistossa. Matematiikan tunneilla koordinaatisto leijuu jonkinlaisessa abstraktiomaailmassa, fysiikan sovelluksissa koordinaatisto "lätkäistään" fysikaalisen systeemin päälle tarkoituksenmukaisesti. 



],[
  #figure(
    image("../images/motion/coordinate system.png"), caption: [Kaksiulotteisen liikkeen tapauksessa kappaleen sijainnin ilmoittamiseksi tarvitaan kaksi koordinaattiarvoa. Älä sekoita tätä kuvaa _aika-matka_–koordinaatiston kuvaajaan.]
  )
])

Jos liike on 2-ulotteista, kappaleen sijainnin määrittämiseksi tarvitaan kaksi koordinaattiarvoa. Kolmiulotteisen liikkeen tapauksessa tarvitaan kolme koordinaattiarvoa.
Tyydymme kuitenkin tarkastelemaan 1-ulotteista liikettä, eli suoraviivaista liikettä. Tällöin kappaleen koordinaatti ilmaisee kappaleen sijainnin ”lukusuoralla”.

Alla on esimerkkinä 1-ulotteisesta liikkeestä kahden leppäkertun juoksukilpailu. Kuvattaessa ilmiötä on luontevaa päättää, että *origo* on punaisen leppäkertun lähtöpiste.

#figure(pad(right: 3em,
  image("../images/motion/uniform motion two lady bugs.png",width: 85%),), caption: [Kaksi leppäkerttua ottaa juoksukilpailun. Mustalla leppäkertulla on 5 cm:n etumatka. Kuvassa on leppäkerttujen sijainnit *sekunnin välein* ensimmäisen 4 sekunnin aikana. ]

)
#figure(kind: image,
  grid(
  columns: (1fr, 1.4fr))[
    #set text(size: 9pt)
    #v(0.5em)

    #table(columns: (6em, 6em, 6em),
          stroke: 0.5pt,
          [*aika* \
          (s)],[ *punainen* (cm)  ], [*musta* (cm)],
          [0], [0], [5], 
          [1], [4], [8],
          [2], [8], [11],
          [3], [12], [14],
          [4], [16], [17],


          )


    
  ][
    #cplot(
      xmin: 0, xmax: 6,
      ymin: 0, ymax: 25,
      xtick-step: 1,
      ytick-step: 5,
      xlabel: "aika (s)",
      ylabel: "sijainti (cm)",
      show-grid: "both",
      minor-grid-step: 5,
      axis-x-pos: "bottom",
      axis-y-pos: "left",
      (fn: x => 4*x, stroke: blue + 1.5pt),
      (fn: x => 3*x + 5, stroke: blue + 1.5pt),
      scatter(
        ((0,0), (1,4), (2,8), (3,12), (4,16),),
        mark: "*",
        mark-fill: red,
        mark-stroke: red,
        mark-size: 0.12,
      ),
      scatter(
        ((0,5), (1,8), (2,11), (3,14), (4,17)),
        mark: "*",
        mark-fill: black,
        mark-stroke: black,
        mark-size: 0.12,
      ),
      width: 8,
      height: 8
    )
    
  ], caption: [Punaisen ja mustan leppäkertun sijainnit taulukoituna ja kuvaajana. Huomaa, että mustan leppäkertun liikettä kuvaava suora ei lähde origosta, sillä  sen sijainti ajanhetkellä 0 on 5 cm.  ]
)
== Nopeus tietyllä aikavälillä

Seuraavassa esitellään hieman täsmällisempi määritelmä nopeudelle:
#important[
  *Kappaleen nopeus tietyllä aikavälillä*:

  $
    "nopeus" = frac("kappaleen sijainnin muutos", "aikaväli") quad => quad v = frac(Delta s, Delta t)
  $
]

Aiemmin käytettiin termiä matka, nyt puhutaan täsmällisemmin kappaleen sijainnista. Käytämme tässä materiaalissa sijainnille tunnusta $s$. Lisäksi nyt tulee ensimmäistä kertaa vastaan matematiikassa yleisesti käytössä oleva symboli delta ($Delta$).

#important[*Delta* ($Delta$) *symboloi suureen muutosta*

Kun suureen tunnuksen eteen laitetaan symboli $Delta$, tällöin tarkoitetaan kyseisen suureen muutosta.

]
Esimerkiksi, jos tunnus $s$ tarkoittaa kappaleen _sijaintia_, tunnus $Delta s$ tarkoittaa _sijainnin muutosta._

#figure(
  image("../images/motion/uniform motion 2.png", width: 80%), caption: [Kuvassa 2 on leppäkertun sijainnit 2 sekunnin välein. Laskuesimerkissä #example-ref(<ladybug_velocity>) on laskettu leppäkertun nopeus aikavälillä 4...8 s.]
)<uniform_motion_2>
#pagebreak()
Tarkastellaan laskuesimerkkinä kuvan #fig_num(<uniform_motion_2>) tilannetta.
#numbered-example(label: <ladybug_velocity>)[
Leppäkertun nopeus aikavälillä 4...8 s:

sijainnin muutos: $Delta s = 14 "cm" - 8 "cm" = 6 "cm"$

aikaväli: $Delta t = 8 "s" - 4 "s" = 4 "s"$

nopeus:
$
  v = frac(Delta s, Delta t) = frac(6 "cm", 4 "s") =1.5 med "cm"/"s"  
$
Nokkela lukija huomaa, että leppäkertun liike on tasaista, joten tässä tilanteessa ei ole merkitystä millä aikavälillä nopeus määritetään.
]

#extra(title:"Suureen muutoksen laskeminen")[
  

  Olkoon kyseessä suure $a$. Suureen muutos tulisi periaatteessa aina laskea alkutilanteen ($a_("alku")$) ja lopputilanteen ($a_("loppu")$) avulla seuraavasti:
  
  $
  Delta a = a_("loppu") - a_("alku")
  $
  Näin suureen muutos on positiivinen, jos suure kasvaa ja negatiivinen, jos suure pienenee.  
  
]

\

== Nopeuden määritys kuvaajasta - yleinen tapaus
Tarkastellaan vielä, miten nopeus tietyllä aikavälillä määritetään kuvaajasta. Huomaa, että tällä menetelmällä voidaan määrittää nopeus myös tapauksissa, joissa kappaleen sijainti ajanhetkellä 0 ei ole origossa (vrt. esimerkki #example-ref(<determine_velocity_from_graph>)).
#numbered-example[

#grid(
  columns: (1fr, 1fr), gutter: 3em, [

  #cplot(
      ylabel-offset: (0.08, -0.07),
      xmin: 0, xmax: 6,
      ymin: 0, ymax: 16,
      xtick-step: 1,
      ytick-step: 2,
      xlabel: "aika (s)",
      ylabel: "sijainti (m)",
      show-grid: "both",
      minor-grid-step: 1,
      axis-x-pos: "bottom",
      axis-y-pos: "left",
      (fn: x => 2*x + 4, stroke: blue + 1.5pt),
      
      line-plot(
        ((1,6), (4, 6), (4, 12)), mark-size: 0, stroke: (paint: black, dash: "dashed")
      ),

      line-plot(((2, 4.5),),mark-size: 0, label: $Delta t = 3 "s"$),
      line-plot(((4.1, 8.5),),mark-size: 0, label: $Delta s = 6 "m"$),
      width: 6,
      height: 6
    )],[
       #h(1em)
       #align(left)[
          $Delta s = 6 "m"$
          
          $Delta t = 3 "s"$
        ]
        $
          v = frac(Delta s, Delta t) = frac(6 "m", 3 "s")= 2 med "m"/"s"
        $

      Huomaa, että kappaleen liike on tasaista, joten ei ole minkä aikavälin nopeuden määrittää.
      
        Kun määrität nopeuden tällä menetelmällä, yritä löytää aina kaksi kappaletta *kivoja pisteitä#super[TM]*!
      
      
])
]

#pagebreak()
#v(1em)
Edellistä menetelmää matematiikassa kutsutaan *kulmakertoimen* määrittämiseksi. Fysikaalinen tulkinta kulmakertoimelle on suureen kasvunopeuden määritys.
#v(1em)
#extra(title: "Kulmakertoimen avulla voidaan määrittää suureen kasvunopeus")[Kulmakerroin määritellään seuraavasti:

$
  k = frac(Delta y, Delta x)
$
#v(1em)
]


#v(1em)

#numbered-example(extra: true)[

Oheinen kuvaaja esittää miten Tier-sähköpotkulaudalla tehdyn matkan hinta riippuu matkaan käytetystä ajasta. Määritetään kuvaajasta *kulmakerroin* ($k$).

#grid(
    columns: (1fr, 1fr), gutter: 1.5em, [
  
    #cplot(
        xmin: 0, xmax: 10,
        ymin: 0, ymax: 4,
        xtick-step: 2,
        ytick-step: 1,
        ytick-label-step: 1,
        xlabel: "aika (min)",
        ylabel: "hinta (€)",
        show-grid: "both",
        minor-grid-step: 2,
        axis-x-pos: "bottom",
        axis-y-pos: "left",
        (fn: x => 0.25*x + 1, stroke: blue + 1.5pt),
        
        line-plot(
          ((4,2), (8, 2), (8, 3)), mark-size: 0, stroke: (paint: black, dash: "dashed")
        ),
  
        line-plot(((4.3, 1.6),),mark-size: 0, label: $Delta x = 4 "min"$),
        line-plot(((8.1, 2.3),),mark-size: 0, label: $Delta y = 1 "€"$),
        width: 6,
        height: 6
      )],[
          \
         Kulmakerroin:
          $
            k =frac(Delta y, Delta x)=frac(1 "€", 4 "min")= 0.25 med "€"/"min"
          $
        \
        Saadun tuloksen yksikköä tutkailemalla huomaa, että kulmakerroin on tässä tilanteessa sähköpotkulaudalla matkustamisen *minuuttihinta*.

        Huomaa, että tässä käytettiin _geneerisiä_ suureen tunnuksia $x$ ja $y$.
  ])
]

#pagebreak()

== Kiihtyvä liike

Aiemmat osiot käsittelivät ainoastaan tasaista liikettä. Nyt siirrämme mielenkiintomme liikkeen yleisempään lajiin, joka on nimeltään kiihtyvä liike.

#important[*Kiihtyvä liike* on yleisnimitys seuraavalle kolmelle tapaukselle:
-	Kappaleen nopeus kasvaa
-	Kappaleen nopeus pienenee
-	Kappaleen liikesuunta muuttuu
]





== Kiihtyvä liike koordinaatistossa

#important[
  #align(center)[Kiihtyvän liikkeen kuvaaja _aika-matka_-koordinaatistossa on *käyrä*.]
]
#figure(
  

columns(2)[
  #align(center)[*tasainen liike*]
  
  #cplot(
        xmin: 0, xmax: 10,
        ymin: 0, ymax: 10,
        xtick-step: 20,
        ytick-step: 20,
        xtick-labels: (),
        ytick-labels: (),
        show-origin: false,
        xlabel: "aika",
        ylabel: "matka / sijainti",
        show-grid: "both",
        minor-grid-step: 1,
        axis-x-pos: "bottom",
        axis-y-pos: "left",
        (fn: x => 1*x, stroke: blue + 1.5pt, domain: (0,9.5)),
    

        width: 4,
        height: 4
      )
  #colbreak()
  #align(center)[*kiihtyvä liike (nopeus kasvaa)*]
  
  #cplot(
        xmin: 0, xmax: 10,
        ymin: 0, ymax: 10,
        xtick-labels: (),
        ytick-labels: (),
        show-origin: false,
        xtick-step: 20,
        ytick-step: 20,
        xlabel: "aika",
        ylabel: "matka / sijainti",
        show-grid: "both",
        minor-grid-step: 1,
        axis-x-pos: "bottom",
        axis-y-pos: "left",
        (fn: x => 0.1*calc.pow(x, 2), stroke: blue + 1.5pt),
    

        width: 4,
        height: 4
      )
],caption: [Tasaisen liikkeen kuvaaja on aika-matka–koordinaatistossa suora, kun taas kiihtyvän liikkeen kuvaaja on käyrä.])

Alla olevassa kuvassa on havainnollisettu sitä, miten aika-matka—koordinaatiston kuvaajasta voidaan päätellä, että kyseessä on kiihtyvä liike.
#grid(columns: (1fr, 1fr), gutter: 1em)[
#figure(
  cplot(
        xmin: 0, xmax: 10,
        ymin: 0, ymax: 10,
        xtick-step: 20,
        ytick-step: 20,
        xtick-labels: (),
        ytick-labels: (),
        show-origin: false,
        xlabel: "aika",
        ylabel: "matka / sijainti",
        show-grid: "both",
        minor-grid-step: 1,
        
        axis-x-pos: "bottom",
        axis-y-pos: "left",
        (fn: x => 0.1*calc.pow(x, 2), stroke: blue + 1.5pt),
        line-plot(
          ( (1, 0.1),(3, 0.1),
            (3,0.9), (5, 0.9), (5, 2.5),
            (7, 2.5), (7, 4.9), (9, 4.9), (9,8)
        
        ), mark-size: 0, stroke: (paint: black, dash: "dashed")
        ),

        width: 4,
        height: 4
      ), caption: [Mikäli tarkastellaan saman pituisia aikavälejä huomataan, että aikaväleinä kappaleen kulkema matka kasvaa. Voidaan siis päätellä, että kappaleen nopeus kasvaa.]
)
][
  #figure(
    [
    #v(3em)
    #image("../images/motion/accelerating lady bug.png")
    #v(2.4em)
    ],caption: [Leppäkertun sijainnit tasaisin väliajoin kun leppäkertun liike on kiihtyvää. Huomataan jälleen, että yhtä pitkinä aikaväleinä kuljettu matka kasvaa nopeuden kasvaessa. ]
  )
]
#extra(title: "Miksi liikesuunnan muutos on kiihtyvää liikettä?")[#set text(size: 10pt)
  
  Jos tarkkoja ollaan, kappaleen nopeus on *vektorisuure*: nopeudella on *suuruus* ja *suunta*. Jos liikkeen suunta muuttuu, nopeusvektorin suunta muuttuu, ts. nopeus muuttuu. Näin ollen myös se, että kappaleen liikesuunta muuttuu, luokitellaan kiihtyvyydeksi. Tässä materiaalissa kuitenkin nopeutta on käsitelty ainoastaan *skalaarisuureena*, eli suureena, jolla on vain yksi ominaisuus, suuruus. 
]
#figure(
  cplot(
        xmin: 0, xmax: 6,
        ymin: 0, ymax: 14,
        xtick-step: 1,
        ytick-step: 2,
        //xtick-labels: (),
        //ytick-labels: (),
        show-origin: false,
        xlabel: "aika",
        ylabel: "sijainti",
        show-grid: "both",
        minor-grid-step: 1,
        
        axis-x-pos: "bottom",
        axis-y-pos: "left",
        (
        // Funktiot by ChatGPT
        fn: x => 3 * calc.pow(x / 2, 4),
        domain: (0, 2),
        ),
        
        (
          // Vakionopeus
          fn: x => 3 + 6 * (x - 2),
          domain: (2, 3),
        ),
        
        (
          // Hidastuva liike: liittyy suoraan kohdassa x = 3
          // ja muuttuu vaakasuoraksi kohdassa x = 4
          fn: x => {
            let u = x - 3
            2 * calc.pow(u, 3) - 6 * calc.pow(u, 2) + 6 * u + 9
          },
          domain: (3, 4),
        ),
        
        (
          // Kappale paikallaan
          fn: x => 11,
          domain: (4, 6),
        ),
        line-plot(
          ( (2, 0),(2, 15),), mark-size: 0, stroke: (paint: black, dash: "dashed")
        ),
        line-plot(
          ( (3, 0),(3, 15),), mark-size: 0, stroke: (paint: black, dash: "dashed")
        ),
        line-plot(
          ( (4, 0),(4, 15),), mark-size: 0, stroke: (paint: black, dash: "dashed")
        ),
        line-plot(((0.2, 6.3),),mark-size: 0, label: "     kiihtyvä liike \n (nopeus kasvaa)"),
        line-plot(((2.0, 8.8),),mark-size: 0, label: " tasainen\n     liike"),
        line-plot(((3.1, 11),),mark-size: 0, label: "kiihtyvä \n   liike"),
        line-plot(((3.0, 6.5),),mark-size: 0, label: "(nopeus \npienenee)"), 
        line-plot(((4.4, 6.5),),mark-size: 0, label: "kappale on \npaikoillaan"),
        width: 11,
        height: 5.5,
      ), caption: [Esimerkkinä erään kappaleen liikettä esittävä kuvaaja _aika-matka_-koordinaatistossa. Huomaa, että ”hidastuva” liike luokitellaan myös kiihtyväksi liikkeeksi.]
)

== Kiihtyvyys
Kiihtyvyys on suure, joka ilmoittaa *kuinka paljon kappaleen nopeus muuttuu yhtä aikayksikköä kohti*. Kiihtyvyyden tunnus on $a$ (acceleration).

#important[
  *Kiihtyvyys* on määritelty seuraavasti:
  $
    a = frac(Delta v, Delta t ),
  $
  missä $Delta v$ on nopeuden muutos ja $Delta t$ aikaväli.
  
  
]

Suure kiihtyvyys ja erityisesti sen SI-järjestelmän mukainen yksikkö on alkuun hieman haastava ymmärtää. Tarkastelemme ensin suuretta käyttäen hyväksi arkipäiväisempiä yksiköitä.

#numbered-example[
  Auto lähtee paikoiltaan liikkeelle ja saavuttaa nopeuden 100 km/h viiden sekunnin aikana. Lasketaan auton kiihtyvyys.

  Nopeuden muutos: $Delta v = 100 med"km"/"h" - 0 med "km"/"h" = 100 thin "km"/"h"$
  
  Aikaväli: $Delta t = 5 "s"$

  $
    a = frac(Delta v, Delta t) = frac(100 "km/h", 5 "s") = 20 med frac("km/h", "s")
  $
]
Onpas merkillisen näköinen yksikkö! Yksikköä tutkailemalla kuitenkin voi huomata, että saatu kiihtyvyyden arvo tarkoittaa, että *auton nopeus kasvaa 20 km/h yhden sekunnin aikana.*

Jos ymmärsi edellisen, voi ymmärtää myös kiihtyvyyden SI-järjestelmän mukaisen yksikön:

#important[
  *Kiihtyvyyden SI-järjestelmän yksikkö* on _metriä sekunnissa per sekunti_:
  
  $
    frac("m/s","s")
  $
]


Kiihtyvyyden SI-järjestelmän yksikkö kuitenkin kirjoitetaan useimmiten sen matemaattisesti yhtäpitävässä muodossa, joka on esitelty alla.





#v(1em)

#important[*Kiihtyvyyden SI-järjestelmän yksikön* eri esitystavat:

$
  frac("m/s", "s") = frac("m", med med "s"^2 )
  
$
  
]


#v(1em)
#numbered-example[
  Auto liikkuu nopeudella 10 m/s. Autoilija aikoo ohittaa edellä kulkevan auton ja autoilija painaa kaasua. 3,5 sekunnin kuluttua auton nopeus on 15 m/s. Lasketaan auton kiihtyvyys.

  $Delta v = 15 "m/s"-10 "m/s" = 5 "m/s"$ 
  
  $Delta t = 3.5 "s"$

  $
    a = frac(Delta v, Delta t) = frac(5 "m/s", 3.5 "s") = 1.4285... frac("m", med med "s"^2 ) approx 1.4 frac("m", med med "s"^2 ) 
  $
  Tuloksen mukaan auton nopeus siis kasvaa (keskimäärin) 1,4 m/s jokaisen sekunnin aikana.
]

#v(1em)

#extra(title: "Miten kiihtyvyyden yksiköt vastaavat toisiaan?")[

  
  Aloitetaan laventamalla sekunnilla, jonka seurauksena osoittajassa sekunnit supistuvat.
  $
    attach(frac(frac("m", "s"), "s"), tl: "s)") = frac("s" dot "m"/"s", "s" dot "s") = frac("m", med  med "s"^2 )
  $
]
#v(1em)
#extra(title: "Fun fact!")[

  #grid(columns: (2.5fr, 1fr), gutter: 1em, [
  #v(0.5em)
  Miksi $Delta$, eli kreikan kielen iso d, on valittu aikoinaan kuvaamaan suureen muutosta#footnote[...älä sekoita tätä suomalaiseen laulajalegendaan (Iso D eli Danny)]? Oletettavasti, koska jonkin suureen muutos on yhtä suuri kuin kahden suuren arvon erotus, joka on englanniksi _difference_ ja latinaksi _differentia_. 
  
  Delta taas tarkoittaa monessa kielessä _suistoa_, eli jokimuodostelmaa jonka jotkin isot joet tekevät laskeutuessaan mereen. Suisto on nimetty kreikan kielen kirjaimen mukaan. Kuvasta ehkä huomaat samankaltaisuuden kirjaimen ja luonnonmuodostelman välillä.], [


  #image("../images/motion/delta river.png", width: 100%)])
  
]

#pagebreak()

== Tasaisesti kiihtyvä liike 

#v(1em)
#important[
   Kun kappaleen nopeus kasvaa tai pienenee saman pituisina aikaväleinä yhtä paljon, kyseessä on *tasaisesti kiihtyvä liike*. Tällöin kappaleen *kiihtyvyys on vakio*.
]
Tasaisesti kiihtyvä liike on kiihtyvän liikkeen erityistapaus. Esimerkiksi putoavan kappaleen liike, mikäli kappaleeseen vaikuttava ilmanvastus ei ole merkittävän iso#footnote[toisin sanoen, kappaleella on melko pieni pinta-ala suhteessa sen massaan ja kappaleen nopeus ei ole vielä kovin suuri.], on tasaisesti kiihtyvää liikettä.

_Aika-matka_-koordinaatiston kuvaajasta ei voida ainakaan silmämääräisesti nähdä onko kyseessä tasaisesti kiihtyvä liike. Sen sijaan, mikäli kyseessä on aika-nopeus-koordinaatisto, kyseessä on suora.

#important[
  Tasaisesti kiihtyvän liikkeen kuvaaja _aika-nopeus_–koordinaatistossa on *suora*.
]

#v(1em)




#numbered-example[
  Määritetään *_aika-nopeus_–koordinaatiston* kuvaajasta kappaleen kiihtyvyys.
  #grid(
    columns: (1fr, 1fr), gutter: 1.5em, [
  
    #cplot(
        xmin: 0, xmax: 8,
        ymin: 0, ymax: 20,
        xtick-step: 1,
        ytick-step: 2,
        ylabel: "nopeus (m/s)",
        xlabel: "aika (s)",
        show-grid: "both",
        minor-grid-step: 1,
        axis-x-pos: "bottom",
        axis-y-pos: "left",
        (fn: x => 2*x + 2, stroke: blue + 1.5pt),
        
        line-plot(
          ((2,6), (5, 6), (5, 12)), mark-size: 0, stroke: (paint: black, dash: "dashed")
        ),
  
        line-plot(((2.6, 4.3),),mark-size: 0, label: $Delta t = 3 "s"$),
        line-plot(((5.2, 8),),mark-size: 0, label: $Delta v = 6 med "m/s" $),
        width: 6,
        height: 6
      )],[
          \
         $Delta v = 6 "m/s"$ 
  
         $Delta t = 3 "s"$
          
         \
        Kiihtyvyys:
          $
          a = frac(Delta"v", Delta"t") = frac(6 "m/s", 3 "s") = 2 frac("m", med med "s"^2 ) 
          $
        \
        Muistathan että tätä metodia kutsuttiin yleisesti *kulmakertoimen* määrittämiseksi.
  ])
  
]<using_symbols_page>

== Esimerkkejä suureen kasvunopeuden määrittämisestä

#numbered-example(title: "Lämpenemisnopeus", label: <using_symbols>, extra: true)[
  Tutkittiin vedenkeittimessä olevan veden lämpötilan muuttumista. Ajanhetkellä 10 s vedenkeitin kytkettiin päälle. Lasketaan veden keskimääräinen lämpenemisnopeus aikavälillä 10 ... 60 s.

  #v(0.8em)
  
  Merkitään lämpötilan kasvunopeutta tunnuksella $r$ (engl. _*rate* of temperature change_), lämpötilaa tunnuksella $T$ (engl. _temperature_) ja aikaa tunnuksella $t$.

  #grid(columns: (1fr,1fr))[
  #v(0.8em)
  Lämpötilan muutos:
  
  $Delta T = "100" thin degree"C" - "20" degree"C" = 80 thin degree"C" $

  #v(0.8em)
  
  Aikaväli: 
  
  $Delta t = 60 "s" - 10 "s" = 50 "s"$
  
  #v(0.8em)
  
  Lämpötilan kasvunopeus:
  $
    r = frac(Delta T, Delta t) = frac(80 thin degree"C", "50 s") = 1.6 frac(degree"C ", "s")
  $
  ][
  #v(0.3em)
  #cplot(
      xmin: 0, xmax: 70,
      ymin: 0, ymax: 110,
      xtick-step: 10,
      ytick-step: 10,
      xlabel: [aika (s)],
      ylabel: [lämpötila ($degree$C)],
      show-grid: "both",
      minor-grid-step: 1,
      axis-x-pos: "bottom",
      axis-y-pos: "left",
      width: 6,
      height: 5.5,
      (fn: t => {
        if t <= 10 {
          20
        } else if t >= 60 {
          100
        } else {
          let u = (t - 10) / 50
          20 + 80 * u * u * (3 - 2 * u)
        }
      }, domain: (0.5, 70))
      )
    ]
    
]
#v(1em)
#numbered-example(title: "Mäyriksen kasvunopeus",extra: true)[
  Mäyräkoiran painoi 1 kuukauden ikäisenä 600 g. Puolen vuoden ikäisenä mäyräkoira painoi 2,5 kg. Lasketaan mäyräkoiran keskimääräinen kasvunopeus tällä aikavälillä yksikössä grammaa per kuukausi.

  Merkitään kasvunopeutta tunnuksella $g$ (*growth* rate), painoa tunnuksellla $m$ ja aikaa tunnuksella $t$.

  Painon muutos:

  $Delta m = 2500 "g" - 600 "g" = "1 900 g"$
  
  #v(0.8em)

  Aikaväli:

  $Delta t  = "6 kk" - "1 kk" = "5 kk" $
  #v(0.8em)
  Kasvunopeus:

  $
  g = frac(Delta m, Delta t) = frac("1 900 g", "5 kk") = 380 thin frac("g", "kk")
  $
  #v(1em)
]

#pagebreak()