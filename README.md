# Traduzione italiana di Hearts of Iron IV (1.20 "Operation Postern") by matteg

Mod di localizzazione che porta in italiano i testi di **Hearts of Iron IV 1.20**: focus, eventi, decisioni, interfaccia e descrizioni.

> **Stato:** traduzione assistita da IA, **rivista e provata in gioco**. Possono restare imprecisioni: segnalatele con una *issue*.

## Cosa contiene

La mod parte dalla traduzione italiana già esistente su Steam Workshop e la completa per la versione 1.20:

| | Righe |
|---|---|
| Traduzione di base (autore originale) | ~108.000 |
| Righe **mancanti** nella 1.20, tradotte ex novo | 22.448 |
| Righe della base **rimaste in inglese**, ritradotte | 17.430 |

Sono rimaste volutamente in inglese le righe che non hanno testo da tradurre (solo segnaposto o simboli), i nomi propri e le sigle.

## Crediti

- **Traduzione di base:** [Traduzione Italiana - Italian Localisation](https://steamcommunity.com/sharedfiles/filedetails/?id=2893881113) (Steam Workshop), autore: **Arukan**.
- **Integrazione 1.20 e revisione:** **matteg**. Le righe nuove sono state tradotte con l'aiuto di un modello di IA, con controllo automatico di chiavi, segnaposto e virgolette, e riviste giocando.
- Hearts of Iron IV è un marchio di Paradox Interactive. Questo progetto non è affiliato a Paradox né da essa approvato.

## Installazione (senza launcher)

1. Copiate la cartella `mod` di questo repository in
   `Documents\Paradox Interactive\Hearts of Iron IV\mod\traduzione_italiana_120`.
2. Create il file `Documents\Paradox Interactive\Hearts of Iron IV\mod\traduzione_italiana_120.mod` con questo contenuto:

   ```
   version="1.20"
   tags={
   	"Translation"
   }
   name="Traduzione Italiana 1.20 (integrata) by matteg"
   supported_version="1.20.*"
   path="mod/traduzione_italiana_120"
   ```

3. Per avviare `hoi4.exe` direttamente, create `Documents\Paradox Interactive\Hearts of Iron IV\dlc_load.json`:

   ```json
   {"enabled_mods":["mod/traduzione_italiana_120.mod"],"disabled_dlcs":[]}
   ```

   Se usate il launcher, abilitate invece la mod nel suo elenco.
4. **Lasciate la lingua del gioco su Inglese**: la mod sostituisce i testi inglesi con quelli italiani.
5. Non attivate insieme la mod originale del Workshop: contiene gli stessi file.

## Limiti noti

- Funziona solo con il gioco base e i DLC ufficiali. Le mod di terzi restano in inglese.
- Segnaposto come `[SOV.GetAdjective]` o `[FROM.GetNameDef]` stampano parole **inglesi** ("Soviet", "the Soviet Union"): è un limite del sistema di localizzazione di HOI4 con questo approccio.
- I pronomi dinamici (`[Character.GetSheHe]`, `GetHerHis`) sono stati tolti dove possibile, perché stamperebbero "he" o "his" in mezzo a una frase italiana.
- È stata provata in gioco da una sola persona: possono esserci frasi imprecise o grammaticalmente imperfette.

## Strumenti

`tools/validate.ps1` confronta un file di input e uno tradotto e segnala chiavi cambiate, segnaposto persi o virgolette sbagliate:

```powershell
.\tools\validate.ps1 -In originale.txt -Out tradotto.txt
```

## Licenza

I testi tradotti (cartella `mod`) sono rilasciati con licenza [**Creative Commons Attribuzione - Non commerciale - Condividi allo stesso modo 4.0 Internazionale (CC BY-NC-SA 4.0)**](https://creativecommons.org/licenses/by-nc-sa/4.0/deed.it): potete usarli, modificarli e ridistribuirli citando gli autori, senza scopi commerciali e con la stessa licenza. Testo completo in [LICENSE](LICENSE), attribuzioni in [NOTICE](NOTICE).

Lo script in `tools` è rilasciato con licenza MIT, vedi [tools/LICENSE-MIT](tools/LICENSE-MIT).

I testi originali del gioco appartengono a Paradox Interactive e non sono inclusi in questo repository.
