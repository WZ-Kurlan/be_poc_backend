package examples.users;

import com.intuit.karate.junit5.Karate;

public class ProductsRunnerTest {

    @Karate.Test
    Karate testAllByTag(){
        return Karate.run().tags("@ProcessData,@Product").relativeTo(getClass()).outputJunitXml(true);
    }
}
