drop schema if exists FantasyEvent;
create schema FantasyEvent;
use FantasyEvent;

create table Amministratore
(
    codFiscale char(16) PRIMARY KEY NOT NULL,
    nome varchar(50) NOT NULL,
    cognome varchar(50) NOT NULL,
    dataNascita date,
    città varchar(50) NOT NULL
);
    
   create table Evento
(
    idEvento varchar(50) PRIMARY KEY NOT NULL,
    luogo varchar(50) NOT NULL,
    anno year,
    dataInizio date,
    dataFine date
); 

create table Partecipante
(
    codFiscale char(16) PRIMARY KEY NOT NULL,
    nome varchar(50) NOT NULL,
    cognome varchar(50) NOT NULL,
    dataNascita date,
    sesso char(1) NOT NULL,
    nazionalita char(3) NOT NULL
); 

create table Biglietto
(
    id varchar(50) PRIMARY KEY NOT NULL,
    tipo varchar(20) NOT NULL,
    dataValidita date,
    prezzo float NOT NULL,
	codFiscale char(16) NOT NULL,
    idEvento varchar(50) NOT NULL,
    FOREIGN KEY(codFiscale) REFERENCES Partecipante(codFiscale) ON UPDATE cascade ON DELETE cascade,
    FOREIGN KEY(idEvento) REFERENCES Evento(idEvento) ON UPDATE cascade ON DELETE cascade
); 

create table Prodotto
( 
    CodProd varchar(20) PRIMARY KEY NOT NULL
);

create table Console
(
	CodProd varchar(20) PRIMARY KEY NOT NULL,
    annoProduzione year,
    produttore varchar(50) NOT NULL,
    modello varchar(50) NOT NULL,
    FOREIGN KEY(CodProd) references Prodotto(CodProd) ON UPDATE cascade ON DELETE cascade
);

create table videogioco
(
	CodProd varchar(20) PRIMARY KEY NOT NULL,
    nome varchar(50) NOT NULL,
    dataUscita date,
    piattaforma varchar(50) NOT NULL,
    softwareHouse varchar(50) NOT NULL,
	FOREIGN KEY(CodProd) references Prodotto(CodProd) ON UPDATE cascade ON DELETE cascade
);

create table Gadget
(
	CodProd varchar(20) PRIMARY KEY NOT NULL,
    tipoGadget varchar(50) NOT NULL,
    FOREIGN KEY(CodProd) references Prodotto(CodProd) ON UPDATE cascade ON DELETE cascade
);

create table Stand
(
	partitaIva char(11) PRIMARY KEY NOT NULL,
    denominazione varchar(50) NOT NULL,
    email varchar(50) NOT NULL,
    sito varchar (50) NOT NULL,
	sede varchar(20) NOT NULL
);

create table Fattura
(
	IDFattura int AUTO_INCREMENT PRIMARY KEY NOT NULL,
    dataFattura datetime NOT NULL,
    partitaIva char(11) NOT NULL,
    codFiscale char(16) NOT NULL,
	FOREIGN KEY(partitaIva) references Stand(partitaIva) ON UPDATE cascade ON DELETE cascade,
	FOREIGN KEY(codFiscale) references Partecipante(codFiscale) ON UPDATE cascade ON DELETE cascade
 );
 
create table RigaFattura
(
	IDRiga int AUTO_INCREMENT PRIMARY KEY NOT NULL,
	IDFattura int NOT NULL,
	CodProd varchar(20) NOT NULL,
	Quantita int NOT NULL,
	PrezzoUnitario float NOT NULL,
    PrezzoTotale float NOT NULL,
	FOREIGN KEY(IDFattura) references Fattura(IDFattura) ON UPDATE cascade ON DELETE cascade,
	FOREIGN KEY(CodProd) references Prodotto(CodProd) ON UPDATE cascade ON DELETE cascade
);
    
create table Partecipa
(
	partitaIva char(11) NOT NULL,
    idEvento varchar(50) NOT NULL,
    PRIMARY KEY (partitaIva, idEvento),
    FOREIGN KEY(partitaIva) references Stand(partitaIva) ON UPDATE cascade ON DELETE cascade,
    FOREIGN KEY(idEvento) references Evento(idEvento) ON UPDATE cascade ON DELETE cascade
);

create table Espone
(	
	partitaIva char(11) NOT NULL,
    CodProd varchar(20) NOT NULL,
    disponibilita INT NOT NULL,
    numPezzi INT NOT NULL,
    prezzo INT NOT NULL,
    PRIMARY KEY (partitaIva, CodProd),
    FOREIGN KEY(partitaIva) references Stand(partitaIva) ON UPDATE cascade ON DELETE cascade,
    FOREIGN KEY(CodProd) references Prodotto(CodProd) ON UPDATE cascade ON DELETE cascade
);

create table Organizza
(
    codFiscale char(16) NOT NULL,
    idEvento varchar(50) NOT NULL,
    PRIMARY KEY (codFiscale, idEvento),
    FOREIGN KEY(codFiscale) references Amministratore(codFiscale) ON UPDATE cascade ON DELETE cascade,
    FOREIGN KEY(idEvento) references Evento(idEvento) ON UPDATE cascade ON DELETE cascade
);



-- insert into amministratore

INSERT INTO Amministratore ( codFiscale, nome, cognome, dataNascita, città )
  VALUES ( 'MFFLRN99S85I098A', 'Lorena', 'Maffei', '1999-11-12', 'Solofra' );
INSERT INTO Amministratore ( codFiscale, nome, cognome, dataNascita, città )
  VALUES ( 'RSSGVN99T94A450B', 'Giovanni', 'Rossi', '1999-10-13', 'Serino' );
INSERT INTO Amministratore ( codFiscale, nome, cognome, dataNascita, città )
  VALUES ( 'PTRMRM98F85A789M', 'Miriam', 'Petrosino', '1998-10-04', 'Nocera' );
INSERT INTO Amministratore ( codFiscale, nome, cognome, dataNascita, città )
  VALUES ( 'NSLGVN99G65S854V', 'Giovanni', 'Ansalone', '1999-09-21', 'Solofra' );
INSERT INTO Amministratore ( codFiscale, nome, cognome, dataNascita, città )
  VALUES ( 'MRTMRC80T54K654U', 'Marco', 'Martella', '1980-10-04', 'Tiggiano' );
INSERT INTO Amministratore ( codFiscale, nome, cognome, dataNascita, città )
  VALUES ( 'DSTCRM90Q12T789M', 'Carmela', 'De Stefano', '1990-05-25', 'Milano' );
INSERT INTO Amministratore ( codFiscale, nome, cognome, dataNascita, città )
  VALUES ( 'GGTGRR94Q12T789M', 'Gerardo', 'Gigante', '1994-12-01', 'Milano' );
INSERT INTO Amministratore ( codFiscale, nome, cognome, dataNascita, città )
  VALUES ( 'MFFBTR84Q12T789M', 'Beatrice', 'Maffei', '1984-10-21', 'Avellino' ); 
  
 -- INSERT INTO evento

INSERT INTO Evento ( idEvento, luogo, anno, dataInizio, dataFine )
 VALUES ( 'FantaExpo20', 'Salerno', '2020', '2020-09-09', '2020-09-13');
INSERT INTO Evento ( idEvento, luogo, anno, dataInizio, dataFine )
 VALUES ( 'FantaExpo21', 'Salerno', '2021', '2021-09-09', '2021-09-13'); 
INSERT INTO Evento ( idEvento, luogo, anno, dataInizio, dataFine )
 VALUES ( 'Comicon20', 'Napoli', '2020', '2020-04-20', '2020-04-24'); 
INSERT INTO Evento ( idEvento, luogo, anno, dataInizio, dataFine )
 VALUES ( 'Comicon21', 'Napoli', '2021', '2021-04-20', '2021-04-24');  
INSERT INTO Evento ( idEvento, luogo, anno, dataInizio, dataFine )
 VALUES ( 'LuccaComix20', 'Lucca', '2020', '2020-11-02', '2020-11-06');
INSERT INTO Evento ( idEvento, luogo, anno, dataInizio, dataFine )
 VALUES ( 'LuccaComix21', 'Lucca', '2021', '2021-11-02', '2021-11-06'); 
INSERT INTO Evento ( idEvento, luogo, anno, dataInizio, dataFine )
 VALUES ( 'BiComix20', 'Bisceglie', '2020', '2020-02-16', '2020-02-20');  
INSERT INTO Evento ( idEvento, luogo, anno, dataInizio, dataFine )
 VALUES ( 'BiComix21', 'Bisceglie', '2021', '2021-02-16', '2021-02-20'); 
INSERT INTO Evento ( idEvento, luogo, anno, dataInizio, dataFine )
 VALUES ( 'GardaCon20', 'Verona', '2020', '2020-11-11', '2020-11-14');
INSERT INTO Evento ( idEvento, luogo, anno, dataInizio, dataFine )
 VALUES ( 'GardaCon21', 'Verona', '2021', '2021-11-11', '2021-11-14');
INSERT INTO Evento ( idEvento, luogo, anno, dataInizio, dataFine )
 VALUES ( 'EtnaComix20', 'Catania', '2020', '2020-06-05', '2020-06-09');
INSERT INTO Evento ( idEvento, luogo, anno, dataInizio, dataFine )
 VALUES ( 'EtnaComix21', 'Catania', '2021', '2021-06-05', '2021-06-09');
INSERT INTO Evento ( idEvento, luogo, anno, dataInizio, dataFine )
 VALUES ( 'Romix20', 'Roma', '2020', '2020-10-06', '2020-10-09');
INSERT INTO Evento ( idEvento, luogo, anno, dataInizio, dataFine )
 VALUES ( 'Romix21', 'Roma', '2021', '2021-10-06', '2021-10-09');
INSERT INTO Evento ( idEvento, luogo, anno, dataInizio, dataFine )
 VALUES ( 'TrevisoComix20', 'Treviso', '2020', '2020-09-23', '2020-09-25');
INSERT INTO Evento ( idEvento, luogo, anno, dataInizio, dataFine )
 VALUES ( 'TrevisoComix21', 'Treviso', '2021', '2021-09-23', '2021-09-25');
INSERT INTO Evento ( idEvento, luogo, anno, dataInizio, dataFine )
 VALUES ( 'ARF20', 'Testaccio', '2020', '2020-05-13', '2020-05-15');
INSERT INTO Evento ( idEvento, luogo, anno, dataInizio, dataFine )
 VALUES ( 'ARF21', 'Testaccio', '2021', '2021-05-13', '2021-05-15');
INSERT INTO Evento ( idEvento, luogo, anno, dataInizio, dataFine )
 VALUES ( 'TorinoComix20', 'Torino','2020', '2020-03-21', '2020-03-25');
INSERT INTO Evento ( idEvento, luogo, anno, dataInizio, dataFine )
 VALUES ( 'TorinoComix21', 'Torino','2021', '2021-03-21', '2021-03-25');
INSERT INTO Evento ( idEvento, luogo, anno, dataInizio, dataFine )
 VALUES ( 'Cartoomics20', 'Milano', '2020', '2020-11-25', '2020-11-27');
INSERT INTO Evento ( idEvento, luogo, anno, dataInizio, dataFine )
 VALUES ( 'Cartoomics21', 'Milano', '2021', '2021-11-25', '2021-11-27'); 
 
 
 -- insert into partecipante
 
INSERT INTO Partecipante ( codFiscale, nome, cognome, dataNascita, sesso, nazionalita)
 VALUES ('LPDPTR98R03C226E','Pietro','Leopoldo','1998-12-03','M','ITA'); 
INSERT INTO Partecipante ( codFiscale, nome, cognome, dataNascita, sesso, nazionalita)
 VALUES ('RSSMRA97M49L963L', 'Mario','Rossi','1997-01-19','M','ITA');   
INSERT INTO Partecipante ( codFiscale, nome, cognome, dataNascita, sesso, nazionalita)
 VALUES ('RNLCST96M60A708E', 'Cristiano','Ronaldo','1996-04-20','M','POR');   
INSERT INTO Partecipante ( codFiscale, nome, cognome, dataNascita, sesso, nazionalita)
 VALUES ('ZMBPTR85C19D629S','Pietro','Zambrano','1985-07-12','M','ITA');   
INSERT INTO Partecipante ( codFiscale, nome, cognome, dataNascita, sesso, nazionalita)
 VALUES ('MRZFNC92M64H981X', 'Francesco','Marzano','1992-06-06','M','ITA');   
INSERT INTO Partecipante ( codFiscale, nome, cognome, dataNascita, sesso, nazionalita)
 VALUES ('CSCLSN91T65L388H','Alessandro','Casciolo','1991-02-25','M','ITA');  
INSERT INTO Partecipante ( codFiscale, nome, cognome, dataNascita, sesso, nazionalita)
 VALUES ('PNTRCC88H29H766F','Rebecca','Conti','1988-11-30','F','ITA');   
INSERT INTO Partecipante ( codFiscale, nome, cognome, dataNascita, sesso, nazionalita)
 VALUES ('SLNMTT98D14H175A','Matteo','Salentini','1998-09-17','M','ITA');  
INSERT INTO Partecipante ( codFiscale, nome, cognome, dataNascita, sesso, nazionalita)
 VALUES ('DCIFNC03M19D029A','Francesco','Iodice','2003-03-01','M','ITA');  
INSERT INTO Partecipante ( codFiscale, nome, cognome, dataNascita, sesso, nazionalita)
 VALUES ('MCFCHR05A01A001X','Catherine','MC Fly','2005-05-13','F','ENG');  
INSERT INTO Partecipante ( codFiscale, nome, cognome, dataNascita, sesso, nazionalita)
 VALUES ('BRWMLL00A01A001U','Millie','Brown','2000-08-24','F','ENG');  
INSERT INTO Partecipante ( codFiscale, nome, cognome, dataNascita, sesso, nazionalita)
 VALUES ('MSSLNL95A7F891U','Lionel','Messi','1995-10-22','M','ARG');  
INSERT INTO Partecipante ( codFiscale, nome, cognome, dataNascita, sesso, nazionalita)
 VALUES ('LSHBLL04A01A001J','Billie','Eilish','2004-02-02','F','ENG');  
INSERT INTO Partecipante ( codFiscale, nome, cognome, dataNascita, sesso, nazionalita)
 VALUES ('KNWGLL01A01A001M','Giselle','Knowles','2001-07-05','F','ENG');   
  
 
 -- insert into biglietto
 
INSERT INTO Biglietto ( id, tipo, dataValidita, prezzo, codFiscale, idEvento)
  VALUES ('CM102', 'Giornaliero', '2021-11-25', '10','KNWGLL01A01A001M', 'Cartoomics21');  
INSERT INTO Biglietto ( id, tipo, dataValidita, prezzo, codFiscale, idEvento)
  VALUES ('CM103', 'Abbonamento', '2020-11-25', '25', 'MSSLNL95A7F891U',  'Cartoomics20');  
INSERT INTO Biglietto ( id, tipo, dataValidita, prezzo, codFiscale, idEvento)
  VALUES ('CM101', 'Giornaliero', '2020-11-26', '10', 'SLNMTT98D14H175A', 'Cartoomics20');
INSERT INTO Biglietto ( id, tipo, dataValidita, prezzo, codFiscale, idEvento)
  VALUES ('CN202', 'Abbonamento', '2020-04-20', '30','PNTRCC88H29H766F', 'Comicon20');  
INSERT INTO Biglietto ( id, tipo, dataValidita, prezzo, codFiscale, idEvento)
  VALUES ('CN203', 'Abbonamento', '2020-04-20', '30', 'ZMBPTR85C19D629S',  'Comicon20');  
INSERT INTO Biglietto ( id, tipo, dataValidita, prezzo, codFiscale, idEvento)
  VALUES ('CN201', 'Giornaliero', '2021-04-23', '8', 'BRWMLL00A01A001U',  'Comicon21'); 
INSERT INTO Biglietto ( id, tipo, dataValidita, prezzo, codFiscale, idEvento)
  VALUES ('CN208', 'Abbonamento', '2020-04-20', '30', 'KNWGLL01A01A001M',  'Comicon20');  
INSERT INTO Biglietto ( id, tipo, dataValidita, prezzo, codFiscale, idEvento)
  VALUES ('CN207', 'Giornaliero', '2021-04-23', '8', 'LSHBLL04A01A001J',  'Comicon21'); 
INSERT INTO Biglietto ( id, tipo, dataValidita, prezzo, codFiscale, idEvento)
  VALUES ('AT302', 'Giornaliero', '2021-05-13', '7','RNLCST96M60A708E', 'ARF21');  
INSERT INTO Biglietto ( id, tipo, dataValidita, prezzo, codFiscale, idEvento)
  VALUES ('AT323', 'Giornaliero', '2020-05-15', '7',  'RSSMRA97M49L963L',   'ARF20');  
INSERT INTO Biglietto ( id, tipo, dataValidita, prezzo, codFiscale, idEvento)
  VALUES ('AT341', 'Giornaliero', '2021-05-14', '7', 'LPDPTR98R03C226E', 'ARF21'); 
INSERT INTO Biglietto ( id, tipo, dataValidita, prezzo, codFiscale, idEvento)
  VALUES ('FS982', 'Giornaliero', '2021-09-13', '9',  'MCFCHR05A01A001X', 'FantaExpo21');  
INSERT INTO Biglietto ( id, tipo, dataValidita, prezzo,codFiscale, idEvento)
  VALUES ('FS903', 'Giornaliero', '2020-09-10', '9', 'MRZFNC92M64H981X', 'FantaExpo20');  
INSERT INTO Biglietto ( id, tipo, dataValidita, prezzo, codFiscale, idEvento)
  VALUES ('FS791', 'Abbonamento', '2020-09-09', '38', 'CSCLSN91T65L388H', 'FantaExpo20'); 
INSERT INTO Biglietto ( id, tipo, dataValidita, prezzo, codFiscale, idEvento)
  VALUES ('LL392', 'Giornaliero', '2021-02-11', '10',  'DCIFNC03M19D029A',  'LuccaComix21');  
INSERT INTO Biglietto ( id, tipo, dataValidita, prezzo, codFiscale, idEvento)
  VALUES ('LL523', 'Abbonamento', '2020-11-02', '40', 'MRZFNC92M64H981X', 'LuccaComix20');  
INSERT INTO Biglietto ( id, tipo, dataValidita, prezzo, codFiscale, idEvento)
  VALUES ('LL741', 'Abbonamento', '2021-11-02', '40', 'LSHBLL04A01A001J', 'LuccaComix21'); 
INSERT INTO Biglietto ( id, tipo, dataValidita, prezzo, codFiscale, idEvento)
  VALUES ('BB0092', 'Abbonamento', '2020-02-16', '24',  'RNLCST96M60A708E', 'BiComix20');  
INSERT INTO Biglietto ( id, tipo, dataValidita, prezzo, codFiscale, idEvento)
  VALUES ('BB5543', 'Abbonamento', '2021-02-16', '24', 'MCFCHR05A01A001X', 'BiComix21');  
INSERT INTO Biglietto ( id, tipo, dataValidita, prezzo, codFiscale, idEvento)
  VALUES ('BB7332', 'Abbonamento', '2021-02-16', '24', 'LSHBLL04A01A001J', 'BiComix21'); 
INSERT INTO Biglietto ( id, tipo, dataValidita, prezzo, codFiscale, idEvento)
  VALUES ('GV6262', 'Giornaliero', '2020-11-14', '8',  'PNTRCC88H29H766F', 'GardaCon20');  
INSERT INTO Biglietto ( id, tipo, dataValidita, prezzo, codFiscale, idEvento)
  VALUES ('GV6263', 'Abbonamento', '2020-11-11', '30', 'KNWGLL01A01A001M', 'GardaCon20');  
INSERT INTO Biglietto ( id, tipo, dataValidita, prezzo, codFiscale, idEvento)
  VALUES ('GV8870', 'Giornaliero', '2021-11-12', '8', 'MRZFNC92M64H981X', 'GardaCon21'); 
INSERT INTO Biglietto ( id, tipo, dataValidita, prezzo, codFiscale, idEvento)
  VALUES ('EC633', 'Giornaliero', '2020-06-09', '8',  'SLNMTT98D14H175A', 'EtnaComix20');  
INSERT INTO Biglietto ( id, tipo, dataValidita, prezzo, codFiscale, idEvento)
  VALUES ('EC254', 'Giornaliero', '2021-06-08', '8', 'MSSLNL95A7F891U', 'EtnaComix21');  
INSERT INTO Biglietto ( id, tipo, dataValidita, prezzo, codFiscale, idEvento)
  VALUES ('EC093', 'Giornaliero', '2021-06-05', '8', 'BRWMLL00A01A001U',  'EtnaComix21'); 
INSERT INTO Biglietto ( id, tipo, dataValidita, prezzo, codFiscale, idEvento)
  VALUES ('RR00633', 'Abbonamento', '2020-10-06', '35',  'RNLCST96M60A708E', 'Romix20');  
