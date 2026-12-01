// Generated Code Do Not Modify
// package org.allbinary.logic.io
#include "hbclass.ch"

CREATE CLASS BufferedLineReader INHERIT JObject
   VAR f_tmpIn
   METHOD initFields_BufferedLineReader()
   METHOD jinit_BufferedLineReader_1(l_file)
   METHOD readUpToLines_1(l_readAheadIndex)
   METHOD readLine_0()
   METHOD ready_0()
   METHOD getSize_0()
   METHOD getCurrent_0()
ENDCLASS

CREATE CLASS BufferedLineReader_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BufferedLineReader_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BufferedLineReader_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BufferedLineReader_jstatics
   RETURN Self

METHOD initFields_BufferedLineReader() CLASS BufferedLineReader
   BufferedLineReader_jcls()
   RETURN Self

    
METHOD jinit_BufferedLineReader_1(l_file) CLASS BufferedLineReader
   ::JObject:jinit_JObject_0()
   ::initFields_BufferedLineReader()
        Self:f_tmpIn := BufferedReader():jinit_BufferedReader_1( FileReader():jinit_FileReader_1( AbFileNativeUtil_jcls():get_1( l_file ) ) )
   RETURN Self

    
METHOD readUpToLines_1(l_readAheadIndex) CLASS BufferedLineReader
    RETURN NIL

    
METHOD readLine_0() CLASS BufferedLineReader
        RETURN Self:f_tmpIn:readLine_0()

    
METHOD ready_0() CLASS BufferedLineReader
        RETURN Self:f_tmpIn:ready_0()

    
METHOD getSize_0() CLASS BufferedLineReader
        RETURN 0

    
METHOD getCurrent_0() CLASS BufferedLineReader
        RETURN 0



