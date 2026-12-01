// Generated Code Do Not Modify
// package org.allbinary.logic.visual.dhtml.html.head.meta
#include "hbclass.ch"

CREATE CLASS HtmlMetaData INHERIT JObject
   VAR f_NAME
   VAR f_LABEL
   VAR f_VALUE
   METHOD initFields_HtmlMetaData()
   METHOD jinit_HtmlMetaData_0()
ENDCLASS

CREATE CLASS HtmlMetaData_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION HtmlMetaData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HtmlMetaData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HtmlMetaData_jstatics
    ::f_instance := HtmlMetaData():jinit_HtmlMetaData_0()
   RETURN Self

METHOD initFields_HtmlMetaData() CLASS HtmlMetaData
   HtmlMetaData_jcls()
    ::f_NAME := e"HTMLMETA_NAME"
    ::f_LABEL := e"HTMLMETA_LABEL"
    ::f_VALUE := e"meta"
   RETURN Self

    
METHOD jinit_HtmlMetaData_0() CLASS HtmlMetaData
   ::JObject:jinit_JObject_0()
   ::initFields_HtmlMetaData()
   RETURN Self

    
METHOD getInstance_0() CLASS HtmlMetaData_jstatics
        RETURN HtmlMetaData_jcls():f_instance



