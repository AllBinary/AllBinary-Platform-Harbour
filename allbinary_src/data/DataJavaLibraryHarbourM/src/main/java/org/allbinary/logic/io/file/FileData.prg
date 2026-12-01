// Generated Code Do Not Modify
// package org.allbinary.logic.io.file
#include "hbclass.ch"

CREATE CLASS FileData INHERIT JObject
   VAR f_NAME
   VAR f_ISFILE
   VAR f_ISDIRECTORY
   VAR f_ISHIDDEN
   VAR f_ISABSOLUTE
   VAR f_ROOT_NAME
   VAR f_PATH
   VAR f_ABSOLUTE_PATH
   VAR f_CANONICAL_PATH
   VAR f_PARENT
   VAR f_MINLEN INIT 0
   VAR f_MAXLEN INIT 0
   VAR f_MAXIMAGEFILESIZE INIT 0
   VAR f_MINIMAGEFILESIZE INIT 0
   VAR f_MAXDOWNLOADABLEFILESIZE INIT 0
   VAR f_MINDOWNLOADABLEFILESIZE INIT 0
   METHOD initFields_FileData()
   METHOD jinit_FileData_0()
ENDCLASS

CREATE CLASS FileData_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION FileData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := FileData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS FileData_jstatics
    ::f_instance := FileData():jinit_FileData_0()
   RETURN Self

METHOD initFields_FileData() CLASS FileData
   FileData_jcls()
    ::f_NAME := e"FILE_NAME"
    ::f_ISFILE := e"FILE_ISFILE"
    ::f_ISDIRECTORY := e"FILE_ISDIRECTORY"
    ::f_ISHIDDEN := e"FILE_ISHIDDEN"
    ::f_ISABSOLUTE := e"FILE_ISABSOLUTE"
    ::f_ROOT_NAME := e"FILE_ROOT_NAME"
    ::f_PATH := e"FILE_PATH"
    ::f_ABSOLUTE_PATH := e"FILE_ABSOLUTE_PATH"
    ::f_CANONICAL_PATH := e"FILE_CANONICAL_PATH"
    ::f_PARENT := e"FILE_PARENT"
    ::f_MINLEN := 1
    ::f_MAXLEN := 120
    ::f_MAXIMAGEFILESIZE := 1048576
    ::f_MINIMAGEFILESIZE := 32
    ::f_MAXDOWNLOADABLEFILESIZE := JR_I32( 1048576 * 20 )
    ::f_MINDOWNLOADABLEFILESIZE := 1
   RETURN Self

    
METHOD getInstance_0() CLASS FileData_jstatics
        RETURN FileData_jcls():f_instance

    
METHOD jinit_FileData_0() CLASS FileData
   ::JObject:jinit_JObject_0()
   ::initFields_FileData()
   RETURN Self