INSERT INTO Biglietto ( id, tipo, dataValidita, prezzo, codFiscale, idEvento)
  VALUES ('RR37382', 'Abbonamento', '2020-10-06', '35', 'DCIFNC03M19D029A', 'Romix20');  
INSERT INTO Biglietto ( id, tipo, dataValidita, prezzo, codFiscale, idEvento)
  VALUES ('RR08595', 'Abbonamento', '2021-10-06', '35', 'CSCLSN91T65L388H',  'Romix21'); 
INSERT INTO Biglietto ( id, tipo, dataValidita, prezzo, codFiscale, idEvento)
  VALUES ('TT00600', 'Giornaliero', '2021-09-23', '7',  'RNLCST96M60A708E', 'TrevisoComix21');  
INSERT INTO Biglietto ( id, tipo, dataValidita, prezzo, codFiscale, idEvento)
  VALUES ('TT9800', 'Giornaliero', '2021-09-24', '7', 'MRZFNC92M64H981X', 'TrevisoComix21');  
INSERT INTO Biglietto ( id, tipo, dataValidita, prezzo, codFiscale, idEvento)
  VALUES ('TT0887', 'Giornaliero', '2020-09-24', '7', 'MSSLNL95A7F891U',  'TrevisoComix20'); 
INSERT INTO Biglietto ( id, tipo, dataValidita, prezzo, codFiscale, idEvento)
  VALUES ('TR00573', 'Giornaliero', '2021-03-21', '10',  'SLNMTT98D14H175A', 'TorinoComix21');  
INSERT INTO Biglietto ( id, tipo, dataValidita, prezzo, codFiscale, idEvento)
  VALUES ('TR09382', 'Abbonamento', '2020-03-21', '40', 'DCIFNC03M19D029A', 'TorinoComix20');  
INSERT INTO Biglietto ( id, tipo, dataValidita, prezzo,codFiscale, idEvento)
  VALUES ('TR02411', 'Giornaliero', '2021-03-24', '10', 'CSCLSN91T65L388H',  'TorinoComix21'); 
  
  -- INSERT INTO prodotto

INSERT INTO Prodotto ( CodProd )
VALUES ( 'P01');
INSERT INTO Prodotto ( CodProd )
VALUES ( 'P02');
INSERT INTO Prodotto ( CodProd )
VALUES ( 'P03');
INSERT INTO Prodotto ( CodProd )
VALUES ( 'P04');
INSERT INTO Prodotto ( CodProd )
VALUES ( 'P05');
INSERT INTO Prodotto ( CodProd )
VALUES ( 'P06' );
INSERT INTO Prodotto ( CodProd )
VALUES ( 'P07');
INSERT INTO Prodotto ( CodProd )
VALUES ( 'P08');
INSERT INTO Prodotto ( CodProd )
VALUES ( 'P09' );
INSERT INTO Prodotto ( CodProd )
VALUES ( 'P10');
INSERT INTO Prodotto ( CodProd )
VALUES ( 'P11' );
INSERT INTO Prodotto ( CodProd )
VALUES ( 'P12' );
INSERT INTO Prodotto ( CodProd )
VALUES ( 'P13' );
INSERT INTO Prodotto ( CodProd )
VALUES ( 'P14' );
INSERT INTO Prodotto ( CodProd )
VALUES ( 'P15');
INSERT INTO Prodotto ( CodProd )
VALUES ( 'P16');
INSERT INTO Prodotto ( CodProd )
VALUES ( 'P17' );
INSERT INTO Prodotto ( CodProd )
VALUES ( 'P18' );
INSERT INTO Prodotto ( CodProd )
VALUES ( 'P19');
INSERT INTO Prodotto ( CodProd )
VALUES ( 'P20' );
INSERT INTO Prodotto ( CodProd )
VALUES ( 'P21' );
INSERT INTO Prodotto ( CodProd )
VALUES ( 'P22' );
INSERT INTO Prodotto ( CodProd )
VALUES ( 'P23' );
INSERT INTO Prodotto ( CodProd )
VALUES ( 'P24');
INSERT INTO Prodotto ( CodProd )
VALUES ( 'P25' );
INSERT INTO Prodotto ( CodProd )
VALUES ( 'P26' );
INSERT INTO Prodotto ( CodProd )
VALUES ( 'P27');
INSERT INTO Prodotto ( CodProd )
VALUES ( 'P28');
INSERT INTO Prodotto ( CodProd )
VALUES ( 'P29' );
INSERT INTO Prodotto ( CodProd )
VALUES ( 'P30');
INSERT INTO Prodotto ( CodProd )
VALUES ( 'P31' );
INSERT INTO Prodotto ( CodProd )
VALUES ( 'P32' );
INSERT INTO Prodotto ( CodProd )
VALUES ( 'P33' );
INSERT INTO Prodotto ( CodProd )
VALUES ( 'P34' );
INSERT INTO Prodotto ( CodProd )
VALUES ( 'P35' );
INSERT INTO Prodotto ( CodProd )
VALUES ( 'P36' );
INSERT INTO Prodotto ( CodProd )
VALUES ( 'P37' );
INSERT INTO Prodotto ( CodProd )
VALUES ( 'P38' );
INSERT INTO Prodotto ( CodProd )
VALUES ( 'P39' );
INSERT INTO Prodotto ( CodProd )
VALUES ( 'P40' );
INSERT INTO Prodotto ( CodProd )
VALUES ( 'P41' );
INSERT INTO Prodotto ( CodProd )
VALUES ( 'P42' );
INSERT INTO Prodotto ( CodProd )
VALUES ( 'P43' );
INSERT INTO Prodotto ( CodProd )
VALUES ( 'P44');
INSERT INTO Prodotto ( CodProd )
VALUES ( 'P45' );
INSERT INTO Prodotto ( CodProd )
VALUES ( 'P46' );
INSERT INTO Prodotto ( CodProd )
VALUES ( 'P47');
INSERT INTO Prodotto ( CodProd )
VALUES ( 'P48');
INSERT INTO Prodotto ( CodProd )
VALUES ( 'P49' );
INSERT INTO Prodotto ( CodProd )
VALUES ( 'P50' );
INSERT INTO Prodotto ( CodProd )
VALUES ( 'P51');
INSERT INTO Prodotto ( CodProd )
VALUES ( 'P52' );
INSERT INTO Prodotto ( CodProd )
VALUES ( 'P53');
INSERT INTO Prodotto ( CodProd )
VALUES ( 'P54');
INSERT INTO Prodotto ( CodProd )
VALUES ( 'P55' );
INSERT INTO Prodotto ( CodProd )
VALUES ( 'P56');
INSERT INTO Prodotto ( CodProd )
VALUES ( 'P57' );
INSERT INTO Prodotto ( CodProd )
VALUES ( 'P58' );
INSERT INTO Prodotto ( CodProd )
VALUES ( 'P59' );
INSERT INTO Prodotto ( CodProd )
VALUES ( 'P60');
INSERT INTO Prodotto ( CodProd )
VALUES ( 'P61' );
INSERT INTO Prodotto ( CodProd )
VALUES ( 'P62' );
INSERT INTO Prodotto ( CodProd )
VALUES ( 'P63' );
INSERT INTO Prodotto ( CodProd )
VALUES ( 'P64');
INSERT INTO Prodotto ( CodProd )
VALUES ( 'P65' );
INSERT INTO Prodotto ( CodProd )
VALUES ( 'P66');
INSERT INTO Prodotto ( CodProd )
VALUES ( 'P67');
INSERT INTO Prodotto ( CodProd )
VALUES ( 'P68');
INSERT INTO Prodotto ( CodProd )
VALUES ( 'P69' );
INSERT INTO Prodotto ( CodProd )
VALUES ( 'P70');
INSERT INTO Prodotto ( CodProd )
VALUES ( 'P71');
INSERT INTO Prodotto ( CodProd )
VALUES ( 'P72' );
INSERT INTO Prodotto ( CodProd )
VALUES ( 'P73');
INSERT INTO Prodotto ( CodProd )
VALUES ( 'P74' );
INSERT INTO Prodotto ( CodProd )
VALUES ( 'P75' );
INSERT INTO Prodotto ( CodProd )
VALUES ( 'P76' );



-- insert into console

INSERT INTO Console ( CodProd, annoProduzione, produttore, modello )
 VALUES ( 'P01', '2013', 'SONY', 'PS4');
INSERT INTO Console ( CodProd, annoProduzione, produttore, modello )
VALUES ( 'P02', '2013', 'Microsoft', 'Xbox One' );
INSERT INTO Console ( CodProd, annoProduzione, produttore, modello )
 VALUES ( 'P03', '2007', 'Microsoft', 'Xbox 360' );
INSERT INTO Console ( CodProd, annoProduzione, produttore, modello )
 VALUES ( 'P04', '2000', 'Microsoft', 'Xbox' );
INSERT INTO Console ( CodProd, annoProduzione, produttore, modello )
 VALUES ( 'P05', '2000', 'SONY', 'PS2' );
INSERT INTO Console ( CodProd, annoProduzione, produttore, modello )
 VALUES ( 'P06', '2006', 'SONY', 'PS3');
INSERT INTO Console ( CodProd, annoProduzione, produttore, modello )
 VALUES ( 'P07', '2020', 'SONY', 'PS5' );
INSERT INTO Console ( CodProd, annoProduzione, produttore, modello )
 VALUES ( 'P08', '1996', 'SONY', 'PS1' );
INSERT INTO Console ( CodProd, annoProduzione, produttore, modello )
 VALUES ( 'P09', '2016', 'Nintendo', 'Switch' );
INSERT INTO Console ( CodProd, annoProduzione, produttore, modello )
 VALUES ( 'P10', '2007', 'Nintendo', 'Wii' );
INSERT INTO Console ( CodProd, annoProduzione, produttore, modello )
 VALUES ( 'P11', '2010', 'Nintendo', '3DS' );
INSERT INTO Console ( CodProd, annoProduzione, produttore, modello )
 VALUES ( 'P12', '2006', 'Nintendo', 'DS' );
INSERT INTO Console ( CodProd, annoProduzione, produttore, modello )
 VALUES ( 'P13', '2015', 'Nintendo', 'Wii U' );


-- INSERT INTO videogioco

