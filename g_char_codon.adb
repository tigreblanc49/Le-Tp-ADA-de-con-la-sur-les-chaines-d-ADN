with ada.Text_io, ada.Integer_Text_IO;
USE Ada.Text_IO, Ada.Integer_Text_IO;

Package body G_Char_codon IS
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

   PROCEDURE Visu_Liste_Codon (Tete : IN t_ptr_codon) IS
   BEGIN
      IF Tete/=NULL THEN
         Visu_Codon(Tete.Val);
         put(" - ");
         Visu_liste_Codon(Tete.Suiv);
      END IF;
   END Visu_Liste_Codon;

   PROCEDURE Visu_Liste_Car (Tete : IN T_Ptr_Car) IS
   BEGIN
      IF Tete/= NULL THEN
         Put(Tete.Val);
         Visu_Liste_Car(Tete.Suiv);
      END IF;
   END Visu_Liste_Car;

   PROCEDURE T_Ajout_Car (Tete : IN out T_Ptr_Car; Car : in character) IS
   BEGIN
      Tete := NEW T_Cell_Car'(Car,Tete);
   END T_Ajout_Car;

   PROCEDURE T_Ajout_Codon (Tete : IN OUT T_Ptr_Codon; Cod : IN T_Codon) IS
   BEGIN
      Tete := NEW T_Cell_Codon'(Cod,Tete);
   END T_Ajout_Codon;


end G_Char_codon;

