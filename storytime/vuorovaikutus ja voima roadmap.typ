#import "../roadmap.typ": roadmap

#let c = (
  (
    q: [Miten liike luokitellaan?],
    a: [
        - Kun kappaleen liike on *tasaista*, kappaleen nopeus ja liikesuunta eivät muutu tai kappale on paikoillaan.
        
        - Kun kappaleen liike on *kiihtyvää*, kappaleen nopeus ja/tai liikesuunta muuttuu.
    ],
  ),
  (
    q:[Mikä saa aikaan muutoksen kappaleen liikkeessä?],
    a: [
    
    Kappaleen liike voi muuttua vain, kun kappale on *vuorovaikutuksessa* jonkin toisen kappaleen kanssa.]
  ),
  (
    q: [Minkä suureen avulla vuorovaikutusta kuvataan?],
    a: [Vuorovaikutuksessa olevat kappaleet kohdistavat toisiinsa *voimat*. Voimalla on suuruus ja suunta. Voima voidaan esittää voimanuolen avulla.
    
    Voiman tunnus on $F$ ja yksikkö newton (N). ],
  ),
  
  (
    q: [Jos kaksi kappaletta on vuorovaikutuksessa, kuinka suuret voimat ne kohdistavat toisiinsa?],
    a: [*Newtonin 3. laki*: Vuorovaikutuksessa olevat kappaleet kohdistavat toisiinsa aina voimat, jotka ovat *yhtä suuret* mutta vastakkaissuuntaiset. Näitä voimia kutsutaan toistensa vastavoimiksi. ]
  ),
  
  
  (
    q: [Mitä jos kappale on vuorovaikutuksessa useamman kappaleen kanssa?], a: [Jos kappale on vuorovaikutuksessa useamman kappaleen kanssa, kappaleeseen vaikuttaa useampi voima. Näistä voimista muodostuu kappaleeseen vaikuttava *kokonaisvoima* ($F_("kok")$). ]
  ),(
    q: [Millaista kappaleen liike on, jos kokonaisvoima \ 
    on nolla?],
    a: [*Newtonin 1. laki*: Jos kokonaisvoima on 0, eli $F_("kok") = 0$, kappaleen liike on *tasaista* eli kappale pysyy paikallaan tai jatkaa liikettään vakionopeudella ja suoraviivaisesti.]
  ),
  
  
  
  (
    q: [Entä jos kokonaisvoima _ei ole_ nolla?],
    a: [
    
    *Newtonin 2. laki*: Jos kokonaisvoima _ei ole_ nolla, eli $F_("kok") != 0$, kappaleen liike on *kiihtyvää*.
    ]
  ), (
    q: [Kokonaisvoima saa siis aikaan liikkeen muutoksen (kiihtyvyyden). Mistä muutoksen suuruus riippuu?],
    a: [- Mitä suurempi kokonaisvoima on, sitä suuremman muutoksen liikkeessä (eli kiihtyvyyden) kokonaisvoima saa aikaan.
    - Mistä suurempi kappaleen *massa*, sitä pienempi liikkeen muutos (kiihtyvyys) on.
  ]
  ),
  (
    q:[Miten voima oikeastaan on täsmällisesti määritelty?],
    a: [*Newtonin 2. lain* matemaattinen esitystapa määrittelee voiman suureena: 
    
    $
    F_("kok") = m dot a
    
    $]
  ), (
    q: [Miten kappaleen paino voidaan laskea?],
    a: [Newtonin 2. lain matemaattisen muodon perusteella kappaleen *paino*
    $
      G = m dot g, 
    $
    missä $g$ on *putoamiskiihtyvyys* ja $m$ kappaleen massa. Maapallolla putoamiskiihtyvyys merenpinnan tasolla on n. 10 m/s#super[2]
  ]
  ), (
    q: [Entä kitka, ilmanvastus tai vierintävastus?],
    a: [
      
      Kitka, ilmanvastus ja muut yksittäiset voimat esitellään tässä materiaalissa vain käsitteinä. 
      
    
    ]
  ), (
    q: [Mitä jos voima ei vaikutakaan tiettyyn kappaleen pisteeseen vaan tietyn suuruiseen pintaan?],
    a: [*Paine* ($p$) on suure, joka kuvaa sitä kuinka suuri voima kohdistuu yhtä pinta-alayksikköä kohti. Paineen määritelmä:
    $
      p = F/A,
    $
    missä $A$ on pinta-ala. Paineen yksikkö on N/m#super[2] eli pascal (Pa). 

    Kaasuissa ja nesteissä vallitsee joka pisteessä tietyn suuruinen paine.
  ]
  ), (
    q: [Mitä vaikutuksia kaasun ja nesteen paineella on?],
    a: [Kaasu tai neste kohdistaa pintaan pintaa vastaan kohtisuoran voiman. Pintaan kohdistuva voima on seuraus nesteen tai kaasun paineesta.
  
    Paine-erot nesteessä tai kaasussa aiheuttavat ylöspäin suuntautuvan voiman, *nosteen*.
    ]
  )
)

