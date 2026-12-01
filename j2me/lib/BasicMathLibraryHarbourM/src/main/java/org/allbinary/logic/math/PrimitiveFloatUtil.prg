// Generated Code Do Not Modify
// package org.allbinary.logic.math
#include "hbclass.ch"

CREATE CLASS PrimitiveFloatUtil INHERIT JObject
   METHOD initFields_PrimitiveFloatUtil()
   METHOD jinit_PrimitiveFloatUtil_0()
ENDCLASS

CREATE CLASS PrimitiveFloatUtil_jstatics
   METHOD jclinit()
   METHOD getArrayInstance_0()
ENDCLASS

FUNCTION PrimitiveFloatUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PrimitiveFloatUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PrimitiveFloatUtil_jstatics
   RETURN Self

METHOD initFields_PrimitiveFloatUtil() CLASS PrimitiveFloatUtil
   PrimitiveFloatUtil_jcls()
   RETURN Self

    
METHOD jinit_PrimitiveFloatUtil_0() CLASS PrimitiveFloatUtil
   ::JObject:jinit_JObject_0()
   ::initFields_PrimitiveFloatUtil()
   RETURN Self

    
METHOD getArrayInstance_0() CLASS PrimitiveFloatUtil_jstatics
        RETURN JR_NewArray( 0, 0.0 )



