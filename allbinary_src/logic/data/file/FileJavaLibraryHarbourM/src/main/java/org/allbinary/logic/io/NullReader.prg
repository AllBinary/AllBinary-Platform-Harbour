// Generated Code Do Not Modify
// package org.allbinary.logic.io
#include "hbclass.ch"

CREATE CLASS NullReader INHERIT Reader
   METHOD initFields_NullReader()
   METHOD jinit_NullReader_0()
   METHOD read_0()
   METHOD read_3(l_cbuf, l_off, l_len)
   METHOD ready_0()
   METHOD skip_1(l_n)
   METHOD close_0()
ENDCLASS

CREATE CLASS NullReader_jstatics
   VAR f_NULL_READER
   METHOD jclinit()
ENDCLASS

FUNCTION NullReader_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NullReader_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NullReader_jstatics
    ::f_NULL_READER := NullReader():jinit_NullReader_0()
   RETURN Self

METHOD initFields_NullReader() CLASS NullReader
   NullReader_jcls()
   RETURN Self

METHOD jinit_NullReader_0() CLASS NullReader
   ::Reader:jinit_Reader_0()
   ::initFields_NullReader()
   RETURN Self

    
METHOD read_0() CLASS NullReader
        RETURN JR_I32( - ( 1 ) )

    
METHOD read_3(l_cbuf, l_off, l_len) CLASS NullReader
        RETURN JR_I32( - ( 1 ) )

    
METHOD ready_0() CLASS NullReader
        RETURN .F.

    
METHOD skip_1(l_n) CLASS NullReader
        RETURN 0

    
METHOD close_0() CLASS NullReader
    RETURN NIL



