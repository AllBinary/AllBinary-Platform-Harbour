// Generated Code Do Not Modify
// package org.allbinary.init.crypt.jcehelper
#include "hbclass.ch"

CREATE CLASS CryptInterface INHERIT JObject
   METHOD jinit_CryptInterface_0()
   METHOD encrypt_1(l_array)
   METHOD decrypt_1(l_array)
ENDCLASS

CREATE CLASS CryptInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CryptInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CryptInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CryptInterface_jstatics
   RETURN Self

METHOD jinit_CryptInterface_0() CLASS CryptInterface
   RETURN Self

    
METHOD encrypt_1(l_array) CLASS CryptInterface
   Break( JR_AbstractMethod( "encrypt" ) )
   RETURN NIL

    
METHOD decrypt_1(l_array) CLASS CryptInterface
   Break( JR_AbstractMethod( "decrypt" ) )
   RETURN NIL



