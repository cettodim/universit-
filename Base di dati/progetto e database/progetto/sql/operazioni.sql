USE Cinema;


-- OP. 1 RICERCA DEL PALINSESTO

SELECT F.Titolo, P.Data_Ora, S.ID_Sala, FORMATO.Nome_Formato
FROM FILM F
JOIN PROIEZIONE P ON F.ID_Film = P.FK_Film
JOIN SALA S ON P.FK_Sala = S.ID_Sala
JOIN FORMATO ON P.FK_Formato = FORMATO.Nome_Formato
WHERE DATE(P.Data_Ora) = '2026-05-01'
ORDER BY P.Data_Ora;

-- OP. 2 VERIFICA DISPONIBILITA’ POSTI

SELECT Posti_Disponibili
FROM PROIEZIONE
WHERE ID_Proiezione = 1001;




-- OP. 3 ACQUISTO BIGLIETTO ONLINE

INSERT INTO BIGLIETTO (Codice_Biglietto, Canale_Acquisto, Prezzo_Finale, FK_Posto, FK_Proiezione, FK_Cliente)
VALUES ('TKT-TEST-100', 'Online', 14.50, 7, 1001, 'mario.rossi@email.it');

-- OP. 4 REGISTRAZIONE UTENTE

INSERT INTO CLIENTE (Email, Nome, Cognome, Password)
VALUES ('nuovo.utente@email.it', 'Giacomo', 'Poretti', 'pwdSegreta26');

-- OP. 5 PROGRAMMAZIONE PALINSESTO

INSERT INTO PROIEZIONE (ID_Proiezione, Data_Ora, Posti_Disponibili, FK_Sala, FK_Formato, FK_Film)
VALUES (1011, '2026-05-10 18:00:00', 100, 1, '2D Standard', 1);


-- OP. 6 CALCOLO INCASSI PER UN DETERMINATO GIORNO

SELECT SUM(B.Prezzo_Finale) AS Incasso_Giornaliero_Biglietteria
FROM BIGLIETTO B
JOIN PROIEZIONE P ON B.FK_Proiezione = P.ID_Proiezione
WHERE DATE(P.Data_Ora) = '2026-05-01';


-- OP. 7 AGGIUNTA PRODOTTI AL BAR/RINNOVO PREZZI

INSERT INTO PRODOTTO (Codice_Prodotto, Nome_Prodotto, Prezzo_Base)
VALUES (111, 'Caramelle Gommose', 3.00);

UPDATE PRODOTTO
SET Prezzo_Base = 5.00
WHERE Codice_Prodotto = 101;


-- OP. 8 CALCOLO INCASSO GIORNALIERO BAR


SELECT SUM(Totale_Scontrino) AS Incasso_Totale_Bar
FROM ORDINE_BAR
WHERE DATE(Data_Ordine) = '2026-03-10';
SELECT * FROM ORDINE_BAR;

-- OP. 9 RICERCA POSTI LIBERI

SELECT PO.ID_Posto, PO.Fila, PO.Numero, PO.Categoria
FROM POSTO PO
WHERE PO.FK_Sala = 1 
AND PO.ID_Posto NOT IN (
    SELECT FK_Posto
    FROM BIGLIETTO
    WHERE FK_Proiezione = 1001
);

-- OP. 10 VISUALIZZARE INFORMAZIONI SUI FILM


SELECT Titolo, Durata
FROM FILM
WHERE ID_Film = 1;