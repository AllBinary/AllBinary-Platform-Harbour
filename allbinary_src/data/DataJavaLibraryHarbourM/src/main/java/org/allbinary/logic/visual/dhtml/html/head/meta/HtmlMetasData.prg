// Generated Code Do Not Modify
// package org.allbinary.logic.visual.dhtml.html.head.meta
#include "hbclass.ch"

CREATE CLASS HtmlMetasData INHERIT JObject
   VAR f_NAME
   METHOD initFields_HtmlMetasData()
   METHOD jinit_HtmlMetasData_0()
ENDCLASS

CREATE CLASS HtmlMetasData_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION HtmlMetasData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HtmlMetasData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HtmlMetasData_jstatics
    ::f_instance := HtmlMetasData():jinit_HtmlMetasData_0()
   RETURN Self

METHOD initFields_HtmlMetasData() CLASS HtmlMetasData
   HtmlMetasData_jcls()
    ::f_NAME := e"HTMLMETAS_NAME"
   RETURN Self

    
METHOD jinit_HtmlMetasData_0() CLASS HtmlMetasData
   ::JObject:jinit_JObject_0()
   ::initFields_HtmlMetasData()
   RETURN Self

    
METHOD getInstance_0() CLASS HtmlMetasData_jstatics
        RETURN HtmlMetasData_jcls():f_instance



