// Generated Code Do Not Modify
// package org.allbinary.logic
#include "hbclass.ch"

CREATE CLASS VectorUtil INHERIT JObject
   METHOD initFields_VectorUtil()
   METHOD jinit_VectorUtil_0()
   METHOD getSize_1(l_anyType)
   METHOD elementAt_2(l_anyType, l_index)
ENDCLASS

CREATE CLASS VectorUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION VectorUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := VectorUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS VectorUtil_jstatics
    ::f_instance := VectorUtil():jinit_VectorUtil_0()
   RETURN Self

METHOD initFields_VectorUtil() CLASS VectorUtil
   VectorUtil_jcls()
   RETURN Self

METHOD jinit_VectorUtil_0() CLASS VectorUtil
   ::JObject:jinit_JObject_0()
   ::initFields_VectorUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS VectorUtil_jstatics
        RETURN VectorUtil_jcls():f_instance

    
METHOD getSize_1(l_anyType) CLASS VectorUtil
   LOCAL l_vector
        l_vector := l_anyType
        RETURN l_vector:size_0()

    
METHOD elementAt_2(l_anyType, l_index) CLASS VectorUtil
   LOCAL l_vector
        l_vector := l_anyType
        RETURN l_vector:elementAt_1( l_index )



