#ifndef DICTIONARY_H
#define DICTIONARY_H

#include <stdbool.h>

#define LENGTH 45  // Max length of a word
#define N 100000   // Number of buckets in hash table

bool check(const char *word);
bool load(const char *dictionary);
unsigned int size(void);
bool unload(void);

#endif
