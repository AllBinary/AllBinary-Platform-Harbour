// Generated Code Do Not Modify
// package org.allbinary.logic.control.crypt
#include "hbclass.ch"

CREATE CLASS SuperCrypt INHERIT JObject
   METHOD initFields_SuperCrypt()
   METHOD jinit_SuperCrypt_1(l_key)
   METHOD encrypt_1(l_value)
   METHOD decrypt_1(l_value)
ENDCLASS

CREATE CLASS SuperCrypt_jstatics
   VAR f_KEYMAX INIT 0
   METHOD jclinit()
ENDCLASS

FUNCTION SuperCrypt_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SuperCrypt_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SuperCrypt_jstatics
   RETURN Self

METHOD initFields_SuperCrypt() CLASS SuperCrypt
   SuperCrypt_jcls()
   RETURN Self

    
METHOD jinit_SuperCrypt_1(l_key) CLASS SuperCrypt
   ::JObject:jinit_JObject_0()
   ::initFields_SuperCrypt()
   RETURN Self

    
METHOD encrypt_1(l_value) CLASS SuperCrypt
        RETURN NIL

    
METHOD decrypt_1(l_value) CLASS SuperCrypt
        RETURN NIL



