WITH Ada.Text_Io, Ada.Integer_Text_IO, G_Char_Codon;
USE Ada.Text_Io, Ada.Integer_Text_IO, G_Char_Codon;



PACKAGE Gestion_File_Car IS
   TYPE T_File_Car IS record
      Deb : T_Ptr_Car;
      Fin : T_Ptr_Car;
   END RECORD;

   PROCEDURE Supprimer_File_Car (File : OUT T_File_Car);
   PROCEDURE Enfiler_Car (File : IN OUT T_File_Car; Car : IN Character);
   PROCEDURE Defiler_Car (File : IN OUT T_File_Car; Car : OUT Character);
   procedure Visu_file_car (File: in t_file_car);
end gestion_file_car;
