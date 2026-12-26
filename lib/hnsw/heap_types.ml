open Bigarray
open Containers
open Base

module  Entry = CCVector

type entry = {
  dist: float;
  id: (int,int16_unsigned_elt, c_layout) Array1.t (* User only because the original *)
                                                     (* Zig code used 'unsigned' *)
   (*This is how it is created -  Array1.create Int32 c_layout 1 *)
      [@printer
        fun fmt a ->
          for i = 0 to (Bigarray.Array1.dim a) -1 do
                          Stdlib.Format.fprintf fmt "%d" a.{i}
                          done;
                        ];
}
[@@deriving  show]

type heap_item = {
  items: entry Entry.vector [@printer
                               CCVector.pp pp_entry;
                            ];
  len: int;
}
[@@deriving  show]

type mi_ma =
  Max
  | Min
