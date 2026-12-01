// Generated Code Do Not Modify
// package org.allbinary.business.init
#include "hbclass.ch"

CREATE CLASS InitInfoDocument INHERIT JObject
   VAR f_initInfoDocument
   METHOD initFields_InitInfoDocument()
   METHOD jinit_InitInfoDocument_0()
ENDCLASS

CREATE CLASS InitInfoDocument_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InitInfoDocument_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InitInfoDocument_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InitInfoDocument_jstatics
   RETURN Self

METHOD initFields_InitInfoDocument() CLASS InitInfoDocument
   InitInfoDocument_jcls()
   RETURN Self

    
METHOD jinit_InitInfoDocument_0() CLASS InitInfoDocument
   ::JObject:jinit_JObject_0()
   ::initFields_InitInfoDocument()
   RETURN Self



