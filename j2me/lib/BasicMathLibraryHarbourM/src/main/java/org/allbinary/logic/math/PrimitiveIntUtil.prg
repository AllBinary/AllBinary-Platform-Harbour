// Generated Code Do Not Modify
// package org.allbinary.logic.math
#include "hbclass.ch"

CREATE CLASS PrimitiveIntUtil INHERIT JObject
   METHOD initFields_PrimitiveIntUtil()
   METHOD jinit_PrimitiveIntUtil_0()
ENDCLASS

CREATE CLASS PrimitiveIntUtil_jstatics
   METHOD jclinit()
   METHOD getArrayInstance_0()
   METHOD getTwoDimensionalArrayInstance_0()
ENDCLASS

FUNCTION PrimitiveIntUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PrimitiveIntUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PrimitiveIntUtil_jstatics
   RETURN Self

METHOD initFields_PrimitiveIntUtil() CLASS PrimitiveIntUtil
   PrimitiveIntUtil_jcls()
   RETURN Self

    
METHOD jinit_PrimitiveIntUtil_0() CLASS PrimitiveIntUtil
   ::JObject:jinit_JObject_0()
   ::initFields_PrimitiveIntUtil()
   RETURN Self

    
METHOD getArrayInstance_0() CLASS PrimitiveIntUtil_jstatics
        RETURN NullUtil_jcls():getInstance_0():f_NULL_INT_ARRAY

    
METHOD getTwoDimensionalArrayInstance_0() CLASS PrimitiveIntUtil_jstatics
        RETURN NullUtil_jcls():getInstance_0():f_NULL_INT_ARRAY_ARRAY



