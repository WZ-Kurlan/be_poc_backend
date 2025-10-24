package examples;

import com.intuit.karate.formats.postman.PostmanConverter;
import java.io.File;

public class PostmanToKarateConverter {

    public static void main(String[] args) {

        String postmanCollectionFile = "src/test/resources/postman/quarkusAssessment.postman_collection.json";
        String karateOutputDir = "src/test/java/examples/karate/features";

        try {
            PostmanConverter conventer = new PostmanConverter();
            conventer.convert(postmanCollectionFile, karateOutputDir);

            System.out.println("¡Conversión completada con éxito!");

        } catch (Exception e) {
            e.printStackTrace();
            System.err.println("Ocurrió un error durante la conversión: " + e.getMessage());
        }
    }
}