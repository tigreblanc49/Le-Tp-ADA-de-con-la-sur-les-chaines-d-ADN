PACKAGE BODY Gestion_File_Car IS

   PROCEDURE Enfiler_Car (File : IN OUT T_File_Car; Car : IN Character) IS
   BEGIN
   IF File.deb = NULL THEN
      File.Deb := NEW T_Cell_Car'(Car,null);
      File.fin := file.deb;
   else
   File.Fin.suiv := NEW T_Cell_car'(Car,NULL);
   File.Fin := File.Fin.Suiv;
   END IF;
END Enfiler_car;

   PROCEDURE Defiler_Car (File : IN OUT T_File_Car; Car : OUT Character) Is
   BEGIN
   Car := File.Deb.Val;
   File.Deb := File.Deb.Suiv;
   END Defiler_Car;
   procedure Visu_file_car (File: in t_file_car) is
   BEGIN
      Visu_Liste_Car(File.Deb);
   END Visu_File_Car;

   PROCEDURE Supprimer_File_Car (File : OUT T_File_Car) IS
   BEGIN
      File.Deb := NULL;
   END Supprimer_File_Car;


End Gestion_file_car;