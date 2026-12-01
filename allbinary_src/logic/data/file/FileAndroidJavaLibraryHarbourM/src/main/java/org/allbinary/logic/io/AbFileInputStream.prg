// Generated Code Do Not Modify
// package org.allbinary.logic.io
#include "hbclass.ch"

CREATE CLASS AbFileInputStream INHERIT InputStream
   VAR f_fileInputStream
   METHOD initFields_AbFileInputStream()
   METHOD jinit_AbFileInputStream_1(l_fileInputStream)
   METHOD mark_1(l_readlimit)
   METHOD markSupported_0()
   METHOD reset_0()
   METHOD available_0()
   METHOD close_0()
   METHOD getChannel_0()
   METHOD read_0()
   METHOD read_1(l_b)
   METHOD read_3(l_buffer, l_offset, l_count)
   METHOD skip_1(l_n)
ENDCLASS

CREATE CLASS AbFileInputStream_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AbFileInputStream_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AbFileInputStream_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AbFileInputStream_jstatics
   RETURN Self

METHOD initFields_AbFileInputStream() CLASS AbFileInputStream
   AbFileInputStream_jcls()
   RETURN Self

    
METHOD jinit_AbFileInputStream_1(l_fileInputStream) CLASS AbFileInputStream
   ::InputStream:jinit_InputStream_0()
   ::initFields_AbFileInputStream()
        Self:f_fileInputStream := l_fileInputStream
   RETURN Self

    
METHOD mark_1(l_readlimit) CLASS AbFileInputStream
        Self:f_fileInputStream:mark_1( l_readlimit )
    RETURN NIL

    
METHOD markSupported_0() CLASS AbFileInputStream
        RETURN Self:f_fileInputStream:markSupported_0()

    
METHOD reset_0() CLASS AbFileInputStream
        Self:f_fileInputStream:reset_0()
    RETURN NIL

    
METHOD available_0() CLASS AbFileInputStream
        RETURN Self:f_fileInputStream:available_0()

    
METHOD close_0() CLASS AbFileInputStream
        Self:f_fileInputStream:close_0()
    RETURN NIL

    
METHOD getChannel_0() CLASS AbFileInputStream
        RETURN Self:f_fileInputStream:getChannel_0()

    
METHOD read_0() CLASS AbFileInputStream
        RETURN Self:f_fileInputStream:read_0()

    
METHOD read_1(l_b) CLASS AbFileInputStream
        RETURN Self:f_fileInputStream:read_1( l_b )

    
METHOD read_3(l_buffer, l_offset, l_count) CLASS AbFileInputStream
        RETURN Self:f_fileInputStream:read_3( l_buffer, l_offset, l_count )

    
METHOD skip_1(l_n) CLASS AbFileInputStream
        RETURN Self:f_fileInputStream:skip_1( l_n )



