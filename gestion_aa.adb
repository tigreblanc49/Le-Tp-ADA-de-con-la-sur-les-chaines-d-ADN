PACKAGE BODY Gestion_AA IS
   FUNCTION Trad_Codon (
         Cod : IN     T_Codon)
     RETURN Character IS
   BEGIN
      IF Cod = "UUU" OR ELSE Cod = "UUC" THEN
         RETURN('F');
      ELSIF
            Cod = "UUA" OR ELSE Cod = "UUG" OR ELSE Cod = "CUU" OR ELSE Cod = "CUC" OR ELSE Cod = "CUA" OR ELSE Cod = "CUG" THEN
         RETURN('L');
      ELSIF Cod = "AUU" OR ELSE Cod = "AUC" OR ELSE Cod = "AUA" THEN
         RETURN('I');
      ELSIF
            Cod = "AUG" THEN
         RETURN('M');
      ELSIF Cod = "GUU" OR ELSE Cod = "GUA" OR ELSE Cod = "GUC" OR ELSE Cod = "GUG" THEN
         RETURN('V');
      ELSIF
            Cod = "UCU" OR ELSE Cod = "UCC" OR ELSE Cod = "UCA" OR ELSE Cod = "UCG" OR ELSE Cod = "AGC" OR ELSE Cod = "AGU" THEN
         RETURN('S');
      ELSIF
            Cod = "CCC" OR ELSE Cod = "CCU" OR ELSE Cod = "CCA" OR ELSE Cod = "CCG" THEN
         RETURN('P');
      ELSIF
            Cod = "ACU" OR ELSE Cod = "ACC" OR ELSE Cod = "ACA" OR ELSE Cod = "ACG" THEN
         RETURN ('T');
      ELSIF
            Cod = "GCU" OR ELSE Cod = "GCC" OR ELSE Cod = "GCA" OR ELSE Cod = "GCG" then
         RETURN('A');
      ELSIF
            Cod = "UAU" OR ELSE Cod = "UAC" THEN
         RETURN('Y');
      ELSIF
            Cod = "UAA" OR ELSE Cod = "UAG" THEN
         RETURN('#');
      ELSIF
            Cod = "CAU" OR ELSE Cod = "CAC" THEN
         RETURN('H');
      ELSIF
            Cod = "CAA" OR ELSE Cod = "CAG" THEN
         RETURN('Q');
      ELSIF
            Cod = "AAU" OR ELSE Cod = "AAC" THEN
         RETURN('N');
      ELSIF
            Cod = "AAA" OR ELSE Cod = "AAG" THEN
         RETURN ('K');
      ELSIF
            Cod = "GAU" OR ELSE Cod = "GAC" THEN
         RETURN('D');
      ELSIF
            Cod = "GAA" OR ELSE Cod = "GAG" THEN
         RETURN('E');
      ELSIF
            Cod = "UGG" THEN
         RETURN('W');
      ELSIF
            Cod = "CGU" OR ELSE Cod = "CGC" OR ELSE Cod = "CGU" OR ELSE Cod = "CGG" or else cod = "AGA" or else cod = "AGG" THEN
         RETURN('R');
      ELSIF
            Cod = "GGU" OR ELSE Cod = "GGC" OR ELSE Cod = "GGA" OR ELSE Cod = "GGG" THEN
         RETURN('G');
      ELSE
         RETURN('/');
      END IF;




         END Trad_Codon;
   END Gestion_AA;
