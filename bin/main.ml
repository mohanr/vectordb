open Ctypes
(* https://arxiv.org/pdf/2310.11703 *)
(* HNSW, IVF, FLAT (brute-force), SCANN, and DiskANN *)
let euclidean_distance () =
  let size' = Unsigned.Size_t.of_int 4 in
  let fp  = CArray.of_list float [1.;222.;3.;49.]  in
  let conf = 0 in
  let _ = C.Functions.init_distance_functions conf in
  Printf.printf "Euclidean %f\n%!" ( C.Functions.simd_euclidean (CArray.start fp) (CArray.start fp) size' );

   C.Functions.simd_euclidean (CArray.start fp) (CArray.start fp) size'

let _ = euclidean_distance()
