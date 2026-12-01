// Generated Code Do Not Modify
// package org.allbinary.logic.java.number
#include "hbclass.ch"

CREATE CLASS LongUtil INHERIT JObject
   METHOD initFields_LongUtil()
   METHOD jinit_LongUtil_0()
ENDCLASS

CREATE CLASS LongUtil_jstatics
   METHOD jclinit()
   METHOD fillIn_1(l_end)
ENDCLASS

FUNCTION LongUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LongUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LongUtil_jstatics
   RETURN Self

METHOD initFields_LongUtil() CLASS LongUtil
   LongUtil_jcls()
   RETURN Self

    
METHOD jinit_LongUtil_0() CLASS LongUtil
   ::JObject:jinit_JObject_0()
   ::initFields_LongUtil()
   RETURN Self

    
METHOD fillIn_1(l_end) CLASS LongUtil_jstatics
   LOCAL l_frameStringBuffer, l_commonPhoneStrings, l_size, l_index, jvforN66406
        l_frameStringBuffer := StringMaker():jinit_StringMaker_0()
        IF ( l_frameStringBuffer:length_0() < LongData_jcls():f_MAX_LONG_LENGTH )
            l_commonPhoneStrings := CommonPhoneStrings_jcls():getInstance_0()
            l_size := JR_I32( LongData_jcls():f_MAX_LONG_LENGTH - l_frameStringBuffer:length_0() )
            l_index := 0
            jvforN66406 := .T.
            DO WHILE IIF( jvforN66406, ( jvforN66406 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_frameStringBuffer:append_1( l_commonPhoneStrings:f_ZERO )
            ENDDO
        ENDIF
        l_frameStringBuffer:append_1( l_end )
        RETURN l_frameStringBuffer:toString_0()



