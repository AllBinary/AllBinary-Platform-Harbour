// Generated Code Do Not Modify
// package org.allbinary.logic.io
#include "hbclass.ch"

CREATE CLASS AbFileOutputStream INHERIT OutputStream
   VAR f_fileOutputStream
   METHOD initFields_AbFileOutputStream()
   METHOD jinit_AbFileOutputStream_1(l_fileOutputStream)
   METHOD close_0()
   METHOD getChannel_0()
   METHOD write_1_byteA(l_buffer)
   METHOD write_3(l_buffer, l_offset, l_count)
   METHOD write_1_int(l_b)
   METHOD write_1(a1)
ENDCLASS

CREATE CLASS AbFileOutputStream_jstatics
   METHOD jclinit()
   METHOD createFromAbFile_1(l_file)
   METHOD createFromAbFileAppend_2(l_file, l_append)
   METHOD createFromFilePath_1(l_name)
   METHOD createFromFilePathAppend_2(l_name, l_append)
ENDCLASS

FUNCTION AbFileOutputStream_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AbFileOutputStream_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AbFileOutputStream_jstatics
   RETURN Self

METHOD initFields_AbFileOutputStream() CLASS AbFileOutputStream
   AbFileOutputStream_jcls()
   RETURN Self

    
METHOD createFromAbFile_1(l_file) CLASS AbFileOutputStream_jstatics
        RETURN AbFileOutputStream():jinit_AbFileOutputStream_1( FileOutputStream():jinit_FileOutputStream_1( AbFileNativeUtil_jcls():get_1( l_file ) ) )

    
METHOD createFromAbFileAppend_2(l_file, l_append) CLASS AbFileOutputStream_jstatics
        RETURN AbFileOutputStream():jinit_AbFileOutputStream_1( FileOutputStream():jinit_FileOutputStream_1( l_file:getPath_0() ) )

    
METHOD createFromFilePath_1(l_name) CLASS AbFileOutputStream_jstatics
        RETURN AbFileOutputStream():jinit_AbFileOutputStream_1( FileOutputStream():jinit_FileOutputStream_1( l_name ) )

    
METHOD createFromFilePathAppend_2(l_name, l_append) CLASS AbFileOutputStream_jstatics
        RETURN AbFileOutputStream():jinit_AbFileOutputStream_1( FileOutputStream():jinit_FileOutputStream_1( l_name ) )

    
METHOD jinit_AbFileOutputStream_1(l_fileOutputStream) CLASS AbFileOutputStream
   ::OutputStream:jinit_OutputStream_0()
   ::initFields_AbFileOutputStream()
        Self:f_fileOutputStream := l_fileOutputStream
   RETURN Self

    
METHOD close_0() CLASS AbFileOutputStream
        Self:f_fileOutputStream:close_0()
    RETURN NIL

    
METHOD getChannel_0() CLASS AbFileOutputStream
        RETURN Self:f_fileOutputStream:getChannel_0()

    
METHOD write_1_byteA(l_buffer) CLASS AbFileOutputStream
        Self:f_fileOutputStream:write_1( l_buffer )
    RETURN NIL

    
METHOD write_3(l_buffer, l_offset, l_count) CLASS AbFileOutputStream
        Self:f_fileOutputStream:write_3( l_buffer, l_offset, l_count )
    RETURN NIL

    
METHOD write_1_int(l_b) CLASS AbFileOutputStream
        Self:f_fileOutputStream:write_1( l_b )
    RETURN NIL


METHOD write_1(a1) CLASS AbFileOutputStream
    IF JR_IsInt(a1)
        RETURN ::write_1_int(a1)
    ENDIF
    IF JR_IsArr(a1)
        RETURN ::write_1_byteA(a1)
    ENDIF
    RETURN ::write_1_int(a1)


