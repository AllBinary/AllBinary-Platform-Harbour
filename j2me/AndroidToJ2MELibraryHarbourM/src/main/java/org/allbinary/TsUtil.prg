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
   METHOD getRecord_2(l_anyType, l_recordId)
   METHOD compareTo_2(l_a, l_b)
   METHOD equalIgnoreCase_2(l_a, l_b)
   METHOD equalsNotstring_2(l_anyType, l_object2)
   METHOD getClassClassLoader_1(l_anyType)
   METHOD toNumberFromChar_1(l_value)
   METHOD toNumber_1(l_value)
   METHOD getByteArray_1(l_string)
   METHOD isItemListener_1(l_owner)
   METHOD gc_0()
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

    
METHOD getRecord_2(l_anyType, l_recordId) CLASS TsUtil
   LOCAL l_recordStore, l_data
        l_recordStore := l_anyType
        l_data := NIL
        // synchronized
            l_data := JR_NewArray( l_recordStore:getRecordSize_1( l_recordId ), 0 )
            l_recordStore:getRecord_3( l_recordId, l_data, 0 )
        RETURN IIF( ( Len( l_data ) < 1 ), NullUtil_jcls():getInstance_0():f_NULL_BYTE_ARRAY, l_data )

    
METHOD compareTo_2(l_a, l_b) CLASS TsUtil
        RETURN l_a:compareTo_1( l_b )

    
METHOD equalIgnoreCase_2(l_a, l_b) CLASS TsUtil
        RETURN l_a:equalsIgnoreCase_1( l_b )

    
METHOD equalsNotstring_2(l_anyType, l_object2) CLASS TsUtil
        RETURN l_anyType:equals_1( l_object2 )

    
METHOD getClassClassLoader_1(l_anyType) CLASS TsUtil
        RETURN JR_GetClass( l_anyType ):getClassLoader_0()

    
METHOD toNumberFromChar_1(l_value) CLASS TsUtil
        RETURN l_value

    
METHOD toNumber_1(l_value) CLASS TsUtil
        RETURN l_value

    
METHOD getByteArray_1(l_string) CLASS TsUtil
        RETURN l_string:getBytes_0()

    
METHOD isItemListener_1(l_owner) CLASS TsUtil
        IF JR_InstanceOf( l_owner, "Form" )
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL

    
METHOD gc_0() CLASS TsUtil
        System_jcls():gc_0()
    RETURN NIL



