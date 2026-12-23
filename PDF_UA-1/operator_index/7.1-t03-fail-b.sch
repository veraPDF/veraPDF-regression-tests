<?xml version="1.0" encoding="utf-8"?>
<sch:schema xmlns:sch="http://purl.oclc.org/dsdl/schematron"
            xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
            xsi:schemaLocation="http://purl.oclc.org/dsdl/schematron ">

    <!-- https://github.com/veraPDF/veraPDF-validation/pull/770 -->
    <!-- File: 7.1-t03-fail-b.pdf -->

    <sch:pattern name = "Checking the validationReport: document is not compliant">
        <sch:rule context="/report/jobs/job">
            <sch:assert test="count(validationReport[@isCompliant = 'false']/details) = 1">Failed check, Expected: one non-compliant validation report with details</sch:assert>
        </sch:rule>
    </sch:pattern>

    <sch:pattern name = "Checking the validationReport: rules">
        <sch:rule context="/report/jobs/job/validationReport/details">
            <sch:assert test="@failedRules = '1' and count(rule[@status = 'failed']) = 1">Failed check, Expected: 1 failed rule</sch:assert>
            <sch:assert test="@failedChecks = '2'">Failed check, Expected: 2 failed checks</sch:assert>
        </sch:rule>

        <sch:rule context="/report/jobs/job/validationReport/details/rule[@status = 'failed']">
            <sch:let name="expectedContext1" value="'root/document[0]/pages[0](3 0 obj PDPage)/contentStream[0](9 0 obj PDSemanticContentStream)/content[0]{operatorIndex:0}/contentItem[0]{operatorIndex:8}'"/>
            <sch:let name="expectedContext2" value="'root/document[0]/pages[0](3 0 obj PDPage)/contentStream[0](9 0 obj PDSemanticContentStream)/content[2]{operatorIndex:19}/contentItem[0]{operatorIndex:25}'"/>
            <sch:assert test="@clause = '7.1' and @testNumber = '3' and @failedChecks = '2' and count(check[@status = 'failed']) = 2">Failed rule, Expected: 7.1-3, 2 failed checks</sch:assert>
            <sch:assert test="count(check[@status = 'failed']/context[. = $expectedContext1]) = 1">Failed context, Expected: content[0]{operatorIndex:0}/contentItem[0]{operatorIndex:8}</sch:assert>
            <sch:assert test="count(check[@status = 'failed']/context[. = $expectedContext2]) = 1">Failed context, Expected: content[2]{operatorIndex:19}/contentItem[0]{operatorIndex:25}</sch:assert>
        </sch:rule>
    </sch:pattern>

    <sch:pattern name = "Checking for the absence of logs">
        <sch:rule context="/report/jobs/job">
            <sch:assert test="not(logs)">Failed check, Expected: no logs</sch:assert>
        </sch:rule>
    </sch:pattern>

</sch:schema>
