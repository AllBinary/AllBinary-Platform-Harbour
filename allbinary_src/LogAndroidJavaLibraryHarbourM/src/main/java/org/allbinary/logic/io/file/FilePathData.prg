// Generated Code Do Not Modify
// package org.allbinary.logic.io.file
#include "hbclass.ch"

CREATE CLASS FilePathData INHERIT JObject
   VAR f_SEPARATORCHAR INIT 0
   VAR f_PATH_START
   METHOD initFields_FilePathData()
   METHOD jinit_FilePathData_0()
ENDCLASS

CREATE CLASS FilePathData_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION FilePathData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := FilePathData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS FilePathData_jstatics
    ::f_instance := FilePathData():jinit_FilePathData_0()
   RETURN Self

METHOD initFields_FilePathData() CLASS FilePathData
   FilePathData_jcls()
    ::f_SEPARATORCHAR := JFile_jcls():f_separatorChar
    ::f_PATH_START := JFile_jcls():f_separator
   RETURN Self

    
METHOD getInstance_0() CLASS FilePathData_jstatics
        RETURN FilePathData_jcls():f_instance

    
METHOD jinit_FilePathData_0() CLASS FilePathData
   ::JObject:jinit_JObject_0()
   ::initFields_FilePathData()
        IF ( JR_Eq( JFile_jcls():f_separatorChar, 92 ) )
            Self:f_PATH_START := ( JFile_jcls():f_separator + JFile_jcls():f_separator )
        ENDIF
   RETURN Self



