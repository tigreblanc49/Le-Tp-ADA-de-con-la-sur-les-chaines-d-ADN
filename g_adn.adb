with ada.Text_io, ada.Integer_Text_IO;
USE Ada.Text_IO, Ada.Integer_Text_IO;

Package body G_Char_codon IS
 TYPE T_Cell_Codon;
   TYPE T_Ptr_Codon IS ACCESS T_Cell_Codon;
   TYPE T_Codon IS RECORD
      Val : T_Codon;
      Suiv: T_Ptr_Codon;
   END RECORD;


   PROCEDURE Test IS
   BEGIN
      Put("Toto");
   END Test;


   PROCEDURE Visu_Codon (Codon : IN T_Codon) IS
   BEGIN
      FOR  I IN 1..3 LOOP
         Put(Codon(I));
      END LOOP;
   END Visu_Codon;

end G_Char_codon