INSERT INTO videogioco ( CodProd, nome, dataUscita, piattaforma, softwareHouse )VALUES ( 'P14', 'GOW 1', '2001-04-20', 'PS2', 'Santa Monica' );
INSERT INTO videogioco ( CodProd, nome, dataUscita, piattaforma, softwareHouse )VALUES ( 'P15', 'GOW 2', '2002-04-20', 'PS2', 'Santa Monica');
INSERT INTO videogioco ( CodProd, nome, dataUscita, piattaforma, softwareHouse )VALUES ( 'P16', 'GOW 3', '2010-04-20', 'PS3', 'Santa Monica');
INSERT INTO videogioco ( CodProd, nome, dataUscita, piattaforma, softwareHouse )VALUES ( 'P17', 'GOW', '2018-04-20', 'PS4', 'Santa Monica');
INSERT INTO videogioco ( CodProd, nome, dataUscita, piattaforma, softwareHouse )VALUES ( 'P18', 'GTA', '1999-09-17', 'PS1', 'Rockstar Games' );
INSERT INTO videogioco ( CodProd, nome, dataUscita, piattaforma, softwareHouse )VALUES ( 'P19', 'GTA 2', '2000-09-17', 'PS1', 'Rockstar Games' );
INSERT INTO videogioco ( CodProd, nome, dataUscita, piattaforma, softwareHouse )VALUES ( 'P20', 'GTA 3', '2001-09-17', 'Xbox One', 'Rockstar Games' );
INSERT INTO videogioco ( CodProd, nome, dataUscita, piattaforma, softwareHouse )VALUES ( 'P21', 'GTA 4', '2009-09-17', 'PS4', 'Rockstar Games' );
INSERT INTO videogioco ( CodProd, nome, dataUscita, piattaforma, softwareHouse )VALUES ( 'P22', 'GTA 5', '2020-09-17', 'PS5', 'Rockstar Games' );
INSERT INTO videogioco ( CodProd, nome, dataUscita, piattaforma, softwareHouse )VALUES ( 'P23', 'GTA San Andreas', '2002-09-17', 'Xbox', 'Rockstar Games' );
INSERT INTO videogioco ( CodProd, nome, dataUscita, piattaforma, softwareHouse )VALUES ( 'P24', 'GTA Vice City', '2003-09-17', 'PS2', 'Rockstar Games' );
INSERT INTO videogioco ( CodProd, nome, dataUscita, piattaforma, softwareHouse )VALUES ( 'P25', 'GTA Liberty City', '2005-09-17', 'PS2', 'Rockstar Games' );
INSERT INTO videogioco ( CodProd, nome, dataUscita, piattaforma, softwareHouse )VALUES ( 'P26', 'GTA5', '2013-09-17', 'Xbox One', 'Rockstar Games' );
INSERT INTO videogioco ( CodProd, nome, dataUscita, piattaforma, softwareHouse )VALUES ( 'P27', 'GTA5', '2013-09-17', 'PS4', 'Rockstar Games' );
INSERT INTO videogioco ( CodProd, nome, dataUscita, piattaforma, softwareHouse )VALUES ( 'P28', 'Jak And Daxter', '2001-12-20', 'PS2', 'Naughty Dog' );
INSERT INTO videogioco ( CodProd, nome, dataUscita, piattaforma, softwareHouse )VALUES ( 'P29', 'Jak And Daxter 2', '2002-12-20', 'PS2', 'Naughty Dog' );
INSERT INTO videogioco ( CodProd, nome, dataUscita, piattaforma, softwareHouse )VALUES ( 'P30', 'Jak And Daxter 3', '2003-12-20', 'PS2', 'Naughty Dog' );
INSERT INTO videogioco ( CodProd, nome, dataUscita, piattaforma, softwareHouse )VALUES ( 'P31', 'Jak And Daxter X', '2004-12-20', 'PS2', 'Naughty Dog' );
INSERT INTO videogioco ( CodProd, nome, dataUscita, piattaforma, softwareHouse )VALUES ( 'P32', 'Uncharted 1', '2007-12-20', 'PS3', 'Naughty Dog' );
INSERT INTO videogioco ( CodProd, nome, dataUscita, piattaforma, softwareHouse )VALUES ( 'P33', 'Uncharted 2', '2008-12-20', 'PS3', 'Naughty Dog');
INSERT INTO videogioco ( CodProd, nome, dataUscita, piattaforma, softwareHouse )VALUES ( 'P34', 'Uncharted 3', '2009-12-20', 'PS3', 'Naughty Dog' );
INSERT INTO videogioco ( CodProd, nome, dataUscita, piattaforma, softwareHouse )VALUES ( 'P35', 'Uncharted 4', '2016-12-20', 'PS4', 'Naughty Dog' );
INSERT INTO videogioco ( CodProd, nome, dataUscita, piattaforma, softwareHouse )VALUES ( 'P36', 'Unchartedr TLL', '2017-12-20', 'PS4', 'Naughty Dog' );
INSERT INTO videogioco ( CodProd, nome, dataUscita, piattaforma, softwareHouse )VALUES ( 'P37', 'Spyro', '2001-12-20', 'PS1', 'Insomniac' );
INSERT INTO videogioco ( CodProd, nome, dataUscita, piattaforma, softwareHouse )VALUES ( 'P38', 'KH', '2001-01-25', 'PS2', 'Square Enix' );
INSERT INTO videogioco ( CodProd, nome, dataUscita, piattaforma, softwareHouse )VALUES ( 'P39', 'KH 2', '2002-01-25', 'PS2', 'Square Enix' );
INSERT INTO videogioco ( CodProd, nome, dataUscita, piattaforma, softwareHouse )VALUES ( 'P40', 'KH 3', '2019-01-25', 'PS4', 'Square Enix' );
INSERT INTO videogioco ( CodProd, nome, dataUscita, piattaforma, softwareHouse )VALUES ( 'P41', 'KH 385 days', '2007-01-25', 'DS', 'Square Enix' );
INSERT INTO videogioco ( CodProd, nome, dataUscita, piattaforma, softwareHouse )VALUES ( 'P42', 'KH 2.5 remix', '2013-01-25', 'PS3', 'Square Enix' );
INSERT INTO videogioco ( CodProd, nome, dataUscita, piattaforma, softwareHouse )VALUES ( 'P43', 'KH 1.5 remix', '2013-01-25', 'PS3', 'Square Enix' );
INSERT INTO videogioco ( CodProd, nome, dataUscita, piattaforma, softwareHouse )VALUES ( 'P44', 'KH 2.5 remix', '2013-01-25', 'Xbox One', 'Square Enix');
INSERT INTO videogioco ( CodProd, nome, dataUscita, piattaforma, softwareHouse )VALUES ( 'P45', 'KH 1,5 remix', '2013-01-25', 'Xbox One', 'Square Enix' );
INSERT INTO videogioco ( CodProd, nome, dataUscita, piattaforma, softwareHouse )VALUES ( 'P46', 'Nier', '2008-04-23', 'PS3', 'Square Enix' );
INSERT INTO videogioco ( CodProd, nome, dataUscita, piattaforma, softwareHouse )VALUES ( 'P47', 'Nier Replicant', '2021-04-23', 'PS4', 'Square Enix' );
INSERT INTO videogioco ( CodProd, nome, dataUscita, piattaforma, softwareHouse )VALUES ( 'P48', 'Nier Automata', '2017-04-23', 'PS4', 'Square Enix' );
INSERT INTO videogioco ( CodProd, nome, dataUscita, piattaforma, softwareHouse )VALUES ( 'P49', 'Final Fantasy X', '2002-04-23', 'PS2', 'Square Enix' );
INSERT INTO videogioco ( CodProd, nome, dataUscita, piattaforma, softwareHouse )VALUES ( 'P50', 'Final Fantasy VII', '1997-04-23', 'PS1', 'Square Enix');
INSERT INTO videogioco ( CodProd, nome, dataUscita, piattaforma, softwareHouse )VALUES ( 'P51', 'Final Fantasy VIII', '1998-04-23', 'PS1', 'Square Enix' );
INSERT INTO videogioco ( CodProd, nome, dataUscita, piattaforma, softwareHouse )VALUES ( 'P52', 'Final Fantasy IX', '1999-04-23', 'PS1', 'Square Enix' );
INSERT INTO videogioco ( CodProd, nome, dataUscita, piattaforma, softwareHouse )VALUES ( 'P53', 'Final Fantasy XIII', '2013-04-23', 'PS3', 'Square Enix' );
INSERT INTO videogioco ( CodProd, nome, dataUscita, piattaforma, softwareHouse )VALUES ( 'P54', 'Final Fantasy XV', '2015-04-23', 'PS4', 'Square Enix' );
INSERT INTO videogioco ( CodProd, nome, dataUscita, piattaforma, softwareHouse )VALUES ( 'P55', 'Pokemon Platino', '2005-01-28', 'DS', 'GameFreak' );
INSERT INTO videogioco ( CodProd, nome, dataUscita, piattaforma, softwareHouse )VALUES ( 'P56', 'Pokemon Oro', '2004-01-28', 'DS', 'GameFreak' );
INSERT INTO videogioco ( CodProd, nome, dataUscita, piattaforma, softwareHouse )VALUES ( 'P57', 'Pokemon Sole', '2015-01-28', '3DS', 'GameFreak' );
INSERT INTO videogioco ( CodProd, nome, dataUscita, piattaforma, softwareHouse )VALUES ( 'P58', 'Pokemon Scarlatto', '2022-01-28', 'Switch', 'GameFreak' );
INSERT INTO videogioco ( CodProd, nome, dataUscita, piattaforma, softwareHouse )VALUES ( 'P59', 'Zelda BOTW', '2018-01-28', 'WII U', 'Nintendo' );
INSERT INTO videogioco ( CodProd, nome, dataUscita, piattaforma, softwareHouse )VALUES ( 'P60', 'ZELD BOTW', '2020-01-28', 'Switch', 'Nintendo' );
INSERT INTO videogioco ( CodProd, nome, dataUscita, piattaforma, softwareHouse )VALUES ( 'P61', 'Super Mario Galaxy', '2022-01-28', 'Switch', 'Nintendo' );
INSERT INTO videogioco ( CodProd, nome, dataUscita, piattaforma, softwareHouse )VALUES ( 'P62', 'Super Mario Bros', '2005-01-28', 'DS', 'Nintendo' );
INSERT INTO videogioco ( CodProd, nome, dataUscita, piattaforma, softwareHouse )VALUES ( 'P63', 'Super Mario Bros 2', '2010-01-28', '3DS', 'Nintendo' );
INSERT INTO videogioco ( CodProd, nome, dataUscita, piattaforma, softwareHouse )VALUES ( 'P64', 'Just dance 2014', '2014-01-28', 'WII', 'Nintendo' );


-- insert into gadget

