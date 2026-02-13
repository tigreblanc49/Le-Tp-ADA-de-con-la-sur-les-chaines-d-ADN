WITH Ada.Text_IO, Ada.Integer_Text_IO,G_Char_codon, gestion_pile_car,gestion_file_car,gestion_file_codon,Gestion_AA,Gest_ADN;
USE Ada.Text_IO, Ada.Integer_Text_IO,G_Char_codon, gestion_pile_car,gestion_file_car,gestion_file_codon,Gestion_AA,Gest_ADN;

PROCEDURE Main_G_ADN IS
   menu : boolean := true;
   Car,recup : Character;
   Chaine_ADN, RChaine_ADN, liste_aa : T_File_Car;
   f_ORF : T_ptr_ORF;
BEGIN
   WHILE Menu = True LOOP
      LOOP
         put("***********************************************************************************************************************"); new_line;
   Put("Bievenue dans notre logiciel d'analyse de brins d'ADN. Vous pouvez : "); New_Line;
   Put("1 - Saisir une chaine d'ADN"); New_Line;
   Put("2 - Determiner les ORFs des 6 phases d'un brins saisit"); New_Line;
   Put("3 - Visualiser les sequences d'acides amines obtenus par les ORFs"); New_Line;
   put("4 - Quitter le logiciel"); new_line;
   Put("Veuillez entrer le numero correspondant a ce que vous comptez effectuer"); New_Line;

      Get(car); Skip_Line;
      CASE Car IS
         WHEN '1' => Put("Vous avez choisis la saisie d'un brin d'ADN, vous pouvez desormais saisir votre chaine de nucleotide"); New_Line; Put("les fautes de frappe ne seront pas prise en compte, appuyez sur '$' pour finir la saisie"); New_Line;
               Supprimer_File_Car(Chaine_ADN);
               Supprimer_file_car(Rchaine_ADN);
            Saisie_ADN(Chaine_ADN);
            Put("Votre chaine est la suivante : ");
            New_Line;
            visu_file_car(Chaine_ADN); new_line;
            Put("La chaine complementaire est la suivante : "); New_Line;
            Brin_Comp_File(Chaine_ADN, RChaine_ADN);
            visu_file_car(RChaine_ADN);
            new_line;
            put("Retour au menu principal"); new_line;
            WHEN '2' => IF Chaine_ADN.Deb = NULL THEN
                  Put("Veuillez tout d'abord entrer un chaine de caracteres");
               ELSE
                  Put("Voici les resultats de l'analyse ORF : "); new_line;
                  Transformation_file(Chaine_ADN);                  Transformation_file(RChaine_ADN);
                  Recherche_Orf_File(Chaine_ADN,RChaine_ADN,F_ORF);
                  if F_ORF = null then
                     Put("aucun ORF n'a ete trouve"); New_Line;
                  ELSe
                     Afficher_ORF(F_Orf);
                  END IF;
                  end if;
            WHEN '3' => Put("Les sequences d'acide amine produites par les ORF qui ont ete trouves sont les suivantes : "); New_Line;
               Trad_Orf(Liste_Aa,F_Orf);
               Affi_Aa_File(Liste_Aa);
            when'4' => put("Merci d'avoir utilise nos services"); new_line; put("***********************************************************************************************************************"); menu := false; exit;
            WHEN OTHERS => Put("Veuillez reessayer");
         END CASE;
      END LOOP;
         end loop;




END Main_G_ADN;

