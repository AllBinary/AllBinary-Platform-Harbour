// Generated Code Do Not Modify
// package org.allbinary.logic.io
#include "hbclass.ch"

CREATE CLASS BufferedIOUtil INHERIT JObject
   METHOD initFields_BufferedIOUtil()
   METHOD jinit_BufferedIOUtil_0()
ENDCLASS

CREATE CLASS BufferedIOUtil_jstatics
   METHOD jclinit()
   METHOD copy_2(l_backupFile, l_backupFileBak)
ENDCLASS

FUNCTION BufferedIOUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BufferedIOUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BufferedIOUtil_jstatics
   RETURN Self

METHOD initFields_BufferedIOUtil() CLASS BufferedIOUtil
   BufferedIOUtil_jcls()
   RETURN Self

METHOD jinit_BufferedIOUtil_0() CLASS BufferedIOUtil
   ::JObject:jinit_JObject_0()
   ::initFields_BufferedIOUtil()
   RETURN Self

    
METHOD copy_2(l_backupFile, l_backupFileBak) CLASS BufferedIOUtil_jstatics
   LOCAL l_line, l_tmpOut, l_tmpIn
        l_line := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
        l_tmpOut := BufferedWriter():jinit_BufferedWriter_1( FileWriter():jinit_FileWriter_1( AbFileNativeUtil_jcls():get_1( l_backupFileBak ) ) )
        l_tmpIn := BufferedReader():jinit_BufferedReader_1( FileReader():jinit_FileReader_1( AbFileNativeUtil_jcls():get_1( l_backupFile ) ) )
        DO WHILE l_tmpIn:ready_0()
            l_line := l_tmpIn:readLine_0()
            l_tmpOut:write_3( l_line, 0, l_line:length_0() )
            l_tmpOut:newLine_0()
        ENDDO
        l_tmpOut:flush_0()
    RETURN NIL



