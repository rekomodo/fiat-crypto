eval "$(opam env --switch=fiat-avx --set-switch)"
make -j2 src/Assembly/WithBedrock/SymbolicProofs.vo \
         src/ExtractionOCaml/unsaturated_solinas
./test-avx/run-tests.sh -v
