#let electricity-roadmap = (
  (
    q: [Mitä sähkövirta on? Mitä sähkövirran synnyt-tämiseksi tarvitaan?],
    a: [*Sähkövirta* on sähkövarausten liikettä. Sähkövirta vaatii suljetun virtapiirin ja virtalähteen.  
    
    Sähkövirran yksikkö on *ampeeri* (A).],
  ), (
    q:[Mistä virtapiiri koostuu? Miten komponentteja voidaan kytkeä toisiinsa?],
    a: [Virtapiiri koostuu virtalähteestä, johtimista ja komponenteista. Komponentteja voidaan kytkeä sarjaan ja rinnan.]
  ),
  (
    q: [Mikä saa sähkövirran aikaan?],
    a: [Virtapiirin napojen välinen *jännite* eli lähdejännite saa aikaan sähkövirran suljetussa virtapiirissä. Yleisemmin jännite on virtapiirissä kahden pisteen välinen ominaisuus.
    
    Jännitteen yksikkö on *voltti* (V).],
  ),
  (
    q: [Mikä vaikuttaa sähkövirran suuruuteen?],
    a: [Mitä suurempi lähdejännite on, sitä suurempi sähkövirta virtapiirissä kulkee. Mitä suurempi virtapiirin *kokonaisresistanssi* on, sitä pienempi sähkövirta virtapiirissä kulkee.],
  ),
  (
    q: [Miten sähkövirta, jännite ja resistanssi riippuvat toisistaan?],
    a: [
      *Ohmin laki* määrittelee resistanssin:
      $ R = U / I $
      Ohmin laki kuvaa täsmällisesti, miten jännite, sähkövirta ja resistanssi riippuvat toisistaan. 
      
      Resistanssin yksikkö on *ohmi* ($Omega$)
    ],
  ),
  (
    q: [Miten virtapiirin kokonais-resistanssi lasketaan?],
    a: [

    Vastusten sarjaankytkentä, kun vastuksia on $n$ kappaletta:
    $
      R_("kok") = R_1 + R_2 + ... + R_n
    $
    Vastusten rinnankytkentä, kun vastuksilla on yhtä suuret resistanssit:
    $
      R_("kok") = R/n
    $
    ],
  ),
  (q: [Miten paristoja voidaan kytkeä toisiinsa?], a: [Sarjaankytkentä kasvattaa jännitettä. 
  
  Rinnankytkennällä ei ole vaikutusta jännitteeseen mutta useampaan paristoon on varastoitunut enemmän energiaa kuin yhteen paristoon.]),
  /*(
    q: [Mitä jos sähkövirta kasvaa liian suureksi virtapiirissä?],
    a: [
      Suuri sähkövirta kuumentaa johtimia. Sulake suojaa
      virtapiiriä liian suurelta sähkövirralta.
    ],
  ),*/
  
)


#let electricity-roadmap-en = (
  (
    q: [What is electric current? What is needed for current to flow?],
    a: [*Electric current* is the flow of electric charge. It requires a closed circuit and a power source.

      The unit of electric current is the *ampere* (A).],
  ),
  (
    q: [What makes up a circuit? How can components be connected?],
    a: [A circuit consists of a power source, wires and components. Components can be connected in series or parallel.],
  ),
  (
    q: [What causes electric current to flow?],
    a: [The *voltage* across the source terminals drives current in a closed circuit. Voltage is the electric potential difference between two points.

      The unit of voltage is the *volt* (V).],
  ),
  (
    q: [What affects the size of the current?],
    a: [A higher supply voltage increases the current. A higher *total resistance* decreases the current.],
  ),
  (
    q: [How are electric current, voltage and resistance related?],
    a: [
      *Ohm's law* relates voltage, current and resistance:
      $ R = U / I $
      The unit of resistance is the *ohm* ($Omega$).
    ],
  ),
  (
    q: [How is the total resistance of a circuit calculated?],
    a: [
      For $n$ resistors connected in series:
      $ R_("tot") = R_1 + R_2 + ... + R_n $

      For $n$ resistors of equal resistance connected in parallel:
      $ R_("tot") = R/n $
    ],
  ),
  (
    q: [How can batteries be connected?],
    a: [Connecting identical batteries in series increases the voltage.

      In parallel, the voltage stays the same, but the batteries store more energy together.],
  ),
)
