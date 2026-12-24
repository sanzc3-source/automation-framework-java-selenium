# automation-framework-java-selenium

UI and API test automation in Java, run in Docker, with a parameterized Jenkins pipeline.

This project is being rebuilt in phases. JMeter performance testing is planned next.

## What it tests today

| Layer | Target | Scenarios | Checks |
|---|---|---|---|
| UI | [SauceDemo](https://www.saucedemo.com) | 4 | Cart badge count, item removal, checkout item total and tax |
| API | WireMock stand-in for ReqRes | 8 | List, read, create, login, not found and delayed responses |

## Tech stack

Java 17, Maven, Cucumber 7, TestNG, Selenium 4, RestAssured, WireMock, Docker Compose, Jenkins

## Run it

You need Docker Desktop running. The UI tests also need internet access.

Run everything:

```bash
docker compose up --build --abort-on-container-exit
```

API tests only:

```bash
TAGS="@api" docker compose up --build --abort-on-container-exit
```

UI tests on Chrome:

```bash
TAGS="@ui" docker compose up --build --abort-on-container-exit
```

UI tests on Firefox:

```bash
TAGS="@ui" BROWSER=firefoxheadless SELENIUM_IMAGE=selenium/standalone-firefox:4.49.0 docker compose up --build --abort-on-container-exit
```

Reports are written to `artifacts/cucumber.html` and `artifacts/cucumber.json`.

## Jenkins

The `Jenkinsfile` has parameters for the run mode, Cucumber tags and browser (Chrome, Firefox or both).

## Bug log

Issues found while building the project are in [BUGS_FOUND.md](BUGS_FOUND.md).

## Author

sanzc3-source
