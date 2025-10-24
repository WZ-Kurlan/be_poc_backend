package examples.users

import com.intuit.karate.gatling.PreDef._
import io.gatling.core.Predef._
import scala.concurrent.duration._
import scala.language.postfixOps

class ProductSimulation extends Simulation {

  val protocol = karateProtocol()
  protocol.nameResolver = (req, ctx) => req.getHeader("karate-name")
  protocol.runner.karateEnv("perf")

  val myScenario = scenario("Checking products performance")
    .exec(karateFeature(
      "classpath:examples/users/product.feature")
    )

  setUp(
    myScenario.inject(
        // Inyecta de 1 a 10 usuarios por segundo en 30 segundos
        rampUsersPerSec(1) to (10) during (30.seconds),
        nothingFor(5 seconds),             // Pausa de 5 segundos
        // Inyecta 10 usuarios nuevos por segundo de forma constante
        // durante un periodo de 10 segundos.
        constantUsersPerSec(10) during (10 seconds)
      )
      .protocols(protocol)
  ).throttle(
    // Alcanza 20 peticiones por segundo (RPS) en 10 segundos.
    reachRps(20) in (10.seconds),
    // Mantiene 20 RPS constantes durante 1 minuto.
    holdFor(1.minute),
    // Sube a 50 RPS durante 10 segundos.
    reachRps(50) in (10.seconds),
    // Mantiene 50 RPS durante 3 minutos y 40 segundos.
    holdFor(3.minutes + 40.seconds)
  ).assertions(
    forAll.responseTime.max.lt(100),
    forAll.failedRequests.count.is(0)
  )
}