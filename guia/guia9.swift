// exemplo de tupla em swift
let http404Error = (404, "Not Found")
// exemplo de tupla em swift
print("The status code is \(http404Error.0)")
print("The status message is \(http404Error.1)")
// exemplo de tupla em swift
let (statusCode, statusMessage) = http404Error
print("The status code is \(statusCode)")
print("The status message is \(statusMessage)")