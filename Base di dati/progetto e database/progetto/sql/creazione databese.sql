-- 1. CREAZIONE DEL DATABASE
DROP DATABASE IF EXISTS Cinema;
CREATE DATABASE Cinema;
USE Cinema;


-- 2. CREAZIONE TABELLE (DDL)


CREATE TABLE SCHERMO (
    Nome_Tecnologia VARCHAR(50) PRIMARY KEY
);

CREATE TABLE IMPIANTO_AUDIO (
    Nome_Sistema VARCHAR(50) PRIMARY KEY
);

CREATE TABLE FORMATO (
    Nome_Formato VARCHAR(50) PRIMARY KEY,
    Sovrapprezzo DECIMAL(5,2)
);

CREATE TABLE FILM (
    ID_Film INT PRIMARY KEY,
    Titolo VARCHAR(255) NOT NULL,
    Durata INT NOT NULL
);

CREATE TABLE PRODOTTO (
    Codice_Prodotto INT PRIMARY KEY,
    Nome_Prodotto VARCHAR(100),
    Prezzo_Base DECIMAL(5,2)
);

CREATE TABLE CLIENTE (
    Email VARCHAR(100) PRIMARY KEY,
    Nome VARCHAR(50),
    Cognome VARCHAR(50),
    Password VARCHAR(255) NOT NULL
);

CREATE TABLE SALA (
    ID_Sala INT PRIMARY KEY,
    Capienza INT NOT NULL,
    FK_Tecnologia_Schermo VARCHAR(50),
    FK_Sistema_Audio VARCHAR(50),
    FOREIGN KEY (FK_Tecnologia_Schermo) REFERENCES SCHERMO(Nome_Tecnologia),
    FOREIGN KEY (FK_Sistema_Audio) REFERENCES IMPIANTO_AUDIO(Nome_Sistema)
);

CREATE TABLE POSTO (
    ID_Posto INT PRIMARY KEY,
    Fila CHAR(1),
    Numero INT,
    Categoria VARCHAR(20),
    FK_Sala INT,
    FOREIGN KEY (FK_Sala) REFERENCES SALA(ID_Sala)
);

CREATE TABLE PROIEZIONE (
    ID_Proiezione INT PRIMARY KEY,
    Data_Ora DATETIME NOT NULL,
    Posti_Disponibili INT,
    FK_Sala INT,
    FK_Film INT,
    FK_Formato VARCHAR(50),
    FOREIGN KEY (FK_Sala) REFERENCES SALA(ID_Sala),
    FOREIGN KEY (FK_Film) REFERENCES FILM(ID_Film),
    FOREIGN KEY (FK_Formato) REFERENCES FORMATO(Nome_Formato)
);

CREATE TABLE BIGLIETTO (
    Codice_Biglietto VARCHAR(50) PRIMARY KEY,
    Prezzo_Finale DECIMAL(5,2),
    Canale_Acquisto VARCHAR(20),
    FK_Posto INT,
    FK_Proiezione INT,
    FK_Cliente VARCHAR(100),
    FOREIGN KEY (FK_Posto) REFERENCES POSTO(ID_Posto),
    FOREIGN KEY (FK_Proiezione) REFERENCES PROIEZIONE(ID_Proiezione),
    FOREIGN KEY (FK_Cliente) REFERENCES CLIENTE(Email)
);

CREATE TABLE TESSERA_FEDELTA (
    Codice_Tessera VARCHAR(50) PRIMARY KEY,
    Saldo_Punti INT DEFAULT 0,
    FK_Cliente VARCHAR(100),
    FOREIGN KEY (FK_Cliente) REFERENCES CLIENTE(Email)
);

CREATE TABLE ORDINE_BAR (
    Numero_Scontrino INT PRIMARY KEY,
    Data_Ordine DATETIME,
    Totale_Scontrino DECIMAL(7,2),
    FK_Cliente VARCHAR(100),
    FOREIGN KEY (FK_Cliente) REFERENCES CLIENTE(Email)
);