INSERT INTO Gadget ( CodProd, tipoGadget ) VALUES ( 'P65', 'FunkoPop' );
INSERT INTO Gadget ( CodProd, tipoGadget ) VALUES ( 'P66', 'Portachiavi' );
INSERT INTO Gadget ( CodProd, tipoGadget ) VALUES ( 'P67', 'Tazza' );
INSERT INTO Gadget ( CodProd, tipoGadget ) VALUES ( 'P68', 'Maglia' );
INSERT INTO Gadget ( CodProd, tipoGadget ) VALUES ( 'P69', 'Felpa' );
INSERT INTO Gadget ( CodProd, tipoGadget ) VALUES ( 'P70', 'Cappello' );
INSERT INTO Gadget ( CodProd, tipoGadget ) VALUES ( 'P71', 'Action figure' );
INSERT INTO Gadget ( CodProd, tipoGadget ) VALUES ( 'P72', 'Carte yu gi oh' );
INSERT INTO Gadget ( CodProd, tipoGadget ) VALUES ( 'P73', 'Carte magic' );
INSERT INTO Gadget ( CodProd, tipoGadget ) VALUES ( 'P74', 'Carte pokemon' );
INSERT INTO Gadget ( CodProd, tipoGadget ) VALUES ( 'P75', 'Peluche' );
INSERT INTO Gadget ( CodProd, tipoGadget ) VALUES ( 'P76', 'Tappeto' );



-- insert into stand

INSERT INTO Stand ( partitaIva, denominazione, email, sito, sede )VALUES( '01234567891', 'GameShop', 'gameshop@gmail.com', 'www.GameShop.it', 'Milano');
INSERT INTO Stand ( partitaIva, denominazione, email, sito, sede )VALUES( '12345678910', 'GamesMovieShop', 'gamesmovieshop@gmail.com', 'www.GamesMovieShop.it', 'Teramo');
INSERT INTO Stand ( partitaIva, denominazione, email, sito, sede )VALUES( '01234987651', 'TimeToGame', 'timetogame@gmail.com', 'www.TimeToGame.it', 'Milano');
INSERT INTO Stand ( partitaIva, denominazione, email, sito, sede )VALUES( '91234567891', 'GameSpot', 'Gamespot@gmail.com', 'www.GameSpot.it', 'Lucca');
INSERT INTO Stand ( partitaIva, denominazione, email, sito, sede )VALUES( '05432167891', 'NerdShop', 'nerdshop@gmail.com', 'www.NerdShop.it', 'Napoli');
INSERT INTO Stand ( partitaIva, denominazione, email, sito, sede )VALUES( '32104567891', 'LingottoGaming', 'lingottogaming@gmail.com', 'www.LingottoGaming.it', 'Torino');
INSERT INTO Stand ( partitaIva, denominazione, email, sito, sede )VALUES( '01265437891', 'ColossalGames', 'colossalgames@gmail.com', 'www.ColossalGames.it', 'Roma');
INSERT INTO Stand ( partitaIva, denominazione, email, sito, sede )VALUES( '78952567891', 'Games4Fun', 'games4fun@gmail.com', 'www.Games4Fun.it', 'Catania');
INSERT INTO Stand ( partitaIva, denominazione, email, sito, sede )VALUES( '01234567456', 'FantasiaStore', 'fantasiastore@gmail.com', 'www.FantasiaStore.it', 'Rimini');
INSERT INTO Stand ( partitaIva, denominazione, email, sito, sede )VALUES( '01234323291', 'PeraGames', 'peragames@gmail.com', 'www.PeraGames.it', 'Testaccio');
INSERT INTO Stand ( partitaIva, denominazione, email, sito, sede )VALUES( '11234567891', 'Funky', 'funky@gmail.com', 'www.Funky.it', 'Treviso');
INSERT INTO Stand ( partitaIva, denominazione, email, sito, sede )VALUES( '21234567891', 'JapanFag', 'japanfag@gmail.com', 'www.JapanFag.it', 'Bisceglie');
INSERT INTO Stand ( partitaIva, denominazione, email, sito, sede )VALUES( '31234567891', 'GoodAtGamin', 'goodatgamin@gmail.com', 'www.GoodAtGamin.it', 'Milano');
INSERT INTO Stand ( partitaIva, denominazione, email, sito, sede )VALUES( '41234567891', 'SayanStore', 'sayanstore@gmail.com', 'www.SayanStore.it', 'Salerno');
INSERT INTO Stand ( partitaIva, denominazione, email, sito, sede )VALUES( '51234567891', 'Mazinga', 'mazinga@gmail.com', 'www.Mazinga.it', 'Verona');

-- insert into fattura

INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2020-02-16', '51234567891', 'LPDPTR98R03C226E' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2020-02-17', '41234567891', 'MRZFNC92M64H981X' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2020-02-18', '31234567891', 'LPDPTR98R03C226E' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2020-02-19', '21234567891', 'RSSMRA97M49L963L' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2020-02-20', '11234567891', 'MRZFNC92M64H981X' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2020-03-21', '01234323291', 'RSSMRA97M49L963L' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2020-03-22', '01234567456', 'RNLCST96M60A708E' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2020-03-23', '78952567891', 'LPDPTR98R03C226E' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2020-03-24', '01265437891', 'MRZFNC92M64H981X' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2020-03-25', '32104567891', 'MSSLNL95A7F891U' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2020-04-20', '05432167891', 'CSCLSN91T65L388H' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2020-04-21', '91234567891', 'LSHBLL04A01A001J' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2020-04-22', '01234987651', 'MRZFNC92M64H981X' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2020-04-23', '12345678910', 'MCFCHR05A01A001X' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2020-04-24', '01234567891', 'KNWGLL01A01A001M' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2020-05-13', '51234567891', 'MRZFNC92M64H981X' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2020-05-14', '41234567891', 'LSHBLL04A01A001J' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2020-05-15', '31234567891', 'LPDPTR98R03C226E' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2020-06-05', '21234567891', 'KNWGLL01A01A001M' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2020-06-06', '11234567891', 'KNWGLL01A01A001M' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2020-06-07', '01234323291', 'MRZFNC92M64H981X' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2020-06-08', '01234567456', 'RNLCST96M60A708E' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2020-06-09', '78952567891', 'RSSMRA97M49L963L' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2020-09-09', '01265437891', 'LSHBLL04A01A001J' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2020-09-10', '32104567891', 'CSCLSN91T65L388H' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2020-09-11', '05432167891', 'MCFCHR05A01A001X' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2020-09-12', '91234567891', 'MRZFNC92M64H981X' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2020-09-13', '01234567891', 'KNWGLL01A01A001M' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2020-09-23', '12345678910', 'LPDPTR98R03C226E' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2020-09-24', '01234567891', 'ZMBPTR85C19D629S' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2020-09-25', '51234567891', 'LPDPTR98R03C226E' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2020-10-06', '41234567891', 'LSHBLL04A01A001J' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2020-10-07', '31234567891', 'MRZFNC92M64H981X' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2020-10-08', '21234567891', 'MCFCHR05A01A001X' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2020-10-09', '11234567891', 'CSCLSN91T65L388H' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2020-11-02', '01234323291', 'MCFCHR05A01A001X' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2020-11-03', '01234567456', 'KNWGLL01A01A001M' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2020-11-04', '78952567891', 'RSSMRA97M49L963L' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2020-11-05', '01265437891', 'RSSMRA97M49L963L' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2020-11-06', '32104567891', 'MRZFNC92M64H981X' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2020-11-11', '05432167891', 'DCIFNC03M19D029A' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2020-11-12', '91234567891', 'MRZFNC92M64H981X' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2020-11-13', '01234987651', 'DCIFNC03M19D029A' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2020-11-14', '12345678910', 'DCIFNC03M19D029A' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2020-11-25', '01234567891', 'LPDPTR98R03C226E' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2020-11-26', '01265437891', 'MRZFNC92M64H981X' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2020-11-27', '51234567891', 'DCIFNC03M19D029A' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2021-02-16', '41234567891', 'MRZFNC92M64H981X' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2021-02-17', '31234567891', 'RSSMRA97M49L963L' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2021-02-18', '21234567891', 'RNLCST96M60A708E' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2021-02-19', '11234567891', 'LPDPTR98R03C226E' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2021-02-20', '01234323291', 'LSHBLL04A01A001J' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2021-03-21', '01234567456', 'MCFCHR05A01A001X' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2021-03-22', '78952567891', 'KNWGLL01A01A001M' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2021-03-23', '01265437891', 'LSHBLL04A01A001J' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2021-03-24', '32104567891', 'ZMBPTR85C19D629S' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2021-03-25', '05432167891', 'MSSLNL95A7F891U' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2021-04-20', '32104567891', 'KNWGLL01A01A001M' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2021-04-21', '05432167891', 'ZMBPTR85C19D629S' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2021-04-22', '91234567891', 'CSCLSN91T65L388H' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2021-04-23', '01234987651', 'LSHBLL04A01A001J' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2021-04-24', '12345678910', 'RSSMRA97M49L963L' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2021-05-13', '01234567891', 'RSSMRA97M49L963L' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2021-05-14', '78952567891', 'BRWMLL00A01A001U' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2021-05-15', '01234987651', 'DCIFNC03M19D029A' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2021-06-05', '41234567891', 'KNWGLL01A01A001M' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2021-06-06', '51234567891', 'RNLCST96M60A708E' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2021-06-07', '31234567891', 'RSSMRA97M49L963L' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2021-06-08', '21234567891', 'LSHBLL04A01A001J' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2021-06-09', '11234567891', 'RSSMRA97M49L963L' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2021-09-09', '01234323291', 'KNWGLL01A01A001M' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2021-09-10', '01234567456', 'MSSLNL95A7F891U' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2021-09-11', '78952567891', 'RSSMRA97M49L963L' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2021-09-12', '01265437891', 'DCIFNC03M19D029A' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2021-09-13', '32104567891', 'MCFCHR05A01A001X' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2021-09-23', '05432167891', 'RSSMRA97M49L963L' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2021-09-24', '91234567891', 'LSHBLL04A01A001J' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2021-09-25', '12345678910', 'MSSLNL95A7F891U' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2021-10-06', '01234567891', 'RSSMRA97M49L963L' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2021-10-07', '05432167891', 'MSSLNL95A7F891U' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2021-10-08', '51234567891', 'RSSMRA97M49L963L' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2021-10-09', '41234567891', 'LSHBLL04A01A001J' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2021-11-02', '31234567891', 'DCIFNC03M19D029A' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2021-11-03', '21234567891', 'MCFCHR05A01A001X' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2021-11-04', '11234567891', 'KNWGLL01A01A001M' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2021-11-05', '01234567891', 'ZMBPTR85C19D629S' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2021-11-06', '41234567891', 'BRWMLL00A01A001U' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2021-11-11', '51234567891', 'RSSMRA97M49L963L' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2021-11-12', '31234567891', 'RSSMRA97M49L963L' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2021-11-13', '21234567891', 'MSSLNL95A7F891U' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2021-11-14', '11234567891', 'CSCLSN91T65L388H' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2021-11-25', '01234323291', 'DCIFNC03M19D029A' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2021-11-26', '01234567456', 'MSSLNL95A7F891U' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2021-11-27', '78952567891', 'BRWMLL00A01A001U' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2021-11-27', '01265437891', 'RSSMRA97M49L963L' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2021-11-27', '32104567891', 'LSHBLL04A01A001J' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2021-11-27', '05432167891', 'BRWMLL00A01A001U' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2021-11-27', '91234567891', 'KNWGLL01A01A001M' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2021-11-27', '01234987651', 'RSSMRA97M49L963L' );
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( '2021-11-27', '12345678910', 'LSHBLL04A01A001J' );

