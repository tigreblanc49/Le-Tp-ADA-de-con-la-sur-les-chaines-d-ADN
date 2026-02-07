package body Gestion_pile_car is

   PROCEDURE Empiler_Car (Tete : IN out T_Ptr_Car; Car : in character) IS
   BEGIN
      Tete := NEW T_Cell_Car'(Car,Tete);
   END Empiler_Car;

   PROCEDURE Depiler_Car (Tete : IN OUT T_Ptr_Car; Car : OUT Character) IS
   BEGIN
      if tete /= null then
      Car := Tete.Val;
      Tete := tete.suiv;
      END IF;
   END Depiler_Car;

end gestion_pile_car;