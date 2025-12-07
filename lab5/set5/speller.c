// speller.c
#include <ctype.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdbool.h>
#include "dictionary.h"

int main(int argc, char *argv[])
{
    if (argc != 3)
    {
        printf("Usage: ./speller [dictionary] [text]\n");
        return 1;
    }

    // Load dictionary
    if (!load(argv[1]))
    {
        printf("Could not load dictionary.\n");
        return 1;
    }

    // Open text file
    FILE *file = fopen(argv[2], "r");
    if (!file)
    {
        printf("Could not open text file.\n");
        unload();
        return 1;
    }

    char word[LENGTH + 1];
    int index = 0;
    int misspellings = 0;

    // Read characters from file
    for (int c = fgetc(file); c != EOF; c = fgetc(file))
    {
        if (isalpha(c) || (c == '\'' && index > 0))
        {
            word[index++] = c;
            if (index > LENGTH)
            {
                while ((c = fgetc(file)) != EOF && isalpha(c));
                index = 0;
            }
        }
        else if (index > 0)
        {
            word[index] = '\0';
            if (!check(word))
                misspellings++;
            index = 0;
        }
    }

    fclose(file);

    printf("Misspelled words: %d\n", misspellings);

    unload();
    return 0;
}
