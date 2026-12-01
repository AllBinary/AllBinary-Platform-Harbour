// Generated Code Do Not Modify
// package org.allbinary.logic.control.crypt.jcehelper
#include "hbclass.ch"

CREATE CLASS AbCrypt INHERIT JObject
   METHOD initFields_AbCrypt()
   METHOD jinit_AbCrypt_2(l_algorithm, l_key)
   METHOD encrypt_1(l_array)
   METHOD decrypt_1(l_array)
   METHOD mutilate_1(l_array)
ENDCLASS

CREATE CLASS AbCrypt_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AbCrypt_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AbCrypt_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AbCrypt_jstatics
   RETURN Self

METHOD initFields_AbCrypt() CLASS AbCrypt
   AbCrypt_jcls()
   RETURN Self

    
METHOD jinit_AbCrypt_2(l_algorithm, l_key) CLASS AbCrypt
   ::JObject:jinit_JObject_0()
   ::initFields_AbCrypt()
   RETURN Self

    
METHOD encrypt_1(l_array) CLASS AbCrypt
        RETURN NIL

    
METHOD decrypt_1(l_array) CLASS AbCrypt
        RETURN NIL

    
METHOD mutilate_1(l_array) CLASS AbCrypt
        RETURN NIL



