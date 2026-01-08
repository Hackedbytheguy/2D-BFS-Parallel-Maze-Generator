CC = gcc

#if you are using the make file replace these two lines below with the paths to your include and lib folders for Raylib, or remove the INCLUDE_PATH and LIB_PATH from the
#makefile command below to still use the makefile without Raylib enabled
INCLUDE_PATH = 
LIB_PATH = 

TARGET = maze
SRC = maze.c 

LIBS = -lraylib -lopengl32 -lgdi32 -lwinmm -fopenmp -lpthread -DRAYLIB
 
$(TARGET): $(SRC)
	$(CC) $(SRC) -o $(TARGET) -I"$(INCLUDE_PATH)" -L"$(LIB_PATH)" $(LIBS)

clean:
	del $(TARGET).exe
