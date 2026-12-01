// Generated Code Do Not Modify
// package org.allbinary.logic.visual.dhtml.html.head.meta
#include "hbclass.ch"

CREATE CLASS HtmlMetaAttributesData INHERIT JObject
   VAR f_NAME_VALUE
   VAR f_HTTP_EQUIV_VALUE
   METHOD initFields_HtmlMetaAttributesData()
   METHOD jinit_HtmlMetaAttributesData_0()
ENDCLASS

CREATE CLASS HtmlMetaAttributesData_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION HtmlMetaAttributesData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HtmlMetaAttributesData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HtmlMetaAttributesData_jstatics
    ::f_instance := HtmlMetaAttributesData():jinit_HtmlMetaAttributesData_0()
   RETURN Self

METHOD initFields_HtmlMetaAttributesData() CLASS HtmlMetaAttributesData
   HtmlMetaAttributesData_jcls()
    ::f_NAME_VALUE := e"name"
    ::f_HTTP_EQUIV_VALUE := e"http-equiv"
   RETURN Self

    
METHOD getInstance_0() CLASS HtmlMetaAttributesData_jstatics
        RETURN HtmlMetaAttributesData_jcls():f_instance

    
METHOD jinit_HtmlMetaAttributesData_0() CLASS HtmlMetaAttributesData
   ::JObject:jinit_JObject_0()
   ::initFields_HtmlMetaAttributesData()
   RETURN Self



