// Generated Code Do Not Modify
// package org.allbinary.logic.io
#include "hbclass.ch"

CREATE CLASS NullOutputStream INHERIT OutputStream
   METHOD initFields_NullOutputStream()
   METHOD jinit_NullOutputStream_0()
   METHOD write_1_int(l_b)
   METHOD write_3(l_b, l_off, l_len)
   METHOD close_0()
   METHOD write_1_byteA(a1)
   METHOD write_1(a1)
ENDCLASS

CREATE CLASS NullOutputStream_jstatics
   VAR f_NULL_OUTPUT_STREAM
   METHOD jclinit()
ENDCLASS

FUNCTION NullOutputStream_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NullOutputStream_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NullOutputStream_jstatics
    ::f_NULL_OUTPUT_STREAM := NullOutputStream():jinit_NullOutputStream_0()
   RETURN Self

METHOD initFields_NullOutputStream() CLASS NullOutputStream
   NullOutputStream_jcls()
   RETURN Self

METHOD jinit_NullOutputStream_0() CLASS NullOutputStream
   ::OutputStream:jinit_OutputStream_0()
   ::initFields_NullOutputStream()
   RETURN Self

    
METHOD write_1_int(l_b) CLASS NullOutputStream
    RETURN NIL

    
METHOD write_3(l_b, l_off, l_len) CLASS NullOutputStream
    RETURN NIL

    
METHOD close_0() CLASS NullOutputStream
    RETURN NIL


METHOD write_1_byteA(a1) CLASS NullOutputStream
    RETURN __objSendMsg( ::OutputStream, "write_1_byteA", a1 )

METHOD write_1(a1) CLASS NullOutputStream
    IF JR_IsInt(a1)
        RETURN ::write_1_int(a1)
    ENDIF
    IF JR_IsArr(a1)
        RETURN ::write_1_byteA(a1)
    ENDIF
    RETURN ::write_1_int(a1)


