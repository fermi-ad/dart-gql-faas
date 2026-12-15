const startScanWithParameters = r"""
    mutation startScanWithParameters ($parameters: ScanParameters!) {
        startScan(parameters: $parameters)
    }
""";

const scanParametersVerify = r"""
    mutation verifyScanParameters ($parameters: ScanParameters!) {
        verifyScanParameters(parameters: $parameters)
    }
""";
