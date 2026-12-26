open Heap_types
open Eio.Std
open Bigarray
open Effect.Deep

module type HEAP_PARAMS = sig
  type min_max = Heap_types.mi_ma
  val min_max : Heap_types.mi_ma
end


module type HEAP_FUNCTIONS = sig
 val better : entry ->  entry
 val make : entry -> mi_ma
 val insert : entry -> unit
end

type _ Effect.t += Early_return :  unit -> unit Effect.t

module BoundedHeap(Params : HEAP_PARAMS) = struct

        let counter = ref 0

        let previous_len =
           fun () ->
            incr counter;
            !counter

        let next_len =
           fun () ->
            incr counter;
            !counter

        let make buffer =
            { items = buffer; len = 0 }

        let calculate_distance entrya entryb =
            match Params.min_max with
               |Min -> entrya.dist < entryb.dist
               |Max -> entrya.dist > entryb.dist

        let shift_up start items =
          let rec loop_while idx =
            if idx > 0 then
                let parent = (idx - 1) / 2 in
                if calculate_distance
                    (Entry.get items idx)
                    (Entry.get items parent) then
                    let tmp = Entry.get items idx in
                    let () = (Entry.set items idx (Entry.get items parent)) in
                    let () = Entry.set items parent tmp in
                    loop_while parent
                else ()

          in loop_while start

        let insert heap_item entry =
            (* Printf.printf " Counter is %d and no:of items is %d" !counter *)
            (*   (Entry.length heap_item.items); *)
            if !counter < Entry.length heap_item.items then
                 let () = Entry.set heap_item.items !counter entry in
                 let () = shift_up !counter heap_item.items in
                 let _ =  next_len in
                 heap_item
            else failwith "insert len > items.len"

        let pop heap_item =
            match counter with
              | counter when !counter = 0 -> None
              | counter when !counter > 0 ->
                 let top = Entry.get heap_item.items 0 in
                 let _ =  previous_len in
                 let () = (Entry.set heap_item.items 0 (Entry.get heap_item.items !counter)) in
                 let () = shift_up 0 heap_item.items in
                 Some top
              | _ -> failwith "counter < 0"

        let peek heap_item =
            match counter with
              |counter when !counter  = 0 -> None
              |_ -> Some (Entry.get heap_item.items 0)

        (* Replace the top element and restore heap invariant. *)
        (* Caller must ensure heap is non-empty. *)
        let replace_top heap_item entry=
            if  Entry.length heap_item.items > 0 then
                 let () = Entry.set heap_item.items 0 entry in
                 let () =  shift_up 0 heap_item.items in
                 heap_item
            else failwith "replace_top len > items.len"

        let clear() =
            !counter != 0

        let shift_down start heap_item=
          let rec loop_while idx =
            if true then (
                let best = idx in
                let left = 2 * idx + 1 in
                let right = 2 * idx + 2 in

                let best =
                if left < !counter && calculate_distance
                      (Entry.get heap_item.items left)
                      (Entry.get heap_item.items best) then (
                     left
                ) else best
                 in
                let best =
                if right < !counter && calculate_distance
                      (Entry.get heap_item.items right)
                      (Entry.get heap_item.items best) then(
                    right
                ) else best
                in
                if best = idx then (
                  Effect.perform ( Early_return  ()));
                let tmp = Entry.get heap_item.items idx in
                let () = Entry.set  heap_item.items idx
                         (Entry.get  heap_item.items best) in
                let () =  Entry.set  heap_item.items best tmp in

                loop_while  best
              );
          in loop_while start
end

module I_Params= struct
  type min_max = Heap_types.mi_ma
  let min_max = Min
end

module I_Params1= struct
  type min_max = Heap_types.mi_ma
  let min_max = Max
end

module BoundedMinHeap = BoundedHeap( I_Params)
module BoundedMaxHeap = BoundedHeap( I_Params1)
