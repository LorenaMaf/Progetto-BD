import java.sql.*;
import java.util.Scanner;

public class QueryExecutor implements AutoCloseable {
	
	static final String JDBC_DRIVER = "com.mysql.jdbc.Driver";
	public final static String DBADDRESS = "jdbc:mysql://localhost:3306/FantasyEvent";
	public final static String USER ="root";
	public final static String PWD = "?";
	private Connection conn;

	public QueryExecutor() throws SQLException {
		conn = DriverManager.getConnection(DBADDRESS, USER, PWD);
	}

	public void executeQuery(int userChoice) throws SQLException {
		Statement stmt = null;
	    String sql;
	    ResultSet rs;
	    try {
	    	stmt = conn.createStatement();
	        switch (userChoice) {

	        	case 1: {
	        		System.out.println();
	   				System.out.println("QUERY 1:");
	   				// prima query
	   			      
	   			    try (Scanner scan = new Scanner(System.in)) {
	   			    	System.out.print("Inserisci l'idEvento: ");
	   					String idEvento = scan.nextLine();
	   					System.out.print("Inserisci il luogo: ");
	   					String luogo = scan.nextLine();
	   					System.out.print("Inserisci l'anno: ");
	   					int anno = scan.nextInt();
	   					scan.nextLine();
	   					System.out.println("Inserisci la prima data (YYYY-MM-DD):");
	   					String dataInserimento = scan.nextLine();
	   					Date Data1 = Date.valueOf(dataInserimento);
	   					System.out.println("Inserisci la seconda data (YYYY-MM-DD):");
	   					String dataInserimento2 = scan.nextLine();
	   					Date Data2 = Date.valueOf(dataInserimento2);
	   					

	   					// Crea la query SQL
	   					String query = "INSERT INTO Evento (idEvento, luogo, anno, dataInizio, dataFine) "
	   					               + "VALUES ('" + idEvento + "', '" + luogo + "', " + anno + ", '" + Data1 + "','" + Data2 +"' )";

	   					// Esegui la query
	   					stmt.executeUpdate(query);
	   						  
	   				
	   					System.out.println("Inserimento avvenuto con successo!");
	   					stmt.close();
	   			    }catch (SQLException e) {
	   			    	System.out.println("Errore durante l'inserimento: " + e.getMessage());
	   				}
	   				break;
	        	}
	                
	        	
	   			case 2: {
	   				System.out.println();
	   				System.out.println("QUERY 2:");
	   				// seconda query
	   				try (Scanner scan = new Scanner(System.in)) {
	   					System.out.print("Inserisci l'id del biglietto: ");
						String id = scan.nextLine();
						System.out.print("Inserisci il tipo (Giornaliero/Abbonamento): ");
						String tipo = scan.nextLine();
						System.out.println("Inserisci la data di validità (YYYY-MM-DD):");
						String dataInserita = scan.nextLine();
						Date data = Date.valueOf(dataInserita);
						System.out.print("Inserisci il prezzo: ");
						double prezzo = scan.nextDouble();
						scan.nextLine();
						System.out.println("Inserisci il codice fiscale dell'acquirente:");
						String codFiscale = scan.nextLine();
						System.out.println("Inserisci l'id dell'evento di riferimento:");
						String idEvento = scan.nextLine();
						scan.close();

						// Crea la query SQL
						String query = "INSERT INTO Biglietto (id, tipo, dataValidita, prezzo, codFiscale, idEvento) "
							           + "VALUES ('" + id + "', '" + tipo + "', '" + data + "', '" + prezzo + "','" + codFiscale +"','" + idEvento +"'  )";

						// Esegui la query
						stmt.executeUpdate(query);
							  
	   				System.out.println("Inserimento avvenuto con successo!");
					stmt.close();
				}catch (SQLException e) {
					System.out.println("Errore durante l'inserimento: " + e.getMessage());
				}
				break;
			}

	   			
	   			case 3: {
	   				System.out.println();
	   				System.out.println("QUERY 3:");
	   				// terza query
				    try (Scanner scan = new Scanner(System.in)) {
				    	System.out.print("Inserisci l'id della fattura: ");
						String id = scan.nextLine();
						System.out.println("Inserisci la data di emissione (YYYY-MM-DD):");
						String dataInserimento = scan.nextLine();
						Date Data = Date.valueOf(dataInserimento);
						System.out.println("Inserisci la partita IVA del venditore:");
						String PIva = scan.nextLine();
						System.out.println("Inserisci il codice fiscale dell'acquirente:");
						String codFiscale = scan.nextLine();
							

						// Crea la query SQL
						String query1 = "INSERT INTO Fattura ( IDFattura, dataFattura, partitaIva, codFiscale ) "
							           + "VALUES ('" + id + "', '" + Data + "', '" + PIva + "', '" + codFiscale +"'  )";

						// Esegui la query
						stmt.executeUpdate(query1);
				    
						
						try (Scanner scanner = new Scanner(System.in)) {
							System.out.print("Inserisci il Codice Prodotto: ");
							String CodProd = scanner.nextLine();
							System.out.println("Inserisci la quantita acquistata:");
							int quantita = scanner.nextInt();
							System.out.println("Inserisci il prezzo unitario:");
							double prezzo1 = scanner.nextDouble();
							System.out.println("Inserisci il prezzo totale:");
							double prezzotot = scanner.nextDouble();
					
								
			
							// Crea la query SQL
							String query2 = "INSERT INTO RigaFattura ( IDFattura, CodProd, Quantita, PrezzoUnitario, PrezzoTotale) "
										   + "VALUES ('" + id + "', '" + CodProd + "', '" + quantita + "', '" + prezzo1 +"', '" + prezzotot +"')";
			
							// Esegui la query
							stmt.executeUpdate(query2);
							
							//Crea la query di update
							String query3 = "UPDATE Espone\r\n"
									+ "SET numPezzi = numPezzi - '"+quantita+"'\r\n"
									+ "WHERE CodProd ='" + CodProd + "' AND partitaIva="+PIva+" ";
							
							// Esegui la query
							stmt.executeUpdate(query3);
							System.out.println("decremento avvenuto con successo!");
						}
						System.out.println("Inserimento avvenuto con successo!");
						stmt.close();
					}catch (SQLException e) {
						System.out.println("Errore durante l'inserimento: " + e.getMessage());
					}
					break;
	   			}
					
	   			
	   			case 4: {
	   				System.out.println();
	   				System.out.println("QUERY 4:");
	   				// quarta query
	   			    sql = "SELECT P.nome, P.cognome, sum(quantita) FROM Partecipante as P, Fattura as F, RigaFattura as R WHERE P.codFiscale = F.codFiscale AND R.idFattura = F.idFattura group by P.codFiscale order by P.cognome ";
	   			    rs = stmt.executeQuery(sql);
	   			    while (rs.next()) {
	   			    	String Pnome = rs.getString("P.nome");
	   			        String Pcognome = rs.getString("P.cognome");
	   			        int sum = rs.getInt("sum(quantita)");
	   			        System.out.println("P. Nome: " + Pnome + ", P. Cognome: " + Pcognome + ", Somma : " + sum);
	   			        System.out.println();
	   			    }
	   			    rs.close();
	   			    System.out.println();
	   				break;
	   			}
	   			
	   			case 5: {
	   				System.out.println();
	   				System.out.println("QUERY 5:");
	   				// quinta query
	   			    sql = "				SELECT S.denominazione, S.sede, E.idEvento, E.luogo\r\n"
	   			      		+ "			FROM Stand as S, Partecipa as P, Evento as E\r\n"
	   			      		+ "			WHERE S.partitaIva=P.partitaIva AND P.IdEvento=E.idEvento AND S.sede=E.luogo";
	   			    rs = stmt.executeQuery(sql);
	   			    while (rs.next()) {
	   			    	String denominazione = rs.getString("S.denominazione");
	   			        String sede = rs.getString("S.sede");
	   			        String evento = rs.getString("E.idEvento");
	   			        String luogo = rs.getString("E.luogo");
	   			        System.out.println("S.denominazione: " + denominazione + ", S.sede: " + sede + ", E.idEvento : " + evento + ", E.luogo : " + luogo);
	   			        System.out.println();
	   			    }
	   			    rs.close();
	   			    System.out.println();
	   				break;
	   			}
	   			
	   			case 6: {
	   				System.out.println();
	   				System.out.println("QUERY 6:");
	   				// sesta query
	   			    sql = "				SELECT A.nome, A.cognome\r\n"
	   			      		+ "			FROM Amministratore as A\r\n"
	   			      		+ "			WHERE A.città='Milano'";
	   			    rs = stmt.executeQuery(sql);
	   			    while (rs.next()) {
	   			    	String nome = rs.getString("A.nome");
	   			        String cognome = rs.getString("A.cognome");
	   			        System.out.println("Nome: " + nome + ", Cognome: " + cognome );
	   			        System.out.println();
	   			    }
	   			    rs.close();
	   			    System.out.println();
	   				break;
	   			}

	   			case 7: {
	   				System.out.println();
	   				System.out.println("QUERY 7:");
	   				// settima query
	   			    sql = "		SELECT P.nome\r\n"
	   			      		+ "	FROM partecipante as P, evento as E, biglietto as B\r\n"
	   			      		+ "	WHERE P.codFiscale=B.codFiscale AND B.idEvento=E.idEvento AND P.sesso='F' AND B.idEvento like'Gardacon%'";
	   			    rs = stmt.executeQuery(sql);
	   			    while (rs.next()) {
	   			        String nome = rs.getString("P.nome");
	   			        System.out.println("Nome: " + nome );
	   			        System.out.println();
	   			     }
	   			     rs.close();
	   			     System.out.println();
	   			     break;
	   			}
	   			
	   			case 8: {
	   				System.out.println();
	   				System.out.println("QUERY 8:");
	   				// ottava query
	   			    sql = "		SELECT sum(R.PrezzoTotale) as SommaPrezzo\r\n"
	   			      		+ "	FROM evento as E, Fattura as F, Rigafattura as R, partecipante as P, biglietto as B\r\n"
	   			      		+ "	WHERE R.idFattura = F.idFattura AND F.codFiscale=P.codFiscale AND P.codFiscale = B.codFiscale \r\n"
	   			      		+ "			AND B.idEvento=E.idEvento AND P.nazionalita='ENG'";
	   			    rs = stmt.executeQuery(sql);
	   			    while (rs.next()) {
	   			    	double totale = rs.getDouble("SommaPrezzo");
	   			        System.out.println("Totale: " + totale );
	   			        System.out.println();
	   			    }
	   			    rs.close();
	   			    System.out.println();
	   				break;
	   			}
	   			
	   			case 9: {
	   				System.out.println();
	   				System.out.println("QUERY 9:");
	   				// nona query
	   			    sql = "    SELECT PA.codFiscale, P.codProd\r\n"
	   			      		+ "FROM videogioco as V, prodotto as P, Fattura as F, rigafattura as R, partecipante as PA\r\n"
	   			      		+ "WHERE R.CodProd=P.CodProd AND F.idFattura=R.IDFattura AND F.codFiscale=PA.codFiscale AND V.nome='GTA5' AND PA.nome='Francesco' order by P.codProd";
	   			    rs = stmt.executeQuery(sql);
	   			    while (rs.next()) {
	   			        String codiceFiscale = rs.getString("PA.codFiscale");
	   			        String cProd = rs.getString("P.codProd");
	   			        System.out.println("Codice Fiscale: " + codiceFiscale + ", Codice Prodotto: " + cProd );
	   			       
	   			    }
	   			    rs.close();
	   			    System.out.println();
	   				break;
	   			}
	   			
	   			case 10: {
	   				System.out.println();
	   				System.out.println("QUERY 10:");
	   				// decima query
	   			    sql = "    SELECT R.codProd, R.PrezzoUnitario\r\n"
	   			    		+ "FROM rigafattura as R \r\n"
	   			    		+ "WHERE R.PrezzoUnitario > ( SELECT AVG (R.PrezzoUnitario) \r\n"
	   			    		+ "FROM rigafattura as R ) order by R.PrezzoUnitario";
	   			    rs = stmt.executeQuery(sql);
	   			    while (rs.next()) {
	   			        String cProd = rs.getString("R.codProd");
	   			        double prezzo = rs.getDouble("R.PrezzoUnitario");
	   			        System.out.println("Codice Prodotto: " + cProd + ", Prezzo Unitario: " + prezzo );
	   			      
	   			    }
	   			    rs.close();
	   			    System.out.println();
	   				break;
	   			}
	   			
	   			
	   			case 11: {
	   				System.out.println();
	   				System.out.println("QUERY 11:");
	   				// undicesima query
	   			    sql = "				SELECT S.partitaIva, s.denominazione\r\n"
	   			      		+ "			FROM stand as S, prodotto as PR, rigafattura as R, Fattura as F, Console as C\r\n"
	   			      		+ "			WHERE PR.CodProd=R.CodProd AND R.idFattura=F.idFattura AND PR.CodProd=C.CodProd AND S.partitaIva = F.partitaIva \r\n"
	   			      		+ "					AND C.modello='PS4' AND NOT EXISTS (\r\n"
	   			      		+ "						SELECT S2.partitaIva\r\n"
	   			      		+ "						FROM stand as S2 , prodotto as PR2, rigafattura as R2, Fattura as F2, Console as C2\r\n"
	   			      		+ "						WHERE PR2.CodProd=R2.CodProd AND R2.idFattura=F2.idFattura AND PR2.CodProd=C2.CodProd \r\n"
	   			      		+ "								AND S2.partitaIva = F2.partitaIva AND C2.modello='Xbox One' AND S.partitaIva=S2.partitaIva) ";
	   			     rs = stmt.executeQuery(sql);
	   			     while (rs.next()) {
	   			    	 String partitaIva = rs.getString("S.partitaIva");
	   			    	 String nome = rs.getString("s.denominazione");
	   			    	 System.out.println("PartitaIva: " + partitaIva + ", Nome: " + nome);
	   			    	 System.out.println();
	   			     }
	   			     rs.close();
	   			     System.out.println();
	   			     break;
	   			}
	   			
	   			
	   			default: {
	   				System.out.println();
	   				System.out.println("Scelta non presente");
	   				System.out.println();
	   				break;
	   			}
	          
	        }
	    } finally {
	    	if (stmt != null) {
	    		stmt.close();
	        }
	    }
	}

	@Override
	public void close() throws Exception {
		if (conn != null) {
			conn.close();
		  }		      
	}
}
