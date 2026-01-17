CXX = g++
CXXFLAGS = -Iinclude -Wall -Wextra

LIB = libaclab3.a
OBJ_LIB = calculator.o
OBJ_MAIN = main.o

all: aclab3_exe

calculator.o: src/calculator.cpp
	$(CXX) $(CXXFLAGS) -c src/calculator.cpp

main.o: src/main.cpp
	$(CXX) $(CXXFLAGS) -c src/main.cpp

$(LIB): $(OBJ_LIB)
	ar rcs $(LIB) $(OBJ_LIB)

aclab3_exe: $(LIB) $(OBJ_MAIN)
	$(CXX) $(OBJ_MAIN) -L. -laclab3 -o aclab3_exe

clean:
	rm -f *.o *.a aclab3_exe

