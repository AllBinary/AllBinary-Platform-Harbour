// Generated Code Do Not Modify
// package org.allbinary.logic.io.file
#include "hbclass.ch"

CREATE CLASS AbFileNativeUtil INHERIT JObject
   METHOD initFields_AbFileNativeUtil()
   METHOD jinit_AbFileNativeUtil_0()
ENDCLASS

CREATE CLASS AbFileNativeUtil_jstatics
   METHOD jclinit()
   METHOD get_1(l_file)
ENDCLASS

FUNCTION AbFileNativeUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AbFileNativeUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AbFileNativeUtil_jstatics
   RETURN Self

METHOD initFields_AbFileNativeUtil() CLASS AbFileNativeUtil
   AbFileNativeUtil_jcls()
   RETURN Self

METHOD jinit_AbFileNativeUtil_0() CLASS AbFileNativeUtil
   ::JObject:jinit_JObject_0()
   ::initFields_AbFileNativeUtil()
   RETURN Self

    
METHOD get_1(l_file) CLASS AbFileNativeUtil_jstatics
        RETURN l_file:getFile_0()



