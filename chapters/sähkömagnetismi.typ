#import "../template.typ": *

= Sähkömagnetismi

== Ørstedin koe

#grid(columns: (auto, auto), gutter: 1em)[
  Hans Christian Ørsted teki vuonna 1820 mullistavan kokeen.  Ørsted asetti kompassin johtimen lähelle, kun johtimessa kulki sähkövirta ja havaitsi että kompassineula kääntyy. Kun sähkövirran suunta vaihdettiin, neula kääntyi vastakkaiseen suuntaan. 
  
  Koe osoitti, että sähkövirta synnyttää johtimen ympärille *magneettikentän*. Koe oli mullistava, sillä se osoitti, että sähkö ja magnetismi ovat saman luonnonilmiön eri ilmenemismuotoja. Nykyään tätä ilmiöluokkaa kutsutaan sähkömagnetismiksi. 
][
  #v(2em)
  #figure(
    image("../images/electromagnetism/oersted.png", width: 90%),
    caption: [Piirros Ørstedin kokeesta vuonna 1876 julkaistussa oppikirjassa _Elementary Treatise on Natural Philosophy, Part III: Electricity and Magnetism._],
    gap: 1.6em
  )
]
#v(1em)
== Kestomagneetti ja magneettikenttä

#columns(2)[
Kestomagneetti on kappale, joka synnyttää ympärilleen pysyvän magneettikentän. 

#important[
  *Magneettikenttä* on magneettisen vuorovaikutuksen _välittäjä_. Vaikka magneettikenttää ei voida nähdä, sen olemassaolo, voimakkuus ja suunta voidaan todeta kokeellisesti. 
]


Kestomagneetilla on kaksi napaa: pohjoisnapa (N) ja etelänapa (S). Samanmerkkiset navat hylkivät ja erimerkkiset navat vetävät toisiaan puoleensa.

Kestomagneetit on tunnettu jo antiikin ajoista lähtien. Luonnossa esiintyvän _magnetiitin_ havaittiin vetävän puoleensa rautaa. Myöhemmin magneettien ominaisuuksia opittiin hyödyntämään kompasseissa.

Merenkulussa kompassia alettiin käyttää Kiinassa 1100-luvun alussa. Eurooppaan kompassi levisi 1100-luvun loppupuolella.




#colbreak()
#v(0em)
#important[
  Kestomagneetin synnyttämän magneettikentän suunta on pohjoisnavasta kohti etelänapaa.

  Magneettikenttää voidaan havainnollistaa kenttäviivoilla, joiden suunta ilmaisee magneettikentän suunnan kussakin pisteessä.

  #figure(
    image("../images/electromagnetism/magnet field.png", width: 100%),
  )

  Jos magneettikenttään tuodaan kompassi, kompassi kääntyy magneettikentän suuntaisesti siten, että kompassin pohjoisnapa osoittaa kentän suuntaan.
]
]
#pagebreak()

== Johtimen synnyttämä magneettikenttä