package com.e2eautomation.runners;

import io.cucumber.testng.AbstractTestNGCucumberTests;
import io.cucumber.testng.CucumberOptions;

@CucumberOptions(
        features = "src/test/resources/features",
        glue = {
                "com.e2eautomation.hooks",
                "com.e2eautomation.ui.steps",
                "com.e2eautomation.api.steps"
        },
        plugin = {
                "pretty",
                "html:artifacts/cucumber.html",
                "json:artifacts/cucumber.json"
        },
        monochrome = true
)
public class TestRunner extends AbstractTestNGCucumberTests {
}