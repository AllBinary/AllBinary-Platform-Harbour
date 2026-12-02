// Generated Code Do Not Modify
// package org.allbinary.logic.io
#include "hbclass.ch"

CREATE CLASS NullWriter INHERIT Writer
   METHOD initFields_NullWriter()
   METHOD jinit_NullWriter_0()
   METHOD write_1_int(l_c)
   METHOD write_3_charA_int_int(l_cbuf, l_off, l_len)
   METHOD write_1_String(l_str)
   METHOD write_3_String_int_int(l_str, l_off, l_len)
   METHOD flush_0()
   METHOD close_0()
   METHOD write_1_charA(a1)
   METHOD write_1(a1)
   METHOD write_3(a1, a2, a3)
ENDCLASS

CREATE CLASS NullWriter_jstatics
   VAR f_NULL_WRITER
   METHOD jclinit()
ENDCLASS

FUNCTION NullWriter_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NullWriter_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NullWriter_jstatics
    ::f_NULL_WRITER := NullWriter():jinit_NullWriter_0()
   RETURN Self

METHOD initFields_NullWriter() CLASS NullWriter
   NullWriter_jcls()
   RETURN Self

METHOD jinit_NullWriter_0() CLASS NullWriter
   ::Writer:jinit_Writer_0()
   ::initFields_NullWriter()
   RETURN Self

    
METHOD write_1_int(l_c) CLASS NullWriter
    RETURN NIL

    
METHOD write_3_charA_int_int(l_cbuf, l_off, l_len) CLASS NullWriter
    RETURN NIL

    
METHOD write_1_String(l_str) CLASS NullWriter
    RETURN NIL

    
METHOD write_3_String_int_int(l_str, l_off, l_len) CLASS NullWriter
    RETURN NIL

    
METHOD flush_0() CLASS NullWriter
    RETURN NIL

    
METHOD close_0() CLASS NullWriter
    RETURN NIL


METHOD write_1_charA(a1) CLASS NullWriter
    RETURN __objSendMsg( ::Writer, "write_1_charA", a1 )

METHOD write_1(a1) CLASS NullWriter
    IF JR_IsInt(a1)
        RETURN ::write_1_int(a1)
    ENDIF
    IF JR_IsStr(a1)
        RETURN ::write_1_String(a1)
    ENDIF
    IF JR_IsArr(a1)
        RETURN ::write_1_charA(a1)
    ENDIF
    RETURN ::write_1_int(a1)

METHOD write_3(a1, a2, a3) CLASS NullWriter
    IF JR_IsStr(a1) .AND. JR_IsInt(a2) .AND. JR_IsInt(a3)
        RETURN ::write_3_String_int_int(a1, a2, a3)
    ENDIF
    IF JR_IsArr(a1) .AND. JR_IsInt(a2) .AND. JR_IsInt(a3)
        RETURN ::write_3_charA_int_int(a1, a2, a3)
    ENDIF
    RETURN ::write_3_String_int_int(a1, a2, a3)


