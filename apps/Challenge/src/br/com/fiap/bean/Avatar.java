package br.com.fiap.bean;

import javax.swing.*;

public class Avatar {
    //atributos
    private String nomeAvatar;
    private int nivelFelicidade;
    private String itemEquipado;
    //construtores
    public Avatar() {
    }
    public Avatar(String nomeAvatar, int nivelFelicidade, String itemEquipado) {
        this.nomeAvatar = nomeAvatar;
        this.nivelFelicidade = nivelFelicidade;
        this.itemEquipado = itemEquipado;
    }
    //getters e setters
    public String getNomeAvatar() {
        return nomeAvatar;
    }
    public void setNomeAvatar(String nomeAvatar) {
        this.nomeAvatar = nomeAvatar;
    }
    public int getNivelFelicidade() {
        return nivelFelicidade;
    }
    public void setNivelFelicidade(int nivelFelicidade) {
        if (nivelFelicidade >= 0 && nivelFelicidade <= 100){
            this.nivelFelicidade = nivelFelicidade;
        }
    }
    public String getItemEquipado() {
        return itemEquipado;
    }
    public void setItemEquipado(String itemEquipado) {
        this.itemEquipado = itemEquipado;
    }
    //metodos de classe
    public String interagir(Usuario usuario){
        nivelFelicidade = nivelFelicidade + 5;
        if (nivelFelicidade > 100){
            nivelFelicidade = 100;
        }
        return "Olá, " + usuario.getNome() + "! Continue assim, você está indo muito bem!";
    }
    public String motivar(){
        return "Você está usando " + itemEquipado + ". Continue completando missões!";
    }
}
