// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.template.customizer.widgets.logo
#include "hbclass.ch"

CREATE CLASS LogoData INHERIT JObject
   VAR f_NAME
   VAR f_IMAGEPATH
   VAR f_IMAGEFILENAME
   VAR f_IMAGE
   METHOD initFields_LogoData()
   METHOD jinit_LogoData_0()
ENDCLASS

CREATE CLASS LogoData_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION LogoData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LogoData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LogoData_jstatics
    ::f_instance := LogoData():jinit_LogoData_0()
   RETURN Self

METHOD initFields_LogoData() CLASS LogoData
   LogoData_jcls()
    ::f_NAME := e"LOGO_NAME"
    ::f_IMAGEPATH := e"LOGO_IMAGE_PATH"
    ::f_IMAGEFILENAME := e"LOGO_IMAGE_FILE_NAME"
    ::f_IMAGE := e"LOGO_IMAGE"
   RETURN Self

    
METHOD getInstance_0() CLASS LogoData_jstatics
        RETURN LogoData_jcls():f_instance

    
METHOD jinit_LogoData_0() CLASS LogoData
   ::JObject:jinit_JObject_0()
   ::initFields_LogoData()
   RETURN Self



