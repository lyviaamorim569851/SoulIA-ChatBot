package br.com.fiap.bean;

public class Acessorio extends Item{
    //atributos
    private String categoria;
    //construtores
    public Acessorio(String nomeItem, int precoMoedas, String categoria) {
        super(nomeItem, precoMoedas);
        this.categoria = categoria;
    }
    //getters e setters
    public String getCategoria() {
        return categoria;
    }
    public void setCategoria(String categoria) {
        this.categoria = categoria;
    }
    //metodos da classe
    public void equiparAvatar(Avatar avatar){
        avatar.setItemEquipado(this.getNomeItem());
        System.out.println("Item '" + getNomeItem() + "' equipado com sucesso!");
    }
}