#let c-simple-suomi = (
  (
    q: [Miten liike luokitellaan?],
    a: [
      - Liike on *tasaista*, kun nopeus ja liikkeen suunta eivät muutu. 
      
      - Liike on *kiihtyvää*, kun nopeus tai liikkeen suunta muuttuu.
    ],
  ),

  (
    q: [Mikä voi muuttaa kappaleen liikettä?],
    a: [
      Kappaleen liike voi muuttua vain, kun kappale on *vuorovaikutuksessa* toisen kappaleen kanssa.
    ]
  ),

  (
    q: [Millä suureella vuorovaikutusta kuvataan?],
    a: [
      Suure *voima* mittaa vuorovaikutuksen suuruutta.

      Voimalla on suuruus ja suunta. Voima voidaan esittää voimanuolen avulla.

      Voiman tunnus on $F$ ja yksikkö on newton (N).
    ],
  ),

  (
    q: [Jos kaksi kappaletta on vuorovaikutuksessa, millaiset voimat ne kohdistavat toisiinsa?],
    a: [
      *Newtonin 3. laki*: Kappaleet kohdistavat toisiinsa yhtä suuret voimat.

      Näitä voimia kutsutaan  vastavoimiksi.
    ]
  ),

  (
    q: [Mitä tapahtuu, jos kappale on vuorovaikutuksessa usean kappaleen kanssa?],
    a: [
      Kappaleeseen vaikuttaa silloin monta voimaa.

      Kaikki kappaleeseen vaikuttavat voimat muodostavat yhdessä *kokonaisvoiman* ($F_("kok")$).
    ]
  ),

  (
    q: [Millaista kappaleen liike on, jos kokonaisvoima \
    on nolla?],
    a: [
      *Newtonin 1. laki*: Jos kokonaisvoima on nolla, eli $F_("kok") = 0$, liike ei muutu.

      Kappale pysyy paikallaan tai liikkuu vakionopeudella ja suoraan (*tasainen* liike).
    ]
  ),

  (
    q: [Entä jos kokonaisvoima _ei ole_ nolla?],
    a: [
      *Newtonin 2. laki*: Jos kokonaisvoima ei ole nolla, eli $F_("kok") != 0$, kappaleen liike muuttuu.

      Kappaleen liike on silloin *kiihtyvää*.
    ]
  ),

  (
    q: [Mistä liikkeen muutoksen suuruus riippuu?],
    a: [
      - Mitä suurempi kokonaisvoima on, sitä suurempi kiihtyvyys on.
      
      - Mitä suurempi kappaleen *massa* on, sitä pienempi kiihtyvyys samalla voimalla syntyy.
    ]
  ),

  (
    q: [Miten voima määritellään tarkasti?],
    a: [
      *Newtonin 2. laki* voidaan kirjoittaa kaavana:

      $
      F_("kok") = m dot a
      $

      Kokonaisvoima on siis kappaleen massa kertaa kappaleen kiihtyvyys.
    ]
  ),

  (
    q: [Miten kappaleen paino voidaan laskea?],
    a: [
      Kappaleen *paino* voidaan laskea kaavalla

      $
      G = m dot g,
      $

      missä $m$ on kappaleen massa ja $g$ on putoamiskiihtyvyys.

      Maapallolla putoamiskiihtyvyys on noin 10 m/s#super[2].
    ]
  ),

  (
    q: [Entä kitka, ilmanvastus ja vierintävastus?],
    a: [
      Kitka, ilmanvastus, vierintävastus ja muut yksittäiset voimat esitellään tässä materiaalissa vain käsitteinä.
    ]
  ),

  (
    q: [Mitä tapahtuu, jos voima kohdistuu pintaan?],
    a: [
      *Paine* ($p$) kertoo, kuinka suuri voima kohdistuu tietylle neliömetrin suuruiselle pinta-alalle.

      Paine lasketaan kaavalla

      $
      p = F/A,
      $

      missä $F$ on voima ja $A$ on pinta-ala neliömetreinä.

      Paineen yksikkö on N/m#super[2] eli _newtonia neliömetriä kohti_. Toinen nimi tälle yksikölle on pascal (Pa).

      Nesteessä ja kaasussa on paine kaikkialla.
    ]
  ),

  (
    q: [Mitä nesteen ja kaasun paine aiheuttaa?],
    a: [
      Neste tai kaasu kohdistaa pintaan voiman.

      Nesteessä ja kaasussa paine aiheuttaa ylöspäin suuntautuvan voiman. Tätä voimaa kutsutaan *nosteeksi*.

      Noste saa esimerkiksi veneen kellumaan.
    ]
  )
)

