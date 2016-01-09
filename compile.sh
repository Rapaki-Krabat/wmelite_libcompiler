gcc -o cleanup.o -c cleanup.c -fPIC -Wall -Wextra || exit;
gcc -o error.o -c error.c -fPIC -Wall -Wextra || exit;
gcc -o lex.o -c lex.c -fPIC -Wall -Wextra || exit;
gcc -o memory.o -c memory.c -fPIC -Wall -Wextra || exit;
gcc -o opcode.o -c opcode.c -fPIC -Wall -Wextra || exit;
gcc -o parse.o -c parse.c -fPIC -Wall -Wextra || exit;
gcc -o pretty.o -c pretty.c -fPIC -Wall -Wextra || exit;
gcc -o symbol.o -c symbol.c -fPIC -Wall -Wextra || exit;
gcc -o tree.o -c tree.c -fPIC -Wall -Wextra || exit;
gcc -o weed.o -c weed.c -fPIC -Wall -Wextra || exit;
gcc -o main.o -c main.c -fPIC -Wall -Wextra || exit;
gcc -shared -Wl,-soname,libdcscomp.so -o libdcscomp.so cleanup.o error.o lex.o memory.o opcode.o parse.o \
pretty.o symbol.o tree.o weed.o main.o -lc
echo "Success"

