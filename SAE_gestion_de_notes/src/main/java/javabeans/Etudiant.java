package javabeans;

public class Etudiant extends Users {
	private int ine;
	private String spe;
	
	public Etudiant() {
		ine = 0;
		spe = "";
	}
	
	//getters
	public int getIne() {
		return this.ine;
	}
	
	public String getSpe() {
		return this.spe;
	}
	
	//setters
	public void setIne(int ine) {
		this.ine = ine;
	}
	
	public void setSpe(String spe) {
		this.spe = spe;
	}
	
	public String toString() {
		return super.toString()+"\t INE: "+ine+"\t Spe: "+spe;
	}
}
