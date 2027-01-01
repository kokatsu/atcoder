import std;

void main() {
    long N;
    readfln("%d", N);

    long res = N.to!real
        .sqrt
        .floor
        .to!long;
    res.writeln;
}
