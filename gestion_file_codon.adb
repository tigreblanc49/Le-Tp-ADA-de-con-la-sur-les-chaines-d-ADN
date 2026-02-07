PACKAGE BODY Gestion_File_Codon IS

   PROCEDURE Enfiler_Codon (File : IN OUT T_File_Codon; Cod : IN t_codon) IS
   BEGIN
   IF File.deb = NULL THEN
      File.Deb := NEW T_Cell_codon'(cod,null);
      File.fin := file.deb;
   else
   File.Fin.suiv := NEW T_Cell_codon'(cod,NULL);
   File.Fin := File.Fin.Suiv;
   END IF;
END Enfiler_codon;

   PROCEDURE Defiler_Codon (File : IN OUT T_File_Codon; Cod : OUT T_Codon) IS
   BEGIN
      cod:= File.Deb.Val;
   File.Deb := File.Deb.Suiv;
   END Defiler_codon;

   PROCEDURE Visu_File_Codon (File : IN T_File_Codon) IS
   BEGIN
      Visu_Liste_Codon(File.Deb);
      end visu_file_codon;

end gestion_file_codon;