-- insert into RigaFattuta

INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '1', 'P56', '2', '8', '16');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '1', 'P65', '1', '10', '10');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '2', 'P50', '3', '10', '30');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '3', 'P09', '2', '300', '600');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '3', 'P28', '4', '10', '40');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '3', 'P34', '6', '10', '60');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '4', 'P02', '1', '200', '200');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '5', 'P19', '9', '5', '45');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '6', 'P44', '5', '20', '100');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '6', 'P30', '4', '10', '40');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '6', 'P56', '2', '8', '16');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '7', 'P12', '3', '50', '150');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '8', 'P76', '6', '25', '150');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '8', 'P60', '5', '40', '200');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '9', 'P37', '4', '20', '80');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '9', 'P05', '7', '50', '350');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '10', 'P51', '2', '7', '14');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '11', 'P71', '1', '50', '50');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '12', 'P40', '2', '10', '20');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '13', 'P24', '3', '10', '30');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '13', 'P49', '2', '30', '60');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '14', 'P63', '1', '60', '60');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '15', 'P03', '1', '100', '100');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '16', 'P53', '2', '9', '18');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '16', 'P17', '3', '25', '75');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '17', 'P47', '3', '20', '60');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '18', 'P68', '1', '15', '15');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '19', 'P26', '2', '25', '50');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '20', 'P32', '3', '10', '30');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '20', 'P73', '2', '6', '12');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '21', 'P55', '4', '7', '28');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '21', 'P10', '5', '90', '450');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '22', 'P38', '5', '5', '25');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '23', 'P59', '6', '20', '120');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '24', 'P22', '4', '40', '160');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '24', 'P54', '8', '15', '120');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '24', 'P69', '7', '30', '210');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '25', 'P07', '1', '550', '550');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '25', 'P14', '5', '10', '50');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '26', 'P48', '4', '40', '160');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '27', 'P42', '7', '7', '49');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '28', 'P23', '9', '10', '90');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '29', 'P29', '5', '10', '50');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '30', 'P04', '8', '70', '560');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '31', 'P61', '7', '60', '420');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '32', 'P45', '8', '25', '200');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '33', 'P35', '9', '10', '90');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '33', 'P01', '2', '250', '500');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '34', 'P52', '4', '8', '32');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '34', 'P74', '6', '7', '42');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '35', 'P39', '5', '10', '50');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '35', 'P20', '2', '10', '20');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '36', 'P06', '1', '80', '80');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '37', 'P41', '3', '21', '63');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '38', 'P72', '2', '5', '10');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '39', 'P66', '1', '5', '5');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '39', 'P57', '2', '30', '60');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '40', 'P27', '3', '25', '75');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '40', 'P08', '1', '40', '40');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '41', 'P15', '2', '10', '20');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '42', 'P33', '3', '10', '30');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '43', 'P64', '2', '20', '40');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '44', 'P58', '1', '20', '20');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '44', 'P25', '4', '10', '40');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '45', 'P31', '5', '10', '50');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '46', 'P48', '6', '40', '200');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '47', 'P11', '3', '100', '300');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '47', 'P36', '2', '20', '40');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '47', 'P62', '1', '40', '40');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '48', 'P18', '2', '5', '10');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '49', 'P43', '3', '25', '75');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '49', 'P70', '5', '10', '50');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '50', 'P16', '6', '20', '120');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '50', 'P46', '4', '20', '80');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '51', 'P75', '8', '18', '144');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '51', 'P13', '3', '120', '360');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '52', 'P67', '7', '5', '35');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '52', 'P21', '5', '20', '100');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '53', 'P59', '2', '20', '40');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '54', 'P13', '3', '120', '360');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '55', 'P41', '1', '20', '20');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '56', 'P06', '2', '80', '160');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '57', 'P64', '5', '20', '100');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '58', 'P20', '6', '10', '60');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '59', 'P49', '4', '30', '120');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '59', 'P58', '5', '20', '100');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '59', 'P32', '4', '10', '40');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '60', 'P50', '5', '10', '50');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '60', 'P03', '4', '100', '400');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '61', 'P26', '5', '25', '125');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '62', 'P72', '6', '5', '30');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '63', 'P67', '4', '5', '20');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '63', 'P36', '7', '20', '140');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '63', 'P47', '8', '20', '160');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '64', 'P17', '9', '25', '225');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '64', 'P10', '2', '90', '180');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '65', 'P52', '1', '8', '8');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '65', 'P01', '3', '250', '750');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '66', 'P70', '1', '10', '10');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '67', 'P55', '2', '7', '14');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '68', 'P24', '1', '10', '10');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '69', 'P44', '2', '20', '40');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '69', 'P55', '3', '7', '21');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '70', 'P72', '5', '5', '25');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '70', 'P74', '6', '7', '42');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '71', 'P04', '4', '70', '280');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '71', 'P29', '8', '10', '80');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '72', 'P30', '5', '10', '50');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '73', 'P46', '6', '20', '120');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '74', 'P56', '9', '8', '72');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '74', 'P08', '7', '40', '280');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '75', 'P38', '8', '5', '40');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '76', 'P62', '9', '40', '360');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '77', 'P22', '5', '40', '200');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '77', 'P34', '4', '10', '40');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '78', 'P15', '2', '10', '20');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '78', 'P61', '6', '60', '360');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '78', 'P48', '5', '40', '200');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '79', 'P31', '3', '10', '30');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '80', 'P02', '1', '200', '200');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '80', 'P39', '2', '10', '20');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '81', 'P66', '4', '5', '20');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '81', 'P76', '5', '25', '125');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '81', 'P09', '2', '300', '600');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '82', 'P53', '4', '9', '36');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '82', 'P57', '5', '30', '150');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '83', 'P21', '2', '20', '40');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '84', 'P33', '3', '10', '30');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '85', 'P07', '1', '550', '550');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '85', 'P43', '2', '25', '50');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '85', 'P71', '3', '50', '150');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '86', 'P51', '1', '7', '7');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '86', 'P25', '2', '10', '20');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '87', 'P12', '5', '50', '250');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '87', 'P54', '6', '15', '90');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '88', 'P16', '7', '20', '140');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '89', 'P35', '5', '10', '50');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '89', 'P05', '2', '50', '100');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '90', 'P49', '3', '30', '90');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '90', 'P27', '1', '25', '25');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '91', 'P18', '1', '5', '5');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '91', 'P45', '2', '25', '50');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '92', 'P11', '3', '100', '300');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '93', 'P37', '5', '20', '100');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '94', 'P23', '8', '10', '80');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '94', 'P60', '8', '40', '320');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '94', 'P75', '5', '18', '90');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '94', 'P19', '6', '5', '30');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '94', 'P63', '4', '60', '240');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '95', 'P40', '3', '10', '30');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '95', 'P68', '2', '15', '30');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '95', 'P14', '2', '10', '20');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '96', 'P48', '1', '40', '40');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '96', 'P73', '5', '6', '30');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '97', 'P28', '7', '10', '70');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '98', 'P42', '6', '7', '42');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '98', 'P69', '5', '30', '150');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '99', 'P65', '4', '10', '40');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '99', 'P02', '2', '200', '400');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '99', 'P04', '3', '70', '210');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '100', 'P16', '4', '20', '80');
INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '100', 'P20', '2', '10', '20');

-- insert into partecipa

INSERT INTO Partecipa ( partitaIva, idEvento )VALUES ( '01234567891', 'Cartoomics20');
INSERT INTO Partecipa ( partitaIva, idEvento )VALUES ( '12345678910', 'Romix21');
INSERT INTO Partecipa ( partitaIva, idEvento )VALUES ( '01234987651', 'GardaCon20');
INSERT INTO Partecipa ( partitaIva, idEvento )VALUES ( '91234567891', 'LuccaComix20');
INSERT INTO Partecipa ( partitaIva, idEvento )VALUES ( '51234567891', 'GardaCon20');
INSERT INTO Partecipa ( partitaIva, idEvento )VALUES ( '05432167891', 'Comicon20');
INSERT INTO Partecipa ( partitaIva, idEvento )VALUES ( '32104567891', 'TorinoComix20');
INSERT INTO Partecipa ( partitaIva, idEvento )VALUES ( '01265437891', 'Romix20');
INSERT INTO Partecipa ( partitaIva, idEvento )VALUES ( '78952567891', 'EtnaComix20');
INSERT INTO Partecipa ( partitaIva, idEvento )VALUES ( '01234567456', 'GardaCon21');
INSERT INTO Partecipa ( partitaIva, idEvento )VALUES ( '01234323291', 'ARF20');
INSERT INTO Partecipa ( partitaIva, idEvento )VALUES ( '11234567891', 'TrevisoComix20');
INSERT INTO Partecipa ( partitaIva, idEvento )VALUES ( '21234567891', 'BiComix20');
INSERT INTO Partecipa ( partitaIva, idEvento )VALUES ( '41234567891', 'FantaExpo20');
INSERT INTO Partecipa ( partitaIva, idEvento )VALUES ( '31234567891', 'TorinoComix21');
INSERT INTO Partecipa ( partitaIva, idEvento )VALUES ( '01234567891', 'TrevisoComix21');
INSERT INTO Partecipa ( partitaIva, idEvento )VALUES ( '12345678910', 'Comicon21');
INSERT INTO Partecipa ( partitaIva, idEvento )VALUES ( '01234987651', 'ARF20');
INSERT INTO Partecipa ( partitaIva, idEvento )VALUES ( '91234567891', 'LuccaComix21');
INSERT INTO Partecipa ( partitaIva, idEvento )VALUES ( '51234567891', 'EtnaComix21');
INSERT INTO Partecipa ( partitaIva, idEvento )VALUES ( '05432167891', 'GardaCon20');
INSERT INTO Partecipa ( partitaIva, idEvento )VALUES ( '32104567891', 'Comicon21');
INSERT INTO Partecipa ( partitaIva, idEvento )VALUES ( '01265437891', 'TrevisoComix20');
INSERT INTO Partecipa ( partitaIva, idEvento )VALUES ( '78952567891', 'LuccaComix20');
INSERT INTO Partecipa ( partitaIva, idEvento )VALUES ( '01234567456', 'Cartoomics21');
INSERT INTO Partecipa ( partitaIva, idEvento )VALUES ( '01234323291', 'ARF21');
INSERT INTO Partecipa ( partitaIva, idEvento )VALUES ( '11234567891', 'FantaExpo20');
INSERT INTO Partecipa ( partitaIva, idEvento )VALUES ( '21234567891', 'BiComix21');
INSERT INTO Partecipa ( partitaIva, idEvento )VALUES ( '31234567891', 'TrevisoComix21');
INSERT INTO Partecipa ( partitaIva, idEvento )VALUES ( '01234567891', 'FantaExpo21');
INSERT INTO Partecipa ( partitaIva, idEvento )VALUES ( '01234987651', 'Cartoomics21');
INSERT INTO Partecipa ( partitaIva, idEvento )VALUES ( '91234567891', 'ARF20');
INSERT INTO Partecipa ( partitaIva, idEvento )VALUES ( '51234567891', 'GardaCon21');
INSERT INTO Partecipa ( partitaIva, idEvento )VALUES ( '05432167891', 'TrevisoComix20');
INSERT INTO Partecipa ( partitaIva, idEvento )VALUES ( '32104567891', 'FantaExpo21');
INSERT INTO Partecipa ( partitaIva, idEvento )VALUES ( '01265437891', 'TrevisoComix21');
INSERT INTO Partecipa ( partitaIva, idEvento )VALUES ( '78952567891', 'Cartoomics21');
INSERT INTO Partecipa ( partitaIva, idEvento )VALUES ( '01234567456', 'BiComix21');
INSERT INTO Partecipa ( partitaIva, idEvento )VALUES ( '01234323291', 'BiComix20');
INSERT INTO Partecipa ( partitaIva, idEvento )VALUES ( '21234567891', 'EtnaComix20');
INSERT INTO Partecipa ( partitaIva, idEvento )VALUES ( '31234567891', 'Cartoomics20');


-- INSERT INTO organizza

INSERT INTO Organizza ( codFiscale, idEvento )VALUES ( 'MFFLRN99S85I098A','FantaExpo20');
INSERT INTO Organizza ( codFiscale, idEvento )VALUES ( 'RSSGVN99T94A450B','FantaExpo21'); 
INSERT INTO Organizza ( codFiscale, idEvento )VALUES ( 'PTRMRM98F85A789M','FantaExpo20');
INSERT INTO Organizza ( codFiscale, idEvento )VALUES ( 'MFFLRN99S85I098A','FantaExpo21'); 
INSERT INTO Organizza ( codFiscale, idEvento )VALUES ( 'PTRMRM98F85A789M','Comicon20'); 
INSERT INTO Organizza ( codFiscale, idEvento )VALUES ( 'NSLGVN99G65S854V','Comicon21'); 
INSERT INTO Organizza ( codFiscale, idEvento )VALUES ( 'MRTMRC80T54K654U','Comicon21');  
INSERT INTO Organizza ( codFiscale, idEvento )VALUES ( 'MRTMRC80T54K654U','LuccaComix20');
INSERT INTO Organizza ( codFiscale, idEvento )VALUES ( 'DSTCRM90Q12T789M','LuccaComix21'); 
INSERT INTO Organizza ( codFiscale, idEvento )VALUES ( 'GGTGRR94Q12T789M','LuccaComix20');
INSERT INTO Organizza ( codFiscale, idEvento )VALUES ( 'MRTMRC80T54K654U','LuccaComix21'); 
INSERT INTO Organizza ( codFiscale, idEvento )VALUES ( 'RSSGVN99T94A450B','LuccaComix20');
INSERT INTO Organizza ( codFiscale, idEvento )VALUES ( 'MFFLRN99S85I098A','LuccaComix21'); 
INSERT INTO Organizza ( codFiscale, idEvento )VALUES ( 'MRTMRC80T54K654U','BiComix20');  
INSERT INTO Organizza ( codFiscale, idEvento )VALUES ( 'GGTGRR94Q12T789M','BiComix21'); 
INSERT INTO Organizza ( codFiscale, idEvento )VALUES ( 'MFFBTR84Q12T789M','GardaCon20');
INSERT INTO Organizza ( codFiscale, idEvento )VALUES ( 'MFFLRN99S85I098A','GardaCon21');
INSERT INTO Organizza ( codFiscale, idEvento )VALUES ( 'RSSGVN99T94A450B','EtnaComix20');
INSERT INTO Organizza ( codFiscale, idEvento )VALUES ( 'PTRMRM98F85A789M','EtnaComix21');
INSERT INTO Organizza ( codFiscale, idEvento )VALUES ( 'NSLGVN99G65S854V','Romix20');
INSERT INTO Organizza ( codFiscale, idEvento )VALUES ( 'MRTMRC80T54K654U','Romix21');
INSERT INTO Organizza ( codFiscale, idEvento )VALUES ( 'MFFLRN99S85I098A','EtnaComix21');
INSERT INTO Organizza ( codFiscale, idEvento )VALUES ( 'MRTMRC80T54K654U','Romix20');
INSERT INTO Organizza ( codFiscale, idEvento )VALUES ( 'NSLGVN99G65S854V','Romix21');
INSERT INTO Organizza ( codFiscale, idEvento )VALUES ( 'DSTCRM90Q12T789M','TrevisoComix20');
INSERT INTO Organizza ( codFiscale, idEvento )VALUES ( 'MRTMRC80T54K654U','TrevisoComix21');
INSERT INTO Organizza ( codFiscale, idEvento )VALUES ( 'GGTGRR94Q12T789M','ARF20');
INSERT INTO Organizza ( codFiscale, idEvento )VALUES ( 'MFFBTR84Q12T789M','ARF21');
INSERT INTO Organizza ( codFiscale, idEvento )VALUES ( 'NSLGVN99G65S854V','TorinoComix20');
INSERT INTO Organizza ( codFiscale, idEvento )VALUES ( 'MRTMRC80T54K654U','TorinoComix21');
INSERT INTO Organizza ( codFiscale, idEvento )VALUES ( 'GGTGRR94Q12T789M','Cartoomics20');
INSERT INTO Organizza ( codFiscale, idEvento )VALUES ( 'RSSGVN99T94A450B','Cartoomics21');  

