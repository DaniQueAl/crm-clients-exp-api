%dw 2.0
output application/json
---
{
    error: {
        code: vars.httpStatus as Number,
        "type": (error.errorType.namespace default "MULE") ++ ":" ++ (error.errorType.identifier default "UNKNOWN"),
        message: vars.errorMessage default error.description default "Unexpected error",
        correlationId: correlationId,
        timestamp: now()
    }
}
