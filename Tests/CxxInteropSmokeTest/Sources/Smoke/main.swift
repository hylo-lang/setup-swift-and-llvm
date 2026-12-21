import Bridge
import CxxStdlib

let header = String(bridge.headerVersion())
let library = String(bridge.libraryVersion())
print("LLVM headers: \(header), library: \(library)")

precondition(header == library, "LLVM headers and library have different versions")
if let expected = CommandLine.arguments.dropFirst().first {
  precondition(library == expected, "expected LLVM \(expected), found \(library)")
}

let shouted = String(bridge.upper(std.string("hello from swift")))
precondition(shouted == "HELLO FROM SWIFT", "unexpected result: \(shouted)")
print(shouted)
