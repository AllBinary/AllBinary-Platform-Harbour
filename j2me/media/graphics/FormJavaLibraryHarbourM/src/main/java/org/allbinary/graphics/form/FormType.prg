// Generated Code Do Not Modify
// package org.allbinary.graphics.form
#include "hbclass.ch"

CREATE CLASS FormType INHERIT JObject
   VAR f_name
   METHOD initFields_FormType()
   METHOD jinit_FormType_1(l_name)
   METHOD toString_0()
ENDCLASS

CREATE CLASS FormType_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION FormType_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := FormType_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS FormType_jstatics
   RETURN Self

METHOD initFields_FormType() CLASS FormType
   FormType_jcls()
   RETURN Self

    
METHOD jinit_FormType_1(l_name) CLASS FormType
   ::JObject:jinit_JObject_0()
   ::initFields_FormType()
        Self:f_name := l_name
   RETURN Self

    
METHOD toString_0() CLASS FormType
        RETURN Self:f_name