-- INSERT INTO Espone 
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '01234987651', 'P01', '1', '150', '250' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '31234567891', 'P01', '1', '150', '250' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '01234987651', 'P02', '1', '100', '200' ); 
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '21234567891', 'P02', '1', '100', '200' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '05432167891', 'P02', '1', '100', '200' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '91234567891', 'P03', '1', '170', '100' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '01234567891', 'P03', '1', '170', '100' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '01234323291', 'P04', '1', '100', '70' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '01234987651', 'P04', '1', '100', '70' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '01234567891', 'P04', '1', '100', '70' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '31234567891', 'P05', '1', '125', '50' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '01265437891', 'P05', '1', '125', '50' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '01234323291', 'P06', '1', '130', '80' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '32104567891', 'P06', '1', '130', '80' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '11234567891', 'P07', '1', '130', '80' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '32104567891', 'P07', '1', '200', '550' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '01265437891', 'P08', '1', '250', '40' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '32104567891', 'P08', '1', '250', '40' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '31234567891', 'P09', '1', '250', '40' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '51234567891', 'P09', '1', '170', '300' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '78952567891', 'P10', '1', '180', '90' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '01234323291', 'P10', '1', '180', '90' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '51234567891', 'P11', '1', '180', '90' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '01234323291', 'P11', '1', '230', '100' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '01234567456', 'P12', '1', '180', '90' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '41234567891', 'P12', '1', '250', '50' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '11234567891', 'P13', '1', '300', '120' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '78952567891', 'P13', '1', '300', '120' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '01265437891', 'P14', '1', '300', '10' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '05432167891', 'P15', '1', '300', '10' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '51234567891', 'P16', '1', '300', '20' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '78952567891', 'P17', '1', '300', '25' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '11234567891', 'P18', '1', '300', '5' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '11234567891', 'P19', '1', '300', 5 );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '11234567891', 'P20', '1', '300', '10' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '32104567891', 'P20', '1', '300', '10' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '31234567891', 'P21', '1', '300', 20 );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '01265437891', 'P22', '1', '300', '40' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '01234567891', 'P23', '1', '300', '10' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '01234987651', 'P24', '1', '300', '10' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '01234567891', 'P25', '1', '300', '10' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '21234567891', 'P26', '1', '300', '25' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '21234567891', 'P27', '1', '300', '25' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '05432167891', 'P28', '1', '300', '10' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '01234323291', 'P29', '1', '300', '10' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '05432167891', 'P30', '1', '300', '10' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '21234567891', 'P31', '1', '300', '10' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '05432167891', 'P32', '1', '300', '10' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '21234567891', 'P33', '1', '300', '10' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '31234567891', 'P34', '1', '300', '10' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '51234567891', 'P35', '1', '300', '10' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '51234567891', 'P36', '1', '300', '20' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '01234567456', 'P37', '1', '300', '20' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '01234567456', 'P38', '1', '300', '5' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '05432167891', 'P39', '1', '300', '10' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '01265437891', 'P40', '1', '300', '10' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '01234567456', 'P41', '1', '300', '20' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '11234567891', 'P42', '1', '300', '7' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '11234567891', 'P43', '1', '300', '25' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '21234567891', 'P44', '1', '300', '20' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '41234567891', 'P45', '1', '300', '25' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '78952567891', 'P46', '1', '300', '20' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '01234567891', 'P47', '1', '300', '20' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '32104567891', 'P48', '1', '300', '40' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '05432167891', 'P48', '1', '300', '40' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '21234567891', 'P49', '1', '300', '30' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '41234567891', 'P50', '1', '300', '10' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '32104567891', 'P51', '1', '300', '7' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '01234987651', 'P52', '1', '300', '8' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '41234567891', 'P53', '1', '300', '9' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '41234567891', 'P54', '1', '300', '15' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '21234567891', 'P55', '1', '300', '7' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '01265437891', 'P56', '1', '300', '8' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '41234567891', 'P57', '1', '300', '30' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '05432167891', 'P58', '1', '300', '20' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '78952567891', 'P59', '1', '300', '20' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '41234567891', 'P60', '1', '300', '40' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '12345678910', 'P61', '1', '300', '60' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '05432167891', 'P62', '1', '300', '40' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '12345678910', 'P63', '1', '300', '60' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '05432167891', 'P64', '1', '300', '20' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '01234987651', 'P65', '1', '170', '10' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '51234567891', 'P66', '1', '180', '5' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '01234323291', 'P67', '1', '200', '5' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '31234567891', 'P68', '1', '190', '15' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '01265437891', 'P69', '1', '180', '30' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '41234567891', 'P70', '1', '170', '10' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '05432167891', 'P71', '1', '160', '50' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '11234567891', 'P72', '1', '150', '5' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '32104567891', 'P73', '1', '140', '6' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '11234567891', 'P74', '1', '130', '7' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '11234567891', 'P75', '1', '120', '18' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '51234567891', 'P76', '1', '100', '25' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '32104567891', 'P14', '1', '300', '10' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '12345678910', 'P15', '1', '300', '10' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '21234567891', 'P16', '1', '300', '20' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '12345678910', 'P16', '1', '300', '20' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '51234567891', 'P17', '1', '300', '25' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '41234567891', 'P18', '1', '300', '5' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '78952567891', 'P19', '1', '300', 5 );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '12345678910', 'P20', '1', '300', '10' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '01234323291', 'P21', '1', '300', 20 );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '91234567891', 'P22', '1', '300', '40' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '78952567891', 'P23', '1', '300', '10' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '31234567891', 'P24', '1', '300', '10' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '12345678910', 'P25', '1', '300', '10' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '01234987651', 'P26', '1', '300', '25' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '32104567891', 'P27', '1', '300', '25' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '31234567891', 'P28', '1', '300', '10' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '12345678910', 'P29', '1', '300', '10' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '01234323291', 'P30', '1', '300', '10' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '01234567891', 'P31', '1', '300', '10' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '11234567891', 'P32', '1', '300', '10' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '91234567891', 'P33', '1', '300', '10' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '91234567891', 'P34', '1', '300', '10' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '31234567891', 'P35', '1', '300', '10' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '01234567891', 'P36', '1', '300', '20' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '01265437891', 'P37', '1', '300', '20' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '32104567891', 'P38', '1', '300', '5' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '11234567891', 'P39', '1', '300', '10' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '91234567891', 'P40', '1', '300', '10' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '01265437891', 'P41', '1', '300', '20' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '91234567891', 'P42', '1', '300', '7' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '31234567891', 'P43', '1', '300', '25' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '01234323291', 'P44', '1', '300', '20' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '11234567891', 'P45', '1', '300', '25' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '21234567891', 'P46', '1', '300', '20' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '41234567891', 'P47', '1', '300', '20' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '12345678910', 'P48', '1', '300', '40' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '05432167891', 'P49', '1', '300', '30' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '91234567891', 'P50', '1', '300', '10' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '01234567891', 'P51', '1', '300', '7' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '21234567891', 'P52', '1', '300', '8' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '51234567891', 'P53', '1', '300', '9' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '01265437891', 'P54', '1', '300', '15' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '01234323291', 'P55', '1', '300', '7' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '51234567891', 'P56', '1', '300', '8' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '01265437891', 'P57', '1', '300', '30' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '12345678910', 'P58', '1', '300', '20' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '01234567456', 'P59', '1', '300', '20' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '78952567891', 'P60', '1', '300', '40' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '51234567891', 'P61', '1', '300', '60' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '51234567891', 'P62', '1', '300', '40' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '78952567891', 'P63', '1', '300', '60' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '01234987651', 'P64', '1', '300', '20' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '51234567891', 'P65', '1', '170', '10' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '01265437891', 'P66', '1', '180', '5' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '01234567891', 'P67', '1', '200', '5' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '01265437891', 'P68', '1', '190', '15' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '91234567891', 'P69', '1', '180', '30' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '31234567891', 'P70', '1', '170', '10' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '11234567891', 'P71', '1', '160', '50' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '78952567891', 'P72', '1', '150', '5' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '11234567891', 'P73', '1', '140', '6' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '21234567891', 'P74', '1', '130', '7' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '78952567891', 'P75', '1', '120', '18' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '78952567891', 'P76', '1', '100', '25' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '01265437891', 'P48', '1', '100', '200' );  
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '01234987651', 'P49', '1', '100', '200' ); 
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '51234567891', 'P55', '1', '100', '200' ); 
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '01234323291', 'P56', '1', '100', '200' ); 
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '12345678910', 'P72', '1', '100', '200' ); 
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '12345678910', 'P01', '1', '150', '250' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '31234567891', 'P02', '1', '100', '200' ); 
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '01234987651', 'P03', '1', '170', '100' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '31234567891', 'P04', '1', '100', '70' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '01234323291', 'P05', '1', '125', '50' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '11234567891', 'P06', '1', '130', '80' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '01265437891', 'P07', '1', '130', '80' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '51234567891', 'P08', '1', '250', '40' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '78952567891', 'P09', '1', '170', '300' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '51234567891', 'P10', '1', '180', '90' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '01234567456', 'P11', '1', '230', '100' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '11234567891', 'P12', '1', '180', '90' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '01265437891', 'P13', '1', '300', '120' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '05432167891', 'P14', '1', '300', '10' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '51234567891', 'P15', '1', '300', '10' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '78952567891', 'P16', '1', '300', '20' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '01265437891', 'P20', '1', '300', '10' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '01265437891', 'P21', '1', '300', 20 );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '01234987651', 'P22', '1', '300', '40' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '01234987651', 'P23', '1', '300', '10' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '01234567891', 'P24', '1', '300', '10' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '01234323291', 'P28', '1', '300', '10' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '01234567456', 'P29', '1', '300', '10' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '01234567456', 'P30', '1', '300', '10' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '05432167891', 'P31', '1', '300', '10' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '21234567891', 'P32', '1', '300', '10' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '31234567891', 'P33', '1', '300', '10' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '51234567891', 'P34', '1', '300', '10' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '51234567891', 'P59', '1', '300', '20' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '12345678910', 'P60', '1', '300', '40' );
INSERT INTO Espone ( partitaIva, CodProd, disponibilita, numPezzi, prezzo )
VALUES ( '05432167891', 'P61', '1', '300', '60' );

/*
-- Aggiungi un nuovo evento
INSERT INTO Evento (idEvento, luogo, anno, dataInizio, dataFine) VALUES(? , ? , ? , ? , ? , ? , ?);


-- Registra l'acquisto di un biglietto
INSERT INTO Biglietto (id, tipo, dataValidita, prezzo, codFiscale, idEvento)VALUES (? , ? , ? , ? , ? , ?);  


-- Registra la vendita di un prodotto
INSERT INTO Fattura ( dataFattura, partitaIva, codFiscale )VALUES ( ?, ?, ?);

INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale)VALUES ( '?', '?', '?', '?', '?');

UPDATE Espone
SET numPezzi = numPezzi - [?]
WHERE CodProd = [?];

*/

-- Stampa numero prodotti acquistati da ogni partecipante
SELECT P.nome, P.cognome, sum(quantita) 
FROM Partecipante as P, Fattura as F, RigaFattura as R
WHERE P.codFiscale = F.codFiscale AND R.idFattura = F.idFattura
group by P.codFiscale 
order by P.cognome
;

-- selezionare l'idEvento, la partitaIva la sede e il luogo di tutti gli stand che hanno partecipato ad un evento, in cui
-- la loro sede coincide con il luogo dell'evento stesso
SELECT S.denominazione, S.sede, E.idEvento, E.luogo
FROM Stand as S, Partecipa as P, Evento as E
WHERE S.partitaIva=P.partitaIva AND P.IdEvento=E.idEvento AND S.sede=E.luogo
;


-- selezionare il nome e il cognome degli amministratori nati a Milano
SELECT A.nome, A.cognome
FROM Amministratore as A
WHERE A.città='Milano'
;

-- selezionare il nome di tutte le partecipanti di sesso femminile
-- che hanno partecipato ad un qualsiasi evento Gardacon
SELECT P.nome
FROM partecipante as P, evento as E, biglietto as B
WHERE P.codFiscale=B.codFiscale AND B.idEvento=E.idEvento AND P.sesso='F' AND B.idEvento like'Gardacon%'
;

-- selezionare il totale speso in tutti gli eventi da tutti i partecipanti di nazionalità inglese
SELECT sum(R.PrezzoTotale) as SommaPrezzo
FROM evento as E, Fattura as F, Rigafattura as R, partecipante as P, biglietto as B
WHERE R.idFattura = F.idFattura AND F.codFiscale=P.codFiscale AND P.codFiscale = B.codFiscale 
AND B.idEvento=E.idEvento AND P.nazionalita='ENG'
;

-- selezionare il codice Fiscale e il codProdotto di tutti i videogiochi gta5 venduti a partecipanti di nome Francesco
SELECT PA.codFiscale, P.codProd
FROM videogioco as V, prodotto as P, Fattura as F, rigafattura as R, partecipante as PA
WHERE R.CodProd=P.CodProd AND F.idFattura=R.IDFattura AND F.codFiscale=PA.codFiscale AND V.nome='GTA5' AND PA.nome='Francesco'
order by P.codProd
;

-- Stampa elenco prodotti venduti che hanno un prezzo unitario maggiore del prezzo unitario medio
SELECT R.codProd, R.PrezzoUnitario
FROM rigafattura as R 
WHERE R.PrezzoUnitario > ( SELECT AVG (R.PrezzoUnitario) 
FROM rigafattura as R )
order by R.PrezzoUnitario
;



-- selezionare la partita iva e il codProdotto di tutti gli stand che hanno venduto console 
-- ps4 e non xbox one
SELECT S.partitaIva, s.denominazione
FROM stand as S, prodotto as PR, rigafattura as R, Fattura as F, Console as C
WHERE PR.CodProd=R.CodProd AND R.idFattura=F.idFattura AND PR.CodProd=C.CodProd AND S.partitaIva = F.partitaIva 
		AND C.modello='PS4' AND NOT EXISTS (
			SELECT S2.partitaIva
			FROM stand as S2 , prodotto as PR2, rigafattura as R2, Fattura as F2, Console as C2
			WHERE PR2.CodProd=R2.CodProd AND R2.idFattura=F2.idFattura AND PR2.CodProd=C2.CodProd 
					AND S2.partitaIva = F2.partitaIva AND C2.modello='Xbox One' AND S.partitaIva=S2.partitaIva) 
;