CREATE TABLE CONTIENE_PRODOTTO (
    FK_Scontrino INT,
    FK_Prodotto INT,
    Quantita INT NOT NULL,
    PRIMARY KEY (FK_Scontrino, FK_Prodotto),
    FOREIGN KEY (FK_Scontrino) REFERENCES ORDINE_BAR(Numero_Scontrino),
    FOREIGN KEY (FK_Prodotto) REFERENCES PRODOTTO(Codice_Prodotto)
);

-- 3. CREAZIONE INDEX
CREATE INDEX IDX_DataOra_Proiezione 
ON PROIEZIONE(Data_Ora);


CREATE INDEX IDX_FK_Proiezione_Biglietto 
ON BIGLIETTO(FK_Proiezione);

-- 4. CREAZIONE TRIGGER (VINCOLI)


DELIMITER //

-- 1. CHECK CAPIENZA MASSIMA
CREATE TRIGGER Check_Capienza_Massima
BEFORE INSERT ON BIGLIETTO
FOR EACH ROW
BEGIN
    DECLARE posti_rimanenti INT;
    SELECT Posti_Disponibili INTO posti_rimanenti 
    FROM PROIEZIONE 
    WHERE ID_Proiezione = NEW.FK_Proiezione;

    IF posti_rimanenti <= 0 THEN
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'Errore: Capienza sala esaurita. Impossibile emettere il biglietto.';
    END IF;
END //

-- 2. IMPOSSIBILE SOVRAPPORRE PROIEZIONI
CREATE TRIGGER Check_Sovrapposizione_Orari
BEFORE INSERT ON PROIEZIONE
FOR EACH ROW
BEGIN
    DECLARE conflitti_trovati INT;
    SELECT COUNT(*) INTO conflitti_trovati
    FROM PROIEZIONE P
    JOIN FILM F ON P.FK_Film = F.ID_Film
    WHERE P.FK_Sala = NEW.FK_Sala
      AND (NEW.Data_Ora < DATE_ADD(P.Data_Ora, INTERVAL F.Durata MINUTE) 
      AND DATE_ADD(NEW.Data_Ora, INTERVAL (SELECT Durata FROM FILM WHERE ID_Film = NEW.FK_Film) MINUTE) > P.Data_Ora);
      
    IF conflitti_trovati > 0 THEN
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'Errore: La sala è già occupata da un altra proiezione in questo orario.';
    END IF;
END //

-- 3. NON SI PUO ACQUISTARE UN BIGLIETTO PER UNO SPETTACOLO GIÀ INIZIATO
CREATE TRIGGER Check_Spettacolo_Passato
BEFORE INSERT ON BIGLIETTO
FOR EACH ROW
BEGIN
    DECLARE orario_spettacolo DATETIME;
    SELECT Data_Ora INTO orario_spettacolo 
    FROM PROIEZIONE 
    WHERE ID_Proiezione = NEW.FK_Proiezione;
    
    IF orario_spettacolo < NOW() THEN 
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'Errore: Impossibile acquistare biglietti per spettacoli già iniziati o passati.';
    END IF;
END //

-- 4. I PUNTI DELLA TESSERA NON POSSONO ESSERE NEGATIVI 
CREATE TRIGGER Check_Punti_Negativi
BEFORE UPDATE ON TESSERA_FEDELTA
FOR EACH ROW
BEGIN
   IF NEW.Saldo_Punti < 0 THEN
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'Errore: Il saldo punti non può scendere sotto lo zero.';
    END IF;
END //

-- 5. LO STESSO POSTO NON PUÒ ESSERE VENDUTO 2 VOLTE
CREATE TRIGGER Check_Posto_Doppio
BEFORE INSERT ON BIGLIETTO
FOR EACH ROW
BEGIN
    DECLARE posto_occupato INT;
    SELECT COUNT(*) INTO posto_occupato 
    FROM BIGLIETTO 
    WHERE FK_Proiezione = NEW.FK_Proiezione AND FK_Posto = NEW.FK_Posto;
    
    IF posto_occupato > 0 THEN
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'Errore: Questo posto è già stato venduto per la proiezione selezionata.';
    END IF;
END //

DELIMITER ;