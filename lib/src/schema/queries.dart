const toUnix = r"""
    query toUnix ($clinks: Int!) {
        clinksToUnix(clinks: $clinks)
    }
    """;

const toClinks = r"""
    query ToClinks ($unix: Int!) {
        unixToClinks(unix: $unix)
    }
""";

const systemsAll = r"""
    query systems {
        retrieveSystems
    }
""";

const scansAll = r"""
    query retrieveScans {
        retrieveScans
    }
""";

const systemScans = r"""
    query retrieveScansBySystemId ($systemId: String) {
        retrieveScansBySystemId(systemId: $systemId)
    }
""";

const scanById = r"""
    query retrieveScanById ($scanId: String) {
        retrieveScanById(scanId: $scanId)
    }
""";

const systemById = r"""
    query retrieveSystemBySystemId ($systemId: String) {
        retrieveSystemById(systemId: $systemId)
    }
""";

const scannerConfigBySystemIdAndScannerType = r"""
    query retrieveScannerConfigBySystemIdAndScannerType ($systemId: String, $scannerType: String) {
        retrieveScannerConfigBySystemIdAndScannerType(systemId: $systemId, scannerType: $scannerType)
    }
""";

const progressDuringScan = r"""
    query retrieveProgressDuringScan($scanId: String) {
        retrieveScanProgress(scanId: $scanId)
    }
""";

const scanResultsAll = r"""
    query scanResults {
        retrieveScanResults
    }
""";

const scanResultIndividual = r"""
    query scanResults($scanId: String) {
        retrieveScanResultIndividual(scanId: $scanId)
    }
""";
