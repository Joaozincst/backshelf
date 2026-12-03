import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.Scanner;

public class Programa {

    // Dados de conexao com o PostgreSQL
    static final String URL = "jdbc:postgresql://localhost:5432/backshelf?sslmode=disable";
    static final String USUARIO = "postgres";
    static final String SENHA = System.getenv("DB_SENHA") != null ? System.getenv("DB_SENHA") : "SUA_SENHA_AQUI";

    static Scanner sc = new Scanner(System.in);

    public static void main(String[] args) {
        int opcao;

        do {
            System.out.println("\n=== backShelf - Generos ===");
            System.out.println("1 - Incluir");
            System.out.println("2 - Listar todos");
            System.out.println("3 - Buscar por ID");
            System.out.println("4 - Alterar");
            System.out.println("5 - Excluir");
            System.out.println("0 - Sair");
            opcao = lerInt("Escolha: ");

            try {
                if (opcao == 1) {
                    incluir();
                } else if (opcao == 2) {
                    listar();
                } else if (opcao == 3) {
                    buscar();
                } else if (opcao == 4) {
                    alterar();
                } else if (opcao == 5) {
                    excluir();
                } else if (opcao == 0) {
                    System.out.println("Encerrando...");
                } else {
                    System.out.println("Opcao invalida.");
                }
            } catch (SQLException e) {
                System.out.println("Erro no banco de dados: " + e.getMessage());
            }
        } while (opcao != 0);
    }


    static void incluir() throws SQLException {
        System.out.print("Nome do genero: ");
        String nome = sc.nextLine();
        System.out.print("Descricao: ");
        String descricao = sc.nextLine();

        if (nome.isBlank() || nome.length() > 100) {
            System.out.println("Nome obrigatorio, com ate 100 caracteres.");
            return;
        }

        String sql = "INSERT INTO genero (nome, descricao) VALUES (?, ?)";

        try (Connection con = DriverManager.getConnection(URL, USUARIO, SENHA);
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, nome);
            ps.setString(2, descricao);
            ps.executeUpdate();
        }
        System.out.println("Genero cadastrado com sucesso.");
    }


    static void listar() throws SQLException {
        String sql = "SELECT id_genero, nome, descricao FROM genero ORDER BY nome";

        try (Connection con = DriverManager.getConnection(URL, USUARIO, SENHA);
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            boolean encontrou = false;
            while (rs.next()) {
                encontrou = true;
                System.out.println("[" + rs.getInt("id_genero") + "] "
                        + rs.getString("nome") + " - "
                        + rs.getString("descricao"));
            }
            if (!encontrou) {
                System.out.println("Nenhum genero cadastrado.");
            }
        }
    }


    static void buscar() throws SQLException {
        int id = lerInt("ID: ");
        String sql = "SELECT id_genero, nome, descricao FROM genero WHERE id_genero = ?";

        try (Connection con = DriverManager.getConnection(URL, USUARIO, SENHA);
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, id);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    System.out.println("[" + rs.getInt("id_genero") + "] "
                            + rs.getString("nome") + " - "
                            + rs.getString("descricao"));
                } else {
                    System.out.println("Genero nao encontrado.");
                }
            }
        }
    }


    static void alterar() throws SQLException {
        int id = lerInt("ID do genero a alterar: ");

        System.out.print("Novo nome: ");
        String nome = sc.nextLine();
        System.out.print("Nova descricao: ");
        String descricao = sc.nextLine();

        if (nome.isBlank() || nome.length() > 100) {
            System.out.println("Nome obrigatorio, com ate 100 caracteres.");
            return;
        }

        String sql = "UPDATE genero SET nome = ?, descricao = ? WHERE id_genero = ?";

        try (Connection con = DriverManager.getConnection(URL, USUARIO, SENHA);
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, nome);
            ps.setString(2, descricao);
            ps.setInt(3, id);

            if (ps.executeUpdate() > 0) {
                System.out.println("Genero atualizado com sucesso.");
            } else {
                System.out.println("Genero nao encontrado.");
            }
        }
    }


    static void excluir() throws SQLException {
        int id = lerInt("ID do genero a excluir: ");
        String sql = "DELETE FROM genero WHERE id_genero = ?";

        try (Connection con = DriverManager.getConnection(URL, USUARIO, SENHA);
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, id);

            if (ps.executeUpdate() > 0) {
                System.out.println("Genero excluido com sucesso.");
            } else {
                System.out.println("Genero nao encontrado.");
            }
        }
    }

  
    static int lerInt(String mensagem) {
        while (true) {
            System.out.print(mensagem);
            try {
                return Integer.parseInt(sc.nextLine().trim());
            } catch (NumberFormatException e) {
                System.out.println("Digite um numero valido.");
            }
        }
    }
}
 