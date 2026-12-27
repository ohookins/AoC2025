with Ada.Text_IO; use Ada.Text_IO;
with Ada.Containers; use Ada.Containers;

package body Day1 is
   function Read_Input(Use_Test_Input : Boolean) return String_Vectors.Vector is
      F : File_Type;
      File_Name : constant String :=
         (if Use_Test_Input
            then "day1/test.txt"
            else "day1/input.txt");
      I : String_Vectors.Vector;
   begin
      Open(F, In_File, File_Name);
      while not End_Of_File(F) loop
         I.Append(To_Unbounded_String(Get_Line(F)));
      end loop;
      Close(F);
      return I;
   end Read_Input;

   procedure Run(Use_Test_Input : Boolean) is
      Input : constant String_Vectors.Vector := Read_Input(Use_Test_Input);
      Zeros_Count : Integer := 0;
   begin
      Put_Line ("There are"
                  & Count_Type'Image (Input.Length)
                  & " elements in the input");

      -- iterate through the list of dial actions
      for E of Input loop
         declare
            -- sized automatically from the line
            Line : constant String := To_String(E);
         begin
            if Line'Length > 0 then
               declare
                  Amount : constant Integer :=
                     Integer'Value(Line(Line'First + 1 .. Line'Last));
               begin
                  if Line(Line'First) = 'L' then
                     Dial_Location := Dial_Location - Amount;
                  else
                     Dial_Location := Dial_Location + Amount;
                  end if;

                  Dial_Location := ((Dial_Location mod 100) + 100) mod 100;
                  if Dial_Location = 0 then
                    Zeros_Count := Zeros_Count + 1;
                  end if;
               end;
            end if;
         end;
      end loop;

      Put_Line ("The code is" & Integer'Image(Zeros_Count));

   end Run;
end Day1;
