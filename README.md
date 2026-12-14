# tempestes-mapes

Automatitzacions que generen els mapes AROME de [TEMPESTES.CAT](https://tempestes.cat).

Els scripts són privats: cada execució els baixa amb un token de només lectura i
s'esborren en acabar. Els resultats es pugen xifrats a un emmagatzematge privat;
el servidor de la web decideix qui els pot veure.

Secrets necessaris (Settings → Secrets and variables → Actions):

| Secret | Què és |
|---|---|
| `SCRIPTS_TOKEN` | Token *fine-grained* de GitHub, només lectura de *Contents* del repo de scripts |
| `AROME_API_KEY` | Clau de l'API de Météo-France |
| `ENCRYPT_KEY` | Clau de xifrat del visor (la mateixa de sempre) |
| `ARTIFACT_KEY` | Clau aleatòria nova, només per als paquets entre feines |
| `R2_ACCESS_KEY_ID`, `R2_SECRET_ACCESS_KEY` | Token de R2 amb permís d'escriptura només al bucket |
| `R2_BUCKET`, `CLOUDFLARE_ACCOUNT_ID` | Nom del bucket i identificador del compte |
