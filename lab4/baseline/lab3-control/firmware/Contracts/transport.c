#include "transport.h"

const char *io_status_name(IoStatus status)
{
    switch (status) {
    case IO_OK: return "OK";
    case IO_NACK: return "NACK";
    case IO_TIMEOUT: return "TIMEOUT";
    case IO_BUS: return "BUS";
    case IO_BAD_ID: return "BAD_ID";
    case IO_RANGE: return "RANGE";
    case IO_VERIFY: return "VERIFY";
    default: return "UNKNOWN";
    }
}
