WITH Ada.Text_IO, Ada.Integer_Text_IO,G_Char_codon, gestion_pile_car,gestion_file_car,gestion_file_codon,Gestion_AA,Ada.characters.handling;
USE Ada.Text_IO, Ada.Integer_Text_IO,G_Char_codon, gestion_pile_car,gestion_file_car,gestion_file_codon,Gestion_AA,Ada.characters.handling;

package Gest_ADN is
   PROCEDURE Saisie_ADN (File : IN OUT T_File_Car);
   PROCEDURE Brin_Comp (Forward : IN T_Ptr_Car; Comp : OUT T_File_Car);
   PROCEDURE Brin_Comp_File (File : IN T_File_Car; Comp : OUT T_File_Car);
   PROCEDURE Transformation (Tete : IN OUT T_Ptr_Car);
   PROCEDURE Transformation_File (File : IN OUT T_File_Car);
   PROCEDURE Codonfication (Tete : IN T_Ptr_Car; File_Codon : IN OUT T_File_Codon);
   procedure Codonfication_file (File : in t_file_car; File_codon : In out T_file_codon);
   PROCEDURE Recherche_ORF (Tete : IN T_Ptr_Codon; Deb_ORF, Fin_ORF : out T_Ptr_Codon);
   PROCEDURE Recherche_ORF_File (File : IN T_File_Codon; Deb_ORF, Fin_ORF : OUT T_Ptr_Codon);
   PROCEDURE Trad_ORF (file : IN OUT T_file_Car; Deb_ORF,Fin_ORF : IN T_Ptr_Codon);
end gest_ADN;
