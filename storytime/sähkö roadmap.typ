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
