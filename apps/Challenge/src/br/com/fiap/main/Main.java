package br.com.fiap.main;

import br.com.fiap.bean.*;
import javax.swing.JOptionPane;
import java.time.LocalDate;

public class Main {
    public static void main(String[] args) {

        // Nome do usuário
        String nomeUsuario = null;
        while (nomeUsuario == null) {
            try {
                nomeUsuario = JOptionPane.showInputDialog("Bem-vindo ao SoulAI!\nDigite seu nome (3 a 20 caracteres, apenas letras e números, sem espaços):");
                if (nomeUsuario == null) {
                    System.exit(0);
                }
                if (nomeUsuario.trim().length() < 3 || nomeUsuario.trim().length() > 20) {
                    JOptionPane.showMessageDialog(null, "Nome inválido! O nome deve ter entre 3 e 20 caracteres.");
                    nomeUsuario = null;
                } else if (!nomeUsuario.trim().matches("[a-zA-Z0-9áéíóúâêîôûãõàèìòùäëïöüçÁÉÍÓÚÂÊÎÔÛÃÕÀÈÌÒÙÄËÏÖÜÇ]+")) {
                    JOptionPane.showMessageDialog(null, "Nome inválido! Use apenas letras e números, sem espaços ou símbolos.");
                    nomeUsuario = null;
                }
            } catch (Exception e) {
                JOptionPane.showMessageDialog(null, "Erro ao ler o nome: " + e.getMessage());
            }
        }

        // Criando objetos
        Usuario usuario = new Usuario(nomeUsuario.trim(), 0, 0, LocalDate.now().minusDays(1));
        Avatar avatar = new Avatar("SoulAI", 50, "Nenhum");

        // Itens da loja — todos como Acessorio
        Acessorio chapeu    = new Acessorio("Chapéu Verde", 7, "Cabeça");
        Acessorio camiseta  = new Acessorio("Camiseta Eco", 9, "Corpo");
        Acessorio mochila   = new Acessorio("Mochila Sustentável", 10, "Costas");
        Acessorio oculos    = new Acessorio("Óculos Reciclado", 12, "Rosto");
        Acessorio pulseira  = new Acessorio("Pulseira Natural", 6, "Pulso");

        // Controle de itens resgatados
        boolean chapeuResgatado    = false;
        boolean camisetaResgatada  = false;
        boolean mochilaResgatada   = false;
        boolean oculosResgatado    = false;
        boolean pulseiraResgatada  = false;

        // Missões
        Missao missao1 = new Missao("Reciclar 3 itens", false, LocalDate.now(), 5);
        Missao missao2 = new Missao("Compartilhar dica sustentável", false, LocalDate.now(), 3);
        Missao missao3 = new Missao("Economizar água hoje", false, LocalDate.now(), 4);
        Missao[] missoes = {missao1, missao2, missao3};

        // Login diário
        try {
            usuario.atualizarOfensiva();
            JOptionPane.showMessageDialog(null,
                    "✔ Login realizado com sucesso!\n\n" +
                            "Usuário: " + usuario.getNome() + "\n" +
                            "Ofensiva atual: " + usuario.getStreakAtual() + " dia(s)\n" +
                            "Pontos: " + usuario.getPonto());
        } catch (Exception e) {
            JOptionPane.showMessageDialog(null, "Erro ao registrar login: " + e.getMessage());
        }

        // Avatar interage
        try {
            JOptionPane.showMessageDialog(null, avatar.interagir(usuario));
        } catch (Exception e) {
            JOptionPane.showMessageDialog(null, "Erro na interação com o avatar: " + e.getMessage());
        }

        // Menu principal
        boolean continuar = true;
        while (continuar) {
            try {
                String opcaoMenu = JOptionPane.showInputDialog(
                        "╔══════════════════════════╗\n" +
                                "        MENU PRINCIPAL        \n" +
                                "╚══════════════════════════╝\n\n" +
                                "Olá, " + usuario.getNome() + "!\n" +
                                "Pontos: " + usuario.getPonto() + " | Ofensiva: " + usuario.getStreakAtual() + " dia(s)\n\n" +
                                "1 - Ver missões\n" +
                                "2 - Acessar a loja\n" +
                                "3 - Interagir com o avatar\n" +
                                "0 - Sair\n\n" +
                                "Digite o número da opção desejada:");

                if (opcaoMenu == null || opcaoMenu.equals("0")) {
                    continuar = false;
                } else {
                    int opcao = Integer.parseInt(opcaoMenu);
                    switch (opcao) {

                        // Missões
                        case 1:
                            boolean continuarMissoes = true;
                            while (continuarMissoes) {
                                try {
                                    String listaM =
                                            "╔══════════════════════════╗\n" +
                                                    "           MISSÕES            \n" +
                                                    "╚══════════════════════════╝\n\n";
                                    for (int i = 0; i < missoes.length; i++) {
                                        listaM += (i + 1) + " - " + missoes[i].getDescricao() +
                                                " (" + missoes[i].getPontosRecompensa() + " pontos)" +
                                                (missoes[i].isConcluida() ? " ✔ Concluída" : "") + "\n";
                                    }
                                    listaM += "0 - Voltar\n\nDigite o número da missão desejada:";

                                    String opcaoMissao = JOptionPane.showInputDialog(listaM);
                                    if (opcaoMissao == null || opcaoMissao.equals("0")) {
                                        continuarMissoes = false;
                                    } else {
                                        int numMissao = Integer.parseInt(opcaoMissao) - 1;
                                        if (numMissao >= 0 && numMissao < missoes.length) {
                                            if (missoes[numMissao].isConcluida()) {
                                                JOptionPane.showMessageDialog(null, "Esta missão já foi concluída!");
                                            } else {
                                                int escolha = JOptionPane.showConfirmDialog(null,
                                                        "Missão: " + missoes[numMissao].getDescricao() + "\n" +
                                                                "Recompensa: " + missoes[numMissao].getPontosRecompensa() + " pontos\n\n" +
                                                                "Deseja completar?",
                                                        "Missão " + (numMissao + 1), JOptionPane.YES_NO_OPTION);
                                                if (escolha == JOptionPane.YES_OPTION) {
                                                    missoes[numMissao].setConcluida(true);
                                                    usuario.ganharPonto(missoes[numMissao].getPontosRecompensa());
                                                    JOptionPane.showMessageDialog(null,
                                                            "✔ Missão concluída: " + missoes[numMissao].getDescricao() + "\n" +
                                                                    "Pontos ganhos: " + missoes[numMissao].getPontosRecompensa() + "\n" +
                                                                    "Total de pontos: " + usuario.getPonto());
                                                }
                                            }
                                        } else {
                                            JOptionPane.showMessageDialog(null, "Opção inválida!");
                                        }
                                    }
                                } catch (NumberFormatException e) {
                                    JOptionPane.showMessageDialog(null, "Opção inválida! Digite apenas números.");
                                } catch (Exception e) {
                                    JOptionPane.showMessageDialog(null, "Erro nas missões: " + e.getMessage());
                                }
                            }
                            break;

                        // Loja
                        case 2:
                            boolean continuarLoja = true;
                            while (continuarLoja) {
                                try {
                                    String opcaoLoja = JOptionPane.showInputDialog(
                                            "╔══════════════════════════╗\n" +
                                                    "         LOJA SOULAI          \n" +
                                                    "╚══════════════════════════╝\n\n" +
                                                    "Seus pontos: " + usuario.getPonto() + "\n\n" +
                                                    "1 - " + chapeu.getNomeItem()   + " (" + chapeu.getPrecoPonto()   + " pontos)" + (chapeuResgatado   ? " ✔ Resgatado" : "") + "\n" +
                                                    "2 - " + camiseta.getNomeItem() + " (" + camiseta.getPrecoPonto() + " pontos)" + (camisetaResgatada ? " ✔ Resgatado" : "") + "\n" +
                                                    "3 - " + mochila.getNomeItem()  + " (" + mochila.getPrecoPonto()  + " pontos)" + (mochilaResgatada  ? " ✔ Resgatado" : "") + "\n" +
                                                    "4 - " + oculos.getNomeItem()   + " (" + oculos.getPrecoPonto()   + " pontos)" + (oculosResgatado   ? " ✔ Resgatado" : "") + "\n" +
                                                    "5 - " + pulseira.getNomeItem() + " (" + pulseira.getPrecoPonto() + " pontos)" + (pulseiraResgatada ? " ✔ Resgatado" : "") + "\n" +
                                                    "6 - Equipar acessório no avatar\n" +
                                                    "0 - Voltar\n\n" +
                                                    "Digite o número da opção desejada:");

                                    if (opcaoLoja == null || opcaoLoja.equals("0")) {
                                        continuarLoja = false;
                                    } else {
                                        int opcaoL = Integer.parseInt(opcaoLoja);
                                        Acessorio itemEscolhido = null;

                                        switch (opcaoL) {
                                            case 1: itemEscolhido = chapeu;   break;
                                            case 2: itemEscolhido = camiseta; break;
                                            case 3: itemEscolhido = mochila;  break;
                                            case 4: itemEscolhido = oculos;   break;
                                            case 5: itemEscolhido = pulseira; break;
                                            case 6:
                                                // Verifica se há algum acessório resgatado
                                                if (!chapeuResgatado && !camisetaResgatada && !mochilaResgatada
                                                        && !oculosResgatado && !pulseiraResgatada) {
                                                    JOptionPane.showMessageDialog(null,
                                                            "Você ainda não possui nenhum acessório!\nResgate um item na loja primeiro.");
                                                    break;
                                                }

                                                String menuAcessorio = "Qual acessório deseja equipar?\n\n";
                                                if (chapeuResgatado)   menuAcessorio += "1 - " + chapeu.getNomeItem()   + " (Cabeça)\n";
                                                if (camisetaResgatada) menuAcessorio += "2 - " + camiseta.getNomeItem() + " (Corpo)\n";
                                                if (mochilaResgatada)  menuAcessorio += "3 - " + mochila.getNomeItem()  + " (Costas)\n";
                                                if (oculosResgatado)   menuAcessorio += "4 - " + oculos.getNomeItem()   + " (Rosto)\n";
                                                if (pulseiraResgatada) menuAcessorio += "5 - " + pulseira.getNomeItem() + " (Pulso)\n";
                                                menuAcessorio += "0 - Voltar";

                                                String opcaoAcessorio = JOptionPane.showInputDialog(menuAcessorio);
                                                if (opcaoAcessorio != null && !opcaoAcessorio.equals("0")) {
                                                    int opcaoAcc = Integer.parseInt(opcaoAcessorio);
                                                    Acessorio acessorioEscolhido = null;

                                                    if      (opcaoAcc == 1 && chapeuResgatado)   acessorioEscolhido = chapeu;
                                                    else if (opcaoAcc == 2 && camisetaResgatada) acessorioEscolhido = camiseta;
                                                    else if (opcaoAcc == 3 && mochilaResgatada)  acessorioEscolhido = mochila;
                                                    else if (opcaoAcc == 4 && oculosResgatado)   acessorioEscolhido = oculos;
                                                    else if (opcaoAcc == 5 && pulseiraResgatada) acessorioEscolhido = pulseira;
                                                    else {
                                                        JOptionPane.showMessageDialog(null, "Opção inválida ou acessório não resgatado!");
                                                        break;
                                                    }

                                                    if (!avatar.getItemEquipado().equals("Nenhum")) {
                                                        int substituir = JOptionPane.showConfirmDialog(null,
                                                                "Atenção! O avatar já possui um acessório equipado: " + avatar.getItemEquipado() + "\n\n" +
                                                                        "Deseja substituir pelo " + acessorioEscolhido.getNomeItem() + "?",
                                                                "Substituir acessório", JOptionPane.YES_NO_OPTION);
                                                        if (substituir != JOptionPane.YES_OPTION) break;
                                                    }
                                                    acessorioEscolhido.equiparAvatar(avatar);
                                                    JOptionPane.showMessageDialog(null,
                                                            "✔ Acessório equipado: " + avatar.getItemEquipado());
                                                }
                                                break;
                                            default:
                                                JOptionPane.showMessageDialog(null, "Opção inválida! Digite um número entre 0 e 6.");
                                        }

                                        if (itemEscolhido != null) {
                                            boolean jaResgatado = (itemEscolhido == chapeu   && chapeuResgatado)
                                                    || (itemEscolhido == camiseta && camisetaResgatada)
                                                    || (itemEscolhido == mochila  && mochilaResgatada)
                                                    || (itemEscolhido == oculos   && oculosResgatado)
                                                    || (itemEscolhido == pulseira && pulseiraResgatada);

                                            if (jaResgatado) {
                                                JOptionPane.showMessageDialog(null, "Você já resgatou este item!");
                                            } else {
                                                int confirmar = JOptionPane.showConfirmDialog(null,
                                                        "Deseja resgatar: " + itemEscolhido.getNomeItem() + "\n" +
                                                                "Custo: " + itemEscolhido.getPrecoPonto() + " pontos\n" +
                                                                "Seus pontos: " + usuario.getPonto() + "\n\n" +
                                                                "Confirmar resgate?",
                                                        "Confirmar", JOptionPane.YES_NO_OPTION);
                                                if (confirmar == JOptionPane.YES_OPTION) {
                                                    boolean resgatou = usuario.resgatarRecompensa(itemEscolhido);
                                                    if (resgatou) {
                                                        if (itemEscolhido == chapeu)   chapeuResgatado   = true;
                                                        else if (itemEscolhido == camiseta) camisetaResgatada = true;
                                                        else if (itemEscolhido == mochila)  mochilaResgatada  = true;
                                                        else if (itemEscolhido == oculos)   oculosResgatado   = true;
                                                        else if (itemEscolhido == pulseira) pulseiraResgatada = true;

                                                        JOptionPane.showMessageDialog(null,
                                                                "✔ Item resgatado: " + itemEscolhido.getNomeItem() + "\n" +
                                                                        "Pontos restantes: " + usuario.getPonto());
                                                    } else {
                                                        JOptionPane.showMessageDialog(null,
                                                                "✘ Pontos insuficientes!\n\n" +
                                                                        "Você possui " + usuario.getPonto() + " pontos.\n" +
                                                                        "Este item custa " + itemEscolhido.getPrecoPonto() + " pontos.\n" +
                                                                        "Complete mais missões para ganhar pontos!");
                                                    }
                                                }
                                            }
                                        }
                                    }
                                } catch (NumberFormatException e) {
                                    JOptionPane.showMessageDialog(null, "Opção inválida! Digite apenas números.");
                                } catch (Exception e) {
                                    JOptionPane.showMessageDialog(null, "Erro na loja: " + e.getMessage());
                                }
                            }
                            break;

                        // Avatar
                        case 3:
                            try {
                                JOptionPane.showMessageDialog(null, avatar.interagir(usuario));
                                JOptionPane.showMessageDialog(null,
                                        "Estado do avatar:\n\n" +
                                                "Nome: " + avatar.getNomeAvatar() + "\n" +
                                                "Felicidade: " + avatar.getNivelFelicidade() + "/100\n" +
                                                "Item equipado: " + avatar.getItemEquipado() + "\n\n" +
                                                avatar.motivar());
                            } catch (Exception e) {
                                JOptionPane.showMessageDialog(null, "Erro na interação com o avatar: " + e.getMessage());
                            }
                            break;

                        default:
                            JOptionPane.showMessageDialog(null, "Opção inválida! Digite um número entre 0 e 3.");
                    }
                }
            } catch (NumberFormatException e) {
                JOptionPane.showMessageDialog(null, "Opção inválida! Digite apenas números.");
            } catch (Exception e) {
                JOptionPane.showMessageDialog(null, "Erro no menu: " + e.getMessage());
            }
        }

        // Mensagem de despedida
        try {
            JOptionPane.showMessageDialog(null,
                    "╔══════════════════════════╗\n" +
                            "     Até logo, " + usuario.getNome() + "!\n" +
                            "╚══════════════════════════╝\n\n" +
                            "Resumo da sessão:\n" +
                            "Ofensiva: " + usuario.getStreakAtual() + " dia(s)\n" +
                            "Pontos acumulados: " + usuario.getPonto() + "\n" +
                            "Item equipado: " + avatar.getItemEquipado() + "\n\n" +
                            "Continue cuidando do planeta!");
        } catch (Exception e) {
            JOptionPane.showMessageDialog(null, "Erro ao exibir mensagem final: " + e.getMessage());
        }
    }
}