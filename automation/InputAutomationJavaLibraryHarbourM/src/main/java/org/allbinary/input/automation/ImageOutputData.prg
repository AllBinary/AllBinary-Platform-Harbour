// Generated Code Do Not Modify
// package org.allbinary.input.automation
#include "hbclass.ch"

CREATE CLASS ImageOutputData INHERIT JObject
   METHOD initFields_ImageOutputData()
   METHOD jinit_ImageOutputData_0()
ENDCLASS

CREATE CLASS ImageOutputData_jstatics
   VAR f_SAVE_PATH
   METHOD jclinit()
ENDCLASS

FUNCTION ImageOutputData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageOutputData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageOutputData_jstatics
    ::f_SAVE_PATH := StringMaker():jinit_StringMaker_0():append_1( System_jcls():getProperty_1( e"user.dir" ) ):appendchar_1( FilePathData_jcls():getInstance_0():f_SEPARATORCHAR ):append_1( e"saves" ):appendchar_1( FilePathData_jcls():getInstance_0():f_SEPARATORCHAR ):toString_0()
   RETURN Self

METHOD initFields_ImageOutputData() CLASS ImageOutputData
   ImageOutputData_jcls()
   RETURN Self

    
METHOD jinit_ImageOutputData_0() CLASS ImageOutputData
   ::JObject:jinit_JObject_0()
   ::initFields_ImageOutputData()
   RETURN Self



