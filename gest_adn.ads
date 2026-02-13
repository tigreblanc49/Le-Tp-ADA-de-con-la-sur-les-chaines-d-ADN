WITH Ada.Text_IO, Ada.Integer_Text_IO,G_Char_codon, gestion_pile_car,gestion_file_car,gestion_file_codon,Gestion_AA,Ada.characters.handling;
USE Ada.Text_IO, Ada.Integer_Text_IO,G_Char_codon, gestion_pile_car,gestion_file_car,gestion_file_codon,Gestion_AA,Ada.characters.handling;




PACKAGE Gest_ADN IS
   TYPE T_ORF;
   TYPE T_ptr_ORF is access T_ORF;
   TYPE T_ORF IS RECORD
      Deb,Fin : T_ptr_Codon;
      suiv : T_ptr_ORF;
   END RECORD;

   PROCEDURE Saisie_ADN (File : IN OUT T_File_Car);
   PROCEDURE Brin_Comp (Forward : IN T_Ptr_Car; Comp : OUT T_File_Car);
   PROCEDURE Brin_Comp_File (File : IN T_File_Car; Comp : OUT T_File_Car);
   PROCEDURE Transformation (Tete : IN OUT T_Ptr_Car);
   PROCEDURE Transformation_File (File : IN OUT T_File_Car);
   PROCEDURE Codonfication (Tete : IN T_Ptr_Car; File_Codon : IN OUT T_File_Codon);
   procedure Codonfication_file (File : in t_file_car; File_codon : In out T_file_codon);
   PROCEDURE Recherche_ORF (Tete : IN T_Ptr_Codon; ORF : in out T_ptr_ORF);
   PROCEDURE Recherche_ORF_File (File1,File2 : IN out T_File_Car; ORF : in OUT T_ptr_ORF);
   PROCEDURE Trad_ORF (File : IN OUT T_File_Car; ORF : IN T_Ptr_ORF);
   PROCEDURE Affi_Aa (Liste : IN T_Ptr_Car);
   PROCEDURE Affi_AA_file (File : IN T_File_Car);
   PROCEDURE Afficher_ORF (ORF : IN T_Ptr_ORF);
end gest_ADN;
