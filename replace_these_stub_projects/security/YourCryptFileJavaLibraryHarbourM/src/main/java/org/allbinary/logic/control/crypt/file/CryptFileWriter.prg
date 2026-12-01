// Generated Code Do Not Modify
// package org.allbinary.logic.control.crypt.file
#include "hbclass.ch"

CREATE CLASS CryptFileWriter INHERIT JObject
   METHOD initFields_CryptFileWriter()
   METHOD jinit_CryptFileWriter_2(l_decryptedExtension, l_encryptedExtension)
   METHOD write_2(l_fileAbPath, l_document)
ENDCLASS

CREATE CLASS CryptFileWriter_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CryptFileWriter_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CryptFileWriter_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CryptFileWriter_jstatics
   RETURN Self

METHOD initFields_CryptFileWriter() CLASS CryptFileWriter
   CryptFileWriter_jcls()
   RETURN Self

    
METHOD jinit_CryptFileWriter_2(l_decryptedExtension, l_encryptedExtension) CLASS CryptFileWriter
   ::JObject:jinit_JObject_0()
   ::initFields_CryptFileWriter()
   RETURN Self

    
METHOD write_2(l_fileAbPath, l_document) CLASS CryptFileWriter
    RETURN NIL



