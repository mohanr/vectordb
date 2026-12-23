CC = /opt/homebrew/opt/llvm/bin/clang
CFLAGS = -O3 -mcpu=apple-m4 -fno-vectorize
LDFLAGS = -framework AccelerateCC = /opt/homebrew/opt/llvm/bin/clang
# CFLAGS = -O3 -march=armv9-a+sme -mcpu=apple-m4 -framework Accelerate

# CFLAGS = -O3 -march=armv9-a  -mcpu=apple-m4 -framework Accelerate

all: libvectordb.a dllvectordb.so

simdd.o: simd_distance.c simd_distance.h
	$(CC) $(CFLAGS) -c -o simdd.o simd_distance.c

simdo.o: simd_ops.c simd_ops.h
	$(CC) $(CFLAGS) -c -o simdo.o simd_ops.c

libvectordb.a: simdd.o simdo.o
	ar rcs $@ simdd.o simdo.o
	@echo "Signing library..."
	codesign -s - $@

dllvectordb.so: libvectordb.a
	$(CC) -shared -o $@ $^
clean:
	rm -f *.o *.a
