// Generated Code Do Not Modify
// package org.allbinary.logic.io.file
#include "hbclass.ch"

CREATE CLASS FilePathUtil INHERIT JObject
   METHOD initFields_FilePathUtil()
   METHOD jinit_FilePathUtil_0()
ENDCLASS

CREATE CLASS FilePathUtil_jstatics
   METHOD jclinit()
   METHOD adjust_1(l_path)
ENDCLASS

FUNCTION FilePathUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := FilePathUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS FilePathUtil_jstatics
   RETURN Self

METHOD initFields_FilePathUtil() CLASS FilePathUtil
   FilePathUtil_jcls()
   RETURN Self

    
METHOD jinit_FilePathUtil_0() CLASS FilePathUtil
   ::JObject:jinit_JObject_0()
   ::initFields_FilePathUtil()
   RETURN Self

    
METHOD adjust_1(l_path) CLASS FilePathUtil_jstatics
   LOCAL l_abPathData, l_stringValidationUtil, l_filePathData
        l_abPathData := AbPathData_jcls():getInstance_0()
        l_stringValidationUtil := StringValidationUtil_jcls():getInstance_0()
        l_filePathData := FilePathData_jcls():getInstance_0()
        IF l_stringValidationUtil:isEmpty_1( l_path )
            RETURN l_filePathData:f_PATH_START
        ENDIF
        l_path := l_path:replace_2( l_abPathData:f_SEPARATORCHAR, l_filePathData:f_SEPARATORCHAR )
        RETURN l_path



