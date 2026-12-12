#ifndef EVOLVEMUL_SAT64_SETTINGS_H
#define EVOLVEMUL_SAT64_SETTINGS_H

#include <errno.h>
#include <stdio.h>
#include <stdlib.h>

static inline unsigned long setting(const char *name, unsigned long fallback,
                                    unsigned long minimum, unsigned long maximum) {
    const char *value = getenv(name);
    if (!value || !*value)
        return fallback;
    char *end = NULL;
    errno = 0;
    unsigned long number = strtoul(value, &end, 10);
    if (*value < '0' || *value > '9' || *end || errno ||
        number < minimum || number > maximum) {
        fprintf(stderr, "%s must be an integer in [%lu,%lu]\n", name, minimum, maximum);
        exit(EXIT_FAILURE);
    }
    return number;
}

#endif
