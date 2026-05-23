package br.com.fiap.bean;

import java.time.LocalDate;

public class Usuario {
    //atributos
    private String nome;
    private int ponto;
    private int streakAtual;
    private LocalDate dataUltimoLogin;
    //construtores
    public Usuario() {
    }
    public Usuario(String nome, int ponto, int streakAtual, LocalDate dataUltimoLogin) {
        this.nome = nome;
        this.ponto = ponto;
        this.streakAtual = streakAtual;
        this.dataUltimoLogin = dataUltimoLogin;
    }
    //getters e setters
    public String getNome() {
        return nome;
    }
    public void setNome(String nome) {
        this.nome = nome;
    }
    public int getPonto() {
        return ponto;
    }
    public void setPonto(int ponto) {
        if (ponto >= 0){
            this.ponto = ponto;
        }
    }
    public int getStreakAtual() {
        return streakAtual;
    }
    public void setStreakAtual(int streakAtual) {
        if (streakAtual >= 0){
            this.streakAtual = streakAtual;
        }
    }
    public LocalDate getDataUltimoLogin() {
        return dataUltimoLogin;
    }
    public void setDataUltimoLogin(LocalDate dataUltimoLogin) {
        this.dataUltimoLogin = dataUltimoLogin;
    }

    //metodos da classe
    public int ganharPonto(int valor) {
        if (valor > 0){
            ponto = ponto + valor;
        }
        return ponto;
    }
    public void atualizarOfensiva(){
        streakAtual = streakAtual + 1;
        dataUltimoLogin = LocalDate.now();
        ganharPonto(1);
    }
    public boolean resgatarRecompensa(Item item){
        if (ponto >= item.getPrecoPonto()){
            ponto = ponto - item.getPrecoPonto();
            return true;
        } else {
            return false;
        }
    }
}