#let c-en = (
  (
    q: [What are the categories of motion?],
    a: [
        - When an object's motion is *uniform*, its speed and direction of motion do not change, or the object remains at rest.
        
        - When an object's motion is *accelerated*, its speed and/or direction of motion changes.
    ],
  ),
  (
    q: [What causes a change in an object's motion?],
    a: [
    
    An object's motion can change only when the object is *interacting* with another object.]
  ),
  (
    q: [What quantity is used to describe an interaction?],
    a: [Objects that interact with each other exert *forces* on each other. A force has both magnitude and direction.
    
    The symbol for force is $F$, and its unit is the newton (N). ],
  ),
  
  (
    q: [If two objects interact, how large are the forces they exert on each other?],
    a: [*Newton's 3rd law*: Interacting objects always exert forces on each other that are *equal in magnitude* but opposite in direction. These forces are called an action–reaction pair. ]
  ),
  
  
  (
    q: [What if an object interacts with several other objects?], 
    a: [If an object interacts with several other objects, several forces act on it. Together, these forces form the *net force* acting on the object ($F_("sum")$). ]
  ),
  (
    q: [What is the motion of an object like if the net force \ 
    is zero?],
    a: [*Newton's 1st law*: If the net force is zero, i.e. $F_("sum") = 0$, the object's motion is *uniform*: the object remains at rest or continues moving at constant speed in a straight line.]
  ),
  
  
  
  (
    q: [What if the net force _is not_ zero?],
    a: [
    
    *Newton's 2nd law*: If the net force _is not_ zero, i.e. $F_("sum") != 0$, the object's motion is *accelerated*.
    ]
  ), 
  (
    q: [The net force causes a change in motion (acceleration). What determines the magnitude of this change?],
    a: [
      #v(0.5em)
      - The greater the net force, the greater the change in motion (i.e. acceleration) it produces.

      
      - The greater the object's *mass*, the smaller the change in motion (acceleration).
      #v(0.5em)
    ]
  ),
  (
    q: [How exactly is force defined?],
    a: [The mathematical form of *Newton's 2nd law* defines force as a physical quantity: 
    
    $
    F_("sum") = m dot a
    
    $]
  ), 
  (
    q: [How can the weight of an object be calculated?],
    a: [Based on the mathematical form of Newton's 2nd law, the *weight* of an object is
    $
      G = m dot g, 
    $
    where $g$ is the *acceleration due to gravity* and $m$ is the mass of the object. Near sea level on Earth, the acceleration due to gravity is approximately 10 m/s#super[2].
  ]
  ), 
  (
    q: [What about friction, air resistance, or rolling resistance?],
    a: [
      
      Friction, air resistance, and other individual forces are introduced in this material only as concepts. 
      
    
    ]
  ), 
  (
    q: [What if a force does not act at a single point, but over a surface of a certain area?],
    a: [*Pressure* ($p$) is a quantity that describes how much force acts per unit area. Pressure is defined as
    $
      p = F/A,
    $
    where $A$ is the area. The unit of pressure is N/m#super[2], or pascal (Pa). 

    At every point in a gas or liquid, there is a certain pressure.
  ]
  ), 
  (
    q: [What effects does pressure in gases and liquids have?],
    a: [A gas or liquid exerts a force on a surface that is perpendicular to the surface. The force acting on the surface is a consequence of the pressure of the liquid or gas.
  
    Pressure differences in a liquid or gas cause an upward force called *buoyancy*.
    ]
  )
)

#let c-pg = (
  (
    q: [Quais são as categorias do movimento?],
    a: [
      - Quando o movimento de um corpo é *uniforme*, a sua velocidade e a direção do movimento não mudam, ou o corpo permanece em repouso.
      - Quando o movimento de um corpo é *acelerado*, a sua velocidade e/ou a direção do movimento mudam.
    ],
  ),
  (
    q: [O que provoca uma mudança no movimento de um corpo?],
    a: [
      O movimento de um corpo só pode mudar quando o corpo está em *interação* com outro corpo... como o meu dedo!
    ],
  ),
  (
    q: [Que grandeza é usada para descrever uma interação?],
    a: [
      Corpos que interagem entre si exercem *forças* uns sobre os outros. Uma força tem módulo e direção. O símbolo da força é $F$ e a sua unidade é o newton (N).
    ],
  ),
  (
    q: [Se dois corpos interagem, qual é o módulo das forças que exercem um sobre o outro?],
    a: [
      *3.ª lei de Newton*: Corpos que interagem entre si exercem sempre forças de *igual módulo* e de sentidos opostos. Essas forças formam um par ação–reação.
    ],
  ),
  (
    q: [E se um corpo interagir com vários outros corpos?],
    a: [
      Se um corpo interagir com vários outros corpos, várias forças atuam sobre ele. Juntas, essas forças formam a *força resultante* que atua sobre o corpo ($F_("tot")$).
    ],
  ),
  (
    q: [Como é o movimento de um corpo se a força resultante \
    for igual a zero?],
    a: [
      *1.ª lei de Newton*: Se a força resultante for igual a zero, isto é, $F_("tot") = 0$, o movimento do corpo é *uniforme*: o corpo permanece em repouso ou continua a mover-se com velocidade constante em linha reta.
    ],
  ),
  (
    q: [E se a força resultante _não for_ igual a zero?],
    a: [
      *2.ª lei de Newton*: Se a força resultante _não for_ igual a zero, isto é, $F_("tot") != 0$, o movimento do corpo é *acelerado*.
    ],
  ),
  (
    q: [A força resultante provoca, portanto, uma mudança no movimento. De que depende a intensidade dessa mudança?],
    a: [
      - Quanto maior for a força resultante, maior será a mudança no movimento (isto é, a aceleração) que ela provoca.

      - Quanto maior for a *massa* do corpo, menor será a mudança no movimento (aceleração).
    ],
  ),
  (
    q: [Como é definida exatamente a força?],
    a: [
      A forma matemática da *2.ª lei de Newton* define a força como uma grandeza física:

      $
      F_("tot") = m dot a
      $
    ],
  ),
  (
    q: [Como se pode calcular o peso de um corpo?],
    a: [
      Com base na forma matemática da 2.ª lei de Newton, o *peso* de um corpo é

      $
      G = m dot g,
      $

      onde $g$ é a *aceleração da gravidade* e $m$ é a massa do corpo. Ao nível do mar, na Terra, a aceleração da gravidade é aproximadamente 10 m/s#super[2].
    ],
  ),
  (
    q: [E quanto ao atrito, à resistência do ar ou à resistência ao rolamento?],
    a: [
      O atrito, a resistência do ar e outras forças individuais são apresentados neste material apenas como conceitos.
    ],
  ),
  (
    q: [E se uma força não atuar num único ponto, mas sobre uma superfície com uma determinada área?],
    a: [
      A *pressão* ($p$) é uma grandeza que descreve quanta força atua por unidade de área. A pressão é definida por

      $
      p = F/A,
      $

      onde $A$ é a área. A unidade de pressão é N/m#super[2], ou pascal (Pa).

      Em cada ponto de um gás ou líquido existe uma determinada pressão.
    ],
  ),
  (
    q: [Que efeitos tem a pressão nos gases e nos líquidos?],
    a: [
      Um gás ou líquido exerce sobre uma superfície uma força perpendicular à superfície. A força que atua sobre a superfície é uma consequência da pressão do líquido ou do gás.

      Diferenças de pressão num líquido ou gás provocam uma força dirigida para cima, chamada *força de empuxo*.
    ],
  ),
)

#roadmap(
  [Vuorovaikutus ja voima],
  c,
  mode: "answers",

)
#pagebreak()

#roadmap(
  [Interaction and Force],
  c-en,
  mode: "answers",

)
#pagebreak()

#roadmap(
  [Interação e força],
  c-pg,
  mode: "answers",

)
#pagebreak()

#roadmap(
  [Vuorovaikutus ja voima: Selkosuomi],
  c-simple-suomi,
  mode: "answers",

)
