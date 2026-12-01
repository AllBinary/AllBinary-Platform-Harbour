// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.template.customizer.widgets.title
#include "hbclass.ch"

CREATE CLASS TitleData INHERIT JObject
   VAR f_NAME
   VAR f_TEXT
   VAR f_VIEWNAMEKEY
   VAR f_MAXLEN INIT 0
   METHOD initFields_TitleData()
   METHOD jinit_TitleData_0()
ENDCLASS

CREATE CLASS TitleData_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION TitleData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TitleData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TitleData_jstatics
    ::f_instance := TitleData():jinit_TitleData_0()
   RETURN Self

METHOD initFields_TitleData() CLASS TitleData
   TitleData_jcls()
    ::f_NAME := e"TITLE_NAME"
    ::f_TEXT := e"TITLE_TEXT"
    ::f_VIEWNAMEKEY := e"Title"
    ::f_MAXLEN := 255
   RETURN Self

    
METHOD getInstance_0() CLASS TitleData_jstatics
        RETURN TitleData_jcls():f_instance

    
METHOD jinit_TitleData_0() CLASS TitleData
   ::JObject:jinit_JObject_0()
   ::initFields_TitleData()
   RETURN Self



