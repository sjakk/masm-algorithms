#include <stdio.h>

extern "C" {
    void insert_end(int value);
    int get_element(int index);
    void remove_at(int index);
}

int main(void) {
    insert_end(20);
    insert_end(30);
    insert_end(40);
    insert_end(50);
    insert_end(60);

    printf("%d\n", get_element(0));
    printf("%d\n", get_element(1));
    printf("%d\n", get_element(2));
    printf("%d\n", get_element(3));
    printf("%d\n", get_element(4));

    remove_at(3);

    printf("%d\n", get_element(0));
    printf("%d\n", get_element(1));
    printf("%d\n", get_element(2));
    printf("%d\n", get_element(3));
    printf("%d\n", get_element(4));

    return 0;
}
