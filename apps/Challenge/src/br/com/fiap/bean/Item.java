package br.com.fiap.bean;

public class Item {
    //atributos
    private String nomeItem;
    private int precoPonto;
    //costrutores
    public Item() {
    }
    public Item(String nomeItem, int precoPonto) {
        this.nomeItem = nomeItem;
        this.precoPonto = precoPonto;
    }
    //getters e setters
    public String getNomeItem() {
        return nomeItem;
    }
    public void setNomeItem(String nomeItem) {
        this.nomeItem = nomeItem;
    }
    public int getPrecoPonto() {
        return precoPonto;
    }
    public void setPrecoPonto(int precoPonto) {
        this.precoPonto = precoPonto;
    }
    //metodos da classe
    public void exibirDetalhes(){
        System.out.println("Nome: " + nomeItem);
    }
}
