with Ada.Strings.Unbounded; use Ada.Strings.Unbounded;
with Ada.Containers.Vectors;

package Day1 is
   procedure Run(Use_Test_Input : Boolean);

   private
   Dial_Location: integer := 50;

   -- Lines vary in length, so use unbounded strings and instantiate the
   -- generic vector for that type.
   package String_Vectors is new
     Ada.Containers.Vectors
       (Index_Type   => Natural,
        Element_Type => Unbounded_String);

   function Read_Input(Use_Test_Input : Boolean) return String_Vectors.Vector;
end Day1;
