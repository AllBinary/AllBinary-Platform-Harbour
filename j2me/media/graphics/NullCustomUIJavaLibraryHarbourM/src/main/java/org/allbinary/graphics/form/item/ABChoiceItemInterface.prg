// Generated Code Do Not Modify
// package org.allbinary.graphics.form.item
#include "hbclass.ch"

CREATE CLASS ABChoiceItemInterface INHERIT JObject
   METHOD jinit_ABChoiceItemInterface_0()
ENDCLASS

CREATE CLASS ABChoiceItemInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ABChoiceItemInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ABChoiceItemInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ABChoiceItemInterface_jstatics
   RETURN Self

METHOD jinit_ABChoiceItemInterface_0() CLASS ABChoiceItemInterface
   RETURN Self



