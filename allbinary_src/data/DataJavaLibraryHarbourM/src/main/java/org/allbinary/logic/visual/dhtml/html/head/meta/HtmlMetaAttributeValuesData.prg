// Generated Code Do Not Modify
// package org.allbinary.logic.visual.dhtml.html.head.meta
#include "hbclass.ch"

CREATE CLASS HtmlMetaAttributeValuesData INHERIT JObject
   VAR f_ABSTRACT
   VAR f_DESCRIPTION
   VAR f_KEYWORDS
   MESSAGE initFields_HtmlMetaAttributeValuesData METHOD jm1()
   METHOD jinit_HtmlMetaAttributeValuesData_0()
ENDCLASS

CREATE CLASS HtmlMetaAttributeValuesData_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION HtmlMetaAttributeValuesData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HtmlMetaAttributeValuesData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HtmlMetaAttributeValuesData_jstatics
    ::f_instance := HtmlMetaAttributeValuesData():jinit_HtmlMetaAttributeValuesData_0()
   RETURN Self

METHOD jm1() CLASS HtmlMetaAttributeValuesData
   HtmlMetaAttributeValuesData_jcls()
    ::f_ABSTRACT := e"abstract"
    ::f_DESCRIPTION := e"description"
    ::f_KEYWORDS := e"keywords"
   RETURN Self

    
METHOD getInstance_0() CLASS HtmlMetaAttributeValuesData_jstatics
        RETURN HtmlMetaAttributeValuesData_jcls():f_instance

    
METHOD jinit_HtmlMetaAttributeValuesData_0() CLASS HtmlMetaAttributeValuesData
   ::JObject:jinit_JObject_0()
   ::initFields_HtmlMetaAttributeValuesData()
   RETURN Self



