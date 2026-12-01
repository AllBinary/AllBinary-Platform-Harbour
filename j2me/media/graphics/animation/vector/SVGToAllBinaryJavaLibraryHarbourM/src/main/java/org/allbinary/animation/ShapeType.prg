// Generated Code Do Not Modify
// package org.allbinary.animation
#include "hbclass.ch"

CREATE CLASS ShapeType INHERIT JObject
   VAR f_name
   METHOD initFields_ShapeType()
   METHOD jinit_ShapeType_1(l_name)
   METHOD getName_0()
ENDCLASS

CREATE CLASS ShapeType_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ShapeType_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ShapeType_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ShapeType_jstatics
   RETURN Self

METHOD initFields_ShapeType() CLASS ShapeType
   ShapeType_jcls()
   RETURN Self

    
METHOD jinit_ShapeType_1(l_name) CLASS ShapeType
   ::JObject:jinit_JObject_0()
   ::initFields_ShapeType()
        Self:f_name := l_name
   RETURN Self

    
METHOD getName_0() CLASS ShapeType
        RETURN Self:f_name



