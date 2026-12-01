// Generated Code Do Not Modify
// package org.allbinary.logic.system.security.crypt.jcehelper
#include "hbclass.ch"

CREATE CLASS NoCrypt INHERIT JObject
   METHOD initFields_NoCrypt()
   METHOD jifaces()
   METHOD jinit_NoCrypt_0()
   METHOD encrypt_1(l_array)
   METHOD decrypt_1(l_array)
ENDCLASS

CREATE CLASS NoCrypt_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION NoCrypt_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NoCrypt_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NoCrypt_jstatics
   RETURN Self

METHOD initFields_NoCrypt() CLASS NoCrypt
   NoCrypt_jcls()
   RETURN Self

METHOD jifaces() CLASS NoCrypt
   RETURN " CryptInterface " + ::JObject:jifaces()

METHOD jinit_NoCrypt_0() CLASS NoCrypt
   ::JObject:jinit_JObject_0()
   ::initFields_NoCrypt()
   RETURN Self

    
METHOD encrypt_1(l_array) CLASS NoCrypt
        RETURN l_array

    
METHOD decrypt_1(l_array) CLASS NoCrypt
        RETURN l_array



