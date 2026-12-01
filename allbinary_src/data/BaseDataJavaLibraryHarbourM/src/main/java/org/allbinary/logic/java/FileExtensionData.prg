// Generated Code Do Not Modify
// package org.allbinary.logic.java
#include "hbclass.ch"

CREATE CLASS FileExtensionData INHERIT JObject
   VAR f_DOT_JAVA_SOURCE
   VAR f_JAVA_SOURCE
   METHOD initFields_FileExtensionData()
   METHOD jinit_FileExtensionData_0()
ENDCLASS

CREATE CLASS FileExtensionData_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION FileExtensionData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := FileExtensionData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS FileExtensionData_jstatics
    ::f_instance := FileExtensionData():jinit_FileExtensionData_0()
   RETURN Self

METHOD initFields_FileExtensionData() CLASS FileExtensionData
   FileExtensionData_jcls()
    ::f_DOT_JAVA_SOURCE := e".java"
    ::f_JAVA_SOURCE := e"java"
   RETURN Self

    
METHOD getInstance_0() CLASS FileExtensionData_jstatics
        RETURN FileExtensionData_jcls():f_instance

    
METHOD jinit_FileExtensionData_0() CLASS FileExtensionData
   ::JObject:jinit_JObject_0()
   ::initFields_FileExtensionData()
   RETURN Self



