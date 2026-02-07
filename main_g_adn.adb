WITH Ada.Text_IO, Ada.Integer_Text_IO,G_Char_codon, gestion_pile_car,gestion_file_car,gestion_file_codon,Gestion_AA,Gest_ADN;
USE Ada.Text_IO, Ada.Integer_Text_IO,G_Char_codon, gestion_pile_car,gestion_file_car,gestion_file_codon,Gestion_AA,Gest_ADN;

PROCEDURE Main_G_ADN IS
   menu : boolean := true;
   Car,recup : Character;
   Chaine_ADN, RChaine_ADN : T_File_Car;
   ORF1,ORF2,ORF3, FORF1,FORF2,FORF3 : T_Ptr_Codon := null;
   RORF1,RORF2,RORF3,FRORF1,FRORF2,FRORF3 : T_Ptr_Codon := NULL;
   Cod1,Cod2,Cod3,Cod4,Cod5,Cod6 : t_file_codon;
BEGIN
   While menu = true LOOP
   put("***********************************************************************************************************************"); new_line;
   Put("Bievenue dans notre logiciel d'analyse de brins d'ADN. Vous pouvez : "); New_Line;
   Put("1 - Saisir une chaine d'ADN"); New_Line;
   Put("2 - Determiner les ORFs des 6 phases d'un brins saisit"); New_Line;
   Put("3 - Visualiser les sequences d'acides amines obtenus par les ORFs"); New_Line;
   put("4 - Quitter le logiciel"); new_line;
   Put("Veuillez entrer le numero correspondant a ce que vous comptez effectuer"); New_Line;
      loop
      Get(car); Skip_Line;
      CASE Car IS
         WHEN '1' => Put("Vous avez choisis la saisie d'un brin d'ADN, vous pouvez desormais saisir votre chaine de nucleotide"); New_Line; Put("les fautes de frappe ne seront pas prise en compte, appuyez sur '$' pour finir la saisie"); New_Line;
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
                  Put("Voici les ORF qui ont ete trouve : ");
                  codonfication_file(Chaine_ADN,cod1);
                  Recherche_Orf_File(cod1,ORF1,FORF1);
                  IF ORF1 /= NULL THEN
                     Put("ORF 1 Forward"); new_line;
                  END IF;
                  Defiler_Car(Chaine_Adn,recup);
                  codonfication_file(Chaine_ADN,cod2);
                  Recherche_Orf_File(cod2,ORF2,FORF2);
                  IF ORF2 /= NULL THEN
                     Put("ORF 2 Forward");
                  END IF;
                  Defiler_Car(Chaine_Adn,recup);
                  codonfication_file(Chaine_ADN,cod3);
                  Recherche_Orf_File(cod3,ORF3,FORF3);
                  IF ORF2 /= NULL THEN
                     Put("ORF 3 Forward");
                  END IF;
                  codonfication_file(RChaine_ADN,cod4);
                  Recherche_Orf_File(cod4,RORF1,FRORF1);
                  IF RORF1 /= NULL THEN
                     Put("ORF 1 Reverse"); new_line;
                  END IF;
                  Defiler_Car(RChaine_Adn,recup);
                  codonfication_file(RChaine_ADN,cod5);
                  Recherche_Orf_File(cod5,RORF2,FRORF2);
                  IF RORF2 /= NULL THEN
                     Put("ORF 2 Reverse"); new_line;
                  END IF;
                  Defiler_Car(RChaine_Adn,recup);
                  codonfication_file(RChaine_ADN,cod6);
                  Recherche_Orf_File(cod6,RORF3,FRORF3);
                  IF RORF3 /= NULL THEN
                     Put("ORF 3 Reverse"); new_line;
                  END IF;
                  end if;
         WHEN '3' => put("en developpement");

            when'4' => put("Merci d'avoir utilise nos services"); new_line; put("***********************************************************************************************************************"); menu := false; exit;
            WHEN OTHERS => Put("Veuillez reessayer");
         END CASE;
      END LOOP;
         end loop;




END Main_G_ADN;

