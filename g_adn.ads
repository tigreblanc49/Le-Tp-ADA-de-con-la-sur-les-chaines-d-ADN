PACKAGE G_Chara_codonIS
   TYPE T_Cell_Car;
   TYPE T_Ptr_Car IS ACCESS T_Cell_Car;
   TYPE T_Cell_Car IS RECORD
      Val : Character;
      Suiv : T_Ptr_Car;
   END RECORD;
   SUBTYPE T_Codon IS String(1..3);


   procedure Test;
   PROCEDURE Visu_Codon(Codon : IN T_Codon);
END G_Adn;

