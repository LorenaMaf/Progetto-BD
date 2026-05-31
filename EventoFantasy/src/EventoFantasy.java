import java.util.Scanner;
import java.sql.SQLException;


public class EventoFantasy {
	  static final String JDBC_DRIVER = "com.mysql.jdbc.Driver";
	  public final static String DBADDRESS = "jdbc:mysql://localhost:3306/FantasyEvent";
	  public final static String USER ="root";
	  public final static String PWD = "?";


	  public static void main(String[] args) throws Exception {


		Scanner sc = new Scanner(System.in);
		int userChoice = 0;
		QueryExecutor executor = null;
		try {
			executor = new QueryExecutor();
			System.out.println();
			System.out.println("Vuoi :");
	    	System.out.println("1: Aggiungere un nuovo evento");
	    	System.out.println("2: Registrare l'acquisto di un biglietto");
	    	System.out.println("3: Registrare la vendita di un prodotto");
	    	System.out.println("4: Stampare numero prodotti acquistati da ogni partecipante");
	    	System.out.println("5: selezionare l'idEvento, la partitaIva la sede e il luogo di tutti gli stand che hanno partecipato ad un evento,\r\n"
	    			+ " in cui la loro sede coincide con il luogo dell'evento stesso");
	    	System.out.println("6: selezionare il nome e il cognome degli amministratori nati a Milano");
	    	System.out.println("7: selezionare il nome di tutte le partecipanti di sesso femminile che hanno partecipato ad un qualsiasi evento Gardacon");
	    	System.out.println("8: selezionare il totale speso in tutti gli eventi da tutti i partecipanti di nazionalità inglese");
	    	System.out.println("9: selezionare il codice Fiscale e il codProdotto di tutti i videogiochi gta5 venduti a partecipanti di nome Francesco");
	    	System.out.println("10: Stampa elenco prodotti venduti che hanno un prezzo unitario maggiore del prezzo unitario medio");
	    	System.out.println("11: selezionare la partita iva e il codProdotto di tutti gli stand che hanno venduto console ps4 e non xbox one");
	    	System.out.println();
	    	
	    	//prende in input la scelta dell'utente ed esegue la query definita nella classe Query Executor
	    	System.out.print("Inserisci scelta: ");
			userChoice = sc.nextInt();
			executor.executeQuery(userChoice);
		  
		} catch (SQLException e) {
			e.printStackTrace();
		} finally {
			if (executor != null) {
				try {
					executor.close();
				} catch (SQLException e) {
					e.printStackTrace();
				}
			}
		sc.close();
		}
	}
}
  	 
       
  
