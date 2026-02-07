WITH Ada.Text_IO, Ada.Integer_Text_IO, G_Char_Codon;
USE Ada.Text_IO,Ada.Integer_Text_IO, G_Char_Codon;

PACKAGE Gestion_File_Codon IS
   TYPE T_File_Codon IS RECORD
      Deb : T_Ptr_Codon;
      Fin : T_Ptr_Codon;
   END RECORD;

   PROCEDURE Enfiler_Codon (File : IN OUT T_File_Codon; Cod : IN T_Codon);
   PROCEDURE Defiler_Codon (File : IN OUT T_File_Codon; Cod : OUT T_Codon);
   PROCEDURE Visu_File_Codon (File : IN T_File_Codon);
end gestion_file_codon;