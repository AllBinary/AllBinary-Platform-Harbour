// Generated Code Do Not Modify
// package org.allbinary.logic.control.crypt.file
#include "hbclass.ch"

CREATE CLASS CryptFileReader INHERIT JObject
   METHOD initFields_CryptFileReader()
   METHOD jinit_CryptFileReader_2(l_decryptedExtension, l_encryptedExtension)
   METHOD get_1(l_fileAbPath)
   METHOD getInputStream_1(l_fileAbPath)
ENDCLASS

CREATE CLASS CryptFileReader_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CryptFileReader_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CryptFileReader_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CryptFileReader_jstatics
   RETURN Self

METHOD initFields_CryptFileReader() CLASS CryptFileReader
   CryptFileReader_jcls()
   RETURN Self

    
METHOD jinit_CryptFileReader_2(l_decryptedExtension, l_encryptedExtension) CLASS CryptFileReader
   ::JObject:jinit_JObject_0()
   ::initFields_CryptFileReader()
   RETURN Self

    
METHOD get_1(l_fileAbPath) CLASS CryptFileReader
        RETURN NIL

    
METHOD getInputStream_1(l_fileAbPath) CLASS CryptFileReader
        RETURN NIL



