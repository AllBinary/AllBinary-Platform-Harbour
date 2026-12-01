// Generated Code Do Not Modify
// package org.allbinary.logic.io.path
#include "hbclass.ch"

CREATE CLASS AbFilePath INHERIT AbPath
   METHOD initFields_AbFilePath()
   METHOD jinit_AbFilePath_1(l_aPath)
ENDCLASS

CREATE CLASS AbFilePath_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AbFilePath_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AbFilePath_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AbFilePath_jstatics
   RETURN Self

METHOD initFields_AbFilePath() CLASS AbFilePath
   AbFilePath_jcls()
   RETURN Self

    
METHOD jinit_AbFilePath_1(l_aPath) CLASS AbFilePath
   LOCAL l_pathData, l_abPathUtil
        ::AbPath:jinit_AbPath_2( StringUtil_jcls():getInstance_0():f_EMPTY_STRING, StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
        ::initFields_AbFilePath()
        l_pathData := AbPathData_jcls():getInstance_0()
        l_abPathUtil := PathUtil_jcls():getInstance_0()
        Self:f_schema := ::getSchema_1( l_aPath )
        ::setName_1( l_pathData:getNameFromPath_1( l_aPath ) )
        ::setPath_1( l_abPathUtil:adjust_1( ::getPathFromPath_1( l_abPathUtil:removeNameFromPath_1( l_aPath ):toString_0() ) ) )
   RETURN Self



