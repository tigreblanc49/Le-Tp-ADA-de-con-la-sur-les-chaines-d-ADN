PACKAGE BODY Gest_ADN IS

   PROCEDURE Saisie_ADN (File : IN OUT T_File_Car) IS
   buffer : character;
   BEGIN
      LOOP
         Get(Buffer);
         exit when buffer = '$';
         Buffer := To_Upper(Buffer);
         CASE Buffer IS
            when 'A'|'C'|'G'|'T' =>
               Enfiler_Car(File,Buffer);
            WHEN OTHERS => NULL;
         END CASE;
      END LOOP;
   END Saisie_ADN;

   PROCEDURE Brin_Comp (Forward : IN T_Ptr_Car; Comp : OUT T_File_Car) IS
   BEGIN
      if Forward/=null then
         IF forward.Val = 'A' THEN
            Enfiler_Car(comp,'T');
         ELSIF forward.Val = 'C' THEN
          Enfiler_Car(comp,'G');
        elsif forward.Val = 'G' THEN
         Enfiler_Car(comp,'C');
        elsif forward.Val = 'T' THEN
         Enfiler_Car(comp,'A');
         END IF;
         Brin_Comp(Forward.Suiv,Comp);
      END IF;
      end brin_comp;

   PROCEDURE Brin_Comp_file (File : IN T_File_Car; Comp : OUT T_File_Car) IS
   BEGIN
      Brin_Comp(File.Deb,Comp);
   END Brin_Comp_File;

   PROCEDURE Transformation (Tete : IN OUT T_Ptr_Car) IS
   BEGIN
      IF Tete /= NULL THEN
         IF Tete.Val = 'A' THEN
            Tete.val := 'U';
            Transformation(Tete.Suiv);
         elsif Tete.Val = 'C' THEN
            Tete.val := 'G';
            Transformation(Tete.Suiv);
        elsif Tete.Val = 'G' THEN
            Tete.val := 'C';
            Transformation(Tete.Suiv);
        elsif Tete.Val = 'T' THEN
            Tete.val := 'A';
            Transformation(Tete.Suiv);
         ELSE
            transformation(Tete.suiv);
         END IF;
      END IF;
   END Transformation;

   PROCEDURE Transformation_File (File : IN OUT T_File_Car) IS
   BEGIN
      Transformation(File.Deb);
   END Transformation_File;

   PROCEDURE Codonfication (Tete : IN T_Ptr_Car; File_Codon : IN OUT T_File_Codon) IS
   buffer : t_codon;
   BEGIN
      IF Tete /= NULL AND THEN Tete.Suiv /= NULL AND THEN Tete.Suiv.Suiv /= null THEN
         Buffer(1) := Tete.Val;
         Buffer(2) := Tete.Suiv.Val;
         Buffer(3) := Tete.Suiv.Suiv.Val;
         Enfiler_Codon(File_Codon,Buffer);
         Codonfication(Tete.Suiv.Suiv.suiv,File_Codon);
      END IF;
   END Codonfication;
 procedure Codonfication_file (File : in t_file_car; File_codon : In out T_file_codon) is
 BEGIN
    Codonfication(File.Deb,File_codon);
 END Codonfication_File;

   procedure Recherche_ORF (Tete : in T_ptr_codon; Deb_ORF, Fin_ORF : out T_ptr_codon) is
   BEGIN
      IF Tete /= NULL THEN
         IF Tete.Val = "AUG" and then deb_ORF = null THEN
            Deb_ORF := Tete; recherche_ORF(Tete.suiv,Deb_ORF,Fin_ORF);
         elsif Deb_ORF /= NULL AND THEN (Tete.Val = "UAA" OR ELSE Tete.Val = "UAG" OR ELSE Tete.Val = "UGA") THEN
            Fin_ORF := Tete;
         ELSE
            Recherche_ORF(Tete.suiv,Deb_ORF,Fin_ORF);
         END IF;
      END IF;
   END Recherche_ORF;

   PROCEDURE Recherche_ORF_File (File : IN T_File_Codon; Deb_ORF, Fin_ORF : out T_Ptr_Codon) IS
   BEGIN
      Recherche_ORF(File.Deb,Deb_ORF,Fin_ORF);
   END Recherche_ORF_File;

   PROCEDURE Trad_ORF (file : IN OUT T_file_Car; Deb_ORF,Fin_ORF : IN T_Ptr_Codon) IS
   buffer : character;
   BEGIN
      IF deb_orf /= Fin_Orf THEN
         Enfiler_Car(file,Trad_Codon(Deb_ORF.val)); trad_orf(file,deb_orf.suiv,fin_orf);
      ELSE
         Enfiler_Car(file,Trad_Codon(Deb_ORF.Val));
      END IF;
   END Trad_Orf;






end gest_ADN;


