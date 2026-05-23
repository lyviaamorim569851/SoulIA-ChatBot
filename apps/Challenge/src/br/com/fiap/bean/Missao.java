package br.com.fiap.bean;

import java.time.LocalDate;

public class Missao {
    //atributos
    private String descricao;
    private boolean concluida;
    private LocalDate data;
    private int pontosRecompensa;
    //construtores
    public Missao() {
    }
    public Missao(String descricao, boolean concluida, LocalDate data, int pontosRecompensa) {
        this.descricao = descricao;
        this.concluida = concluida;
        this.data = data;
        this.pontosRecompensa = pontosRecompensa;
    }
    //getters e setters
    public String getDescricao() {
        return descricao;
    }
    public void setDescricao(String descricao) {
        this.descricao = descricao;
    }
    public boolean isConcluida() {
        return concluida;
    }
    public void setConcluida(boolean concluida) {
        this.concluida = concluida;
    }
    public LocalDate getData() {
        return data;
    }
    public void setData(LocalDate data) {
        this.data = data;
    }
    public int getPontosRecompensa() {
        return pontosRecompensa;
    }
    public void setPontosRecompensa(int pontosRecompensa) {
        this.pontosRecompensa = pontosRecompensa;
    }
    //metodos da classe
    public boolean validarMissao(){
        return concluida;
    }
}
