CC = gcc
CFLAGS = -lraylib -lGL -lm -lpthread -ldl -lrt -lX11 

sokoban: main.c
	$(CC) &^ data/levels.c -o $@ $(CFLAGS)
clean:
	rm sokoban
run:
	$(CC) main.c data/levels.c -o sokoban $(CFLAGS)
	./sokoban
