// Generated Code Do Not Modify
// package org.allbinary.logic.math.permutations
#include "hbclass.ch"

CREATE CLASS ComparableObject INHERIT JObject
   METHOD initFields_ComparableObject()
   METHOD jifaces()
   METHOD jinit_ComparableObject_0()
   METHOD compareTo_1(l_anyType)
ENDCLASS

CREATE CLASS ComparableObject_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ComparableObject_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ComparableObject_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ComparableObject_jstatics
   RETURN Self

METHOD initFields_ComparableObject() CLASS ComparableObject
   ComparableObject_jcls()
   RETURN Self

METHOD jifaces() CLASS ComparableObject
   RETURN " Comparable " + ::JObject:jifaces()

METHOD jinit_ComparableObject_0() CLASS ComparableObject
   ::JObject:jinit_JObject_0()
   ::initFields_ComparableObject()
   RETURN Self

    
METHOD compareTo_1(l_anyType) CLASS ComparableObject
        IF ( TsUtil_jcls():getInstance_0():hashCode_1( Self ) < TsUtil_jcls():getInstance_0():hashCode_1( l_anyType ) )
            RETURN JR_I32( - ( 1 ) )
        ELSEIF ( TsUtil_jcls():getInstance_0():hashCode_1( Self ) > TsUtil_jcls():getInstance_0():hashCode_1( l_anyType ) )
            RETURN 1
        ENDIF
        RETURN 0



