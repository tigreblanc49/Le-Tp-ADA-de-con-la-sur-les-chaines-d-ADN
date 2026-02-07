WITH Ada.Text_IO, Ada.Integer_Text_IO,G_Char_codon;
USE Ada.Text_IO, Ada.Integer_Text_IO, G_Char_Codon;


PACKAGE Gestion_Pile_Car IS

   PROCEDURE Empiler_Car (Tete : IN OUT T_Ptr_Car;Car : IN Character);
   PROCEDURE Depiler_Car (Tete : IN OUT T_Ptr_Car; Car : OUT Character);
end gestion_pile_car;