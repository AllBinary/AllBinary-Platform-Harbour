// Generated Code Do Not Modify
// package org.allbinary
#include "hbclass.ch"

CREATE CLASS TsUtil INHERIT JObject
   METHOD initFields_TsUtil()
   METHOD jinit_TsUtil_0()
   METHOD longBitsToDouble_1(l_bits)
   METHOD intBitsToFloat_1(l_bits)
   METHOD hashCode_1(l_anyType)
   METHOD waitFor_2(l_any, l_timeoutMillis)
   METHOD compareTo_2(l_a, l_b)
ENDCLASS

CREATE CLASS TsUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION TsUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TsUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TsUtil_jstatics
    ::f_instance := TsUtil():jinit_TsUtil_0()
   RETURN Self

METHOD initFields_TsUtil() CLASS TsUtil
   TsUtil_jcls()
   RETURN Self

METHOD jinit_TsUtil_0() CLASS TsUtil
   ::JObject:jinit_JObject_0()
   ::initFields_TsUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS TsUtil_jstatics
        RETURN TsUtil_jcls():f_instance

    
METHOD longBitsToDouble_1(l_bits) CLASS TsUtil
        RETURN Double_jcls():longBitsToDouble_1( l_bits )

    
METHOD intBitsToFloat_1(l_bits) CLASS TsUtil
        RETURN Float_jcls():intBitsToFloat_1( l_bits )

    
METHOD hashCode_1(l_anyType) CLASS TsUtil
        RETURN l_anyType:hashCode_0()

    
METHOD waitFor_2(l_any, l_timeoutMillis) CLASS TsUtil
   LOCAL l_anyType
        l_anyType := l_any
        l_anyType:wait_1( l_timeoutMillis )
    RETURN NIL

    
METHOD compareTo_2(l_a, l_b) CLASS TsUtil
        RETURN l_a:compareTo_1( l_b )



