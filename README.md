The maze.c program contains the 3 implementations of the BFS(1 sequential and 2 parallel). The program can be run with different settings, such as changing the maze size, turning on/off printing the maze, and choosing which BFS implementation to run as well as setting the number of threads. The maze.c program uses a visual rendering library built for C/C++ called Raylib. It’s highly recommended to download Raylib so you can see the mazes being created and solved with the different maze generation algorithms and the different parallel approaches. 
However, the program should still run without downloading Raylib library, as the Raylib import and the Raylib sections of the code are wrapped in a #ifdef statements. To compile the code with Raylib enabled run:
Linux: 
gcc maze.c -o maze -fopenmp -lpthread -lraylib -lm -DRAYLIB
Windows: 
gcc maze.c -o maze.exe -O2 -Wall -I/path/to/raylib/include -L/path/to/raylib/lib -lraylib -lopengl32 -lgdi32 -lwinmm -lpthread -fopenmp -DRAYLIB
Windows Example: 
gcc maze.c -o maze.exe -O2 -Wall -I"C:\Users\DSU\Downloads\raylib\raylib-5.5_win64_mingw-w64\raylib-5.5_win64_mingw-w64\include" -L"C:\Users\DSU\Downloads\raylib\raylib-5.5_win64_mingw-w64\raylib-5.5_win64_mingw-w64\lib" -lraylib -lopengl32 -lgdi32 -lwinmm -lpthread -fopenmp -DRAYLIB

OR 

Use the makefile and replace the INCLUDE_PATH and LIB_PATH with the path on your machine to the raylib include and lib folder, and then run make 

To compile the code without Raylib:
gcc maze.c -o maze -fopenmp -lpthread -lm 

To Run the code, follow this format (To enable the print maze and the BFS, OPENMP, and PTHREADS approach, set the command line arg to 1 for enabled): 
./maze <rows> <columns> <cell size> <prims> <PRINT> <BFS> <OPENMP> <PTHREADS> <NUM_THREADS>
For example:
 .\maze.exe 200 200 2 0 1 1 1 1 2 
The above command will generate a maze that is 200 by 200 maze cells wide, with each cell being 2 pixels in size, the 0 means don’t use prims maze generation algorithm but instead use the recursive backtracker algorithm, the 4 1’s means print the maze and run all 3 BFS approaches, and the 2 at the end is the number of threads for the parallel approaches(if nothing is set the default is 4).
