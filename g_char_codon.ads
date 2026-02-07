PACKAGE G_Char_codon IS
   TYPE T_Cell_Car;
   TYPE T_Ptr_Car IS ACCESS T_Cell_Car;
   TYPE T_Cell_Car IS RECORD
      Val : Character;
      Suiv : T_Ptr_Car;
   END RECORD;
   SUBTYPE T_Codon IS String(1..3);
   TYPE T_Cell_Codon;
   TYPE T_Ptr_Codon IS ACCESS T_Cell_Codon;
   TYPE T_Cell_Codon IS RECORD
      Val : T_Codon;
      Suiv: T_Ptr_Codon;
   END RECORD;

   procedure Test;
   PROCEDURE Visu_Codon(Codon : IN T_Codon);
   PROCEDURE Visu_Liste_Codon(Tete : IN T_Ptr_Codon);
   PROCEDURE Visu_Liste_Car(Tete : IN T_Ptr_Car);
   PROCEDURE T_Ajout_Car(Tete : IN out T_Ptr_Car;Car : IN Character);
   procedure T_ajout_codon(Tete : in out T_ptr_codon;Cod : in t_codon);




END G_char_codon;

