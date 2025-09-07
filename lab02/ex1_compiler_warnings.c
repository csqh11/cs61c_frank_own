#include <stdlib.h>
#include <stdio.h>
#include <string.h>

struct Course {
    int id;
    char *name;
};

struct Course *make_course(int id, char *name) {
    struct Course *new_course = malloc(sizeof(struct Course));
    new_course->id = id;
    new_course->name = name;

    return new_course;
}
int main() {
    struct Course *cs161 = make_course(161, "Computer Security");
    printf("Welcome to CS%d: %s!\n", cs161->id, cs161->name);

    return 0;
}

/*

    Read阅读代码 inex1_compiler_warnings.c. .

    Compile编译您的程序gcc -o ex1_compiler_warnings ex1_compiler_warnings.c. .你应该看到三个警告。

    Read阅读第一警告的第一行。线从开始ex1_compiler_warnings.c:13:22,它告诉你,警告是由第13行引起的ex1_compiler_warnings.c. .警告指出,该计划试图分配一个char至Achar *. .

    开放ex1_compiler_warnings.cnavigate并导航到导致警告的行。它试图分配一个char至Achar *. .编译器指出这是一个潜在的错误,因为我们不应该分配一个char至Achar *. .

    Fix修复此编译器警告。

    Recompile重新编译你的代码。您现在可以看到此警告不再出现,还剩下2个警告。

    Fix修复剩余的编译器警告ex1_compiler_warnings.c. .
*/
