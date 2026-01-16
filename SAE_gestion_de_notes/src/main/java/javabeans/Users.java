package javabeans;

public class Users {
	private static int cpt=0;
	private int id;
	private String nom;
	private String prenom;
	private String pwd;
	
	public Users() {
		this.id = this.cpt++;
		this.nom = "";
		this.prenom = "";
		this.pwd = "";
	}
	
	//getters
	public int getId() {
		return this.id;
	}
	
	public String getNom() {
		return this.nom;
	}
	
	public String getPrenom() {
		return this.prenom;
	}
	
	public String getPwd() {
		return this.pwd;
	}
	
	//setters
	public void setId(int id) {
		this.id = id;
	}
	
	public void setNom(String nom) {
		this.nom = nom;
	}
	
	public void setPrenom(String prenom) {
		this.prenom = prenom;
	}
	
	public void setPwd(String pwd) {
		this.pwd = pwd;
	}
	
	public String toString() {
		return "Id: "+id+"Nom:  "+nom+"\t Prenom :"+prenom+"\t Pwd: "+pwd;
	}
}
