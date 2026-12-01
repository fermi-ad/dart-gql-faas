const startScanWithParameters = r"""
    mutation startScanWithParameters ($parameters: BaseLevelScanParameters!) {
        startScan(parameters: $parameters)
    }
""";

// const startScanWithParameters = r"""
//     mutation startScanWithParameters ($input: String, $positionStop: String, $angleStart: String) {
//         startScan(positionStart: $positionStart, positionStop: $positionStop, angleStart: $angleStart)
//     }
// """;
