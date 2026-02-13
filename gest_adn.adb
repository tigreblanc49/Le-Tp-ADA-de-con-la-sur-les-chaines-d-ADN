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

   procedure Recherche_ORF (Tete : in T_ptr_codon; ORF : in out T_ptr_ORF) is
   BEGIN
      IF Tete /= NULL AND THEN ORF /= NULL THEN
         IF ORF.Deb /= NULL AND THEN ORF.Fin /= NULL THEN
            Recherche_Orf(Tete,Orf.Suiv);
            else
         IF Tete.Val = "AUG" AND THEN ORF.Deb = null THEN
            ORF.deb := Tete; recherche_ORF(Tete.suiv,ORF);
         elsif ORF.deb /= null AND THEN (Tete.Val = "UAA" OR ELSE Tete.Val = "UAG" OR ELSE Tete.Val = "UGA") THEN
            ORF.fin := Tete; ORF := new t_ORF'(Null,null,ORF);
         ELSE
            Recherche_ORF(Tete.suiv,ORF);
         END IF; end if;
      ELSIF Tete /= NULL THEN
          IF Tete.Val = "AUG" THEN
           ORF := NEW T_Orf'(tete,NULL,ORF);
            Recherche_ORF(Tete,ORF);
            end if;
      END IF;
   END Recherche_ORF;

   PROCEDURE Recherche_ORF_File (File1,File2 : IN out T_File_Car; ORF : in out T_ptr_ORF) IS
      Buffer : Character;
      buffer_c : t_file_codon;
   BEGIN
      Codonfication_File(File1,Buffer_C);
      Recherche_ORF(Buffer_C.Deb,ORF);   Buffer_C.deb := null; Buffer_C.fin := null;
      Defiler_Car(File1,Buffer);
      codonfication_file(file1,buffer_c);
      Recherche_ORF(buffer_c.Deb,ORF);
      Defiler_Car(File1,Buffer);  Buffer_C.deb := null;   Buffer_C.fin := null;
      codonfication_file(file1,buffer_c);
      Recherche_ORF(Buffer_C.Deb,ORF); Buffer_C.deb := null; Buffer_C.fin := null;
      codonfication_file(file2,buffer_c);
      Recherche_ORF(buffer_c.Deb,ORF);
      Defiler_Car(File2,Buffer); Buffer_C.deb := null; Buffer_C.fin := null;
      codonfication_file(file2,buffer_c);
      Recherche_ORF(buffer_c.Deb,ORF);
      Defiler_Car(File2,Buffer); Buffer_C.deb := null; Buffer_C.fin := null;
      codonfication_file(file2,buffer_c);
      Recherche_ORF(buffer_c.Deb,ORF);
   END Recherche_ORF_File;

   PROCEDURE Trad_ORF (file : IN OUT T_file_Car; ORF : IN T_Ptr_ORF) IS
      Buffer : Character;
      p : t_ptr_codon;
   BEGIN
      if ORF /= null and then ORF.deb /= null and then ORF.fin /= null then
      p := ORF.deb;
      while p /= orf.fin loop
         Enfiler_Car(File,Trad_Codon(P.Val));
         P := P.Suiv;
      END LOOP;
         Enfiler_Car(File,Trad_Codon(P.Val));
         Enfiler_Car(File,'#');
         trad_orf(file,ORF.suiv);
      ELSIF
            ORF /= NULL THEN
         Trad_Orf(File,ORF.Suiv);
      END IF;
   END Trad_Orf;

   PROCEDURE Affi_Aa (Liste : IN T_Ptr_Car) IS
   BEGIN
      IF Liste /= NULL THEN
         IF Liste.Val = '#' THEN
           new_line; Affi_Aa(Liste.Suiv);
         ELSIF Liste.Val = '/' THEN
            Affi_Aa(Liste.Suiv);
         ELSE
            Put(Liste.Val); Affi_Aa(Liste.Suiv);
         END IF;
      END IF;
   END Affi_Aa;

   PROCEDURE Affi_AA_file (File : IN T_File_Car) IS
   BEGIN
      Affi_Aa(File.Deb);
   END Affi_Aa_File;




   PROCEDURE Afficher_ORF (ORF : IN T_Ptr_ORF) is
   P : t_ptr_codon := null;
   BEGIN
      IF ORF /= NULL THEN
         IF ORF.Deb = NULL AND THEN ORF.Fin = null THEN
            Put("suivant"); New_Line;
         elsIF Orf.Fin /= NULL THEN
            P := ORF.deb;
               WHILE P /= ORF.Fin LOOP
               Put(P.Val); Put(" - ");
               P := P.Suiv;
            END LOOP;
            Put(P.Val);
            New_Line;
         END IF;
         afficher_ORF(ORF.suiv);

      END IF;
      end afficher_orf;





end gest_ADN;


