# Bug Log - automation-framework-java-selenium

Issues found while building this framework, with the cause, the fix and how each was checked.

## 1. ReqRes blocked automated API requests
- **Symptom:** API tests failed with HTTP 403 and received HTML pages instead of JSON.
- **Cause:** The public ReqRes API was rejecting automated traffic.
- **Fix:** Added WireMock with `ApiMockHook`, which starts on a free port and stubs the endpoints.
- **Checked:** API scenarios pass without calling ReqRes.

## 2. Jackson version mismatch stopped WireMock
- **Symptom:** `NoClassDefFoundError: com.fasterxml.jackson.annotation.JsonSerializeAs`
- **Cause:** `jackson-annotations` was set to `2.21.0`, but that release is published as `2.21`.
- **Fix:** Corrected the version and removed conflicting Jackson declarations.
- **Checked:** WireMock starts and API scenarios run.

## 3. Pinned HttpClient versions broke WireMock
- **Symptom:** WireMock failed to initialize before the API tests ran.
- **Cause:** Manually pinned HttpClient5 versions conflicted with what WireMock expected.
- **Fix:** Removed the pins and let Maven resolve the versions.
- **Checked:** API and UI suites run.

## 4. Data tables converted to the wrong type
- **Symptom:** `UndefinedDataTableTypeException` and `ClassCastException` during API assertions.
- **Cause:** Two column data tables were read as a simple list.
- **Fix:** Added a helper that reads the table into a key and value map.
- **Checked:** API assertions pass.

## 5. Step text too specific to reuse
- **Symptom:** Cucumber reported undefined steps for each new name and job.
- **Cause:** Values were hard coded in the step text.
- **Fix:** Replaced them with one parameterized step.
- **Checked:** The Scenario Outline runs every example.

## 6. Test reports lost after Docker runs
- **Symptom:** The `artifacts` folder did not receive new reports.
- **Cause:** The runner wrote to `target`, while Docker and Jenkins read from `artifacts`.
- **Fix:** Pointed the Cucumber report plugins at `artifacts`.
- **Checked:** Fresh HTML and JSON reports appear after a Docker Compose run.

## 7. Firefox only runs used the Chrome image
- **Symptom:** Found in review: the Firefox only option in Jenkins started a Chrome container.
- **Cause:** Wrong image name in one branch of the Jenkinsfile.
- **Fix:** Changed it to the Firefox image.
- **Checked:** UI suite passes 4/4 on Firefox with Docker Compose. Not yet run through Jenkins.
