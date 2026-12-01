// Generated Code Do Not Modify
// package org.allbinary.logic.visual.dhtml.html.head.meta
#include "hbclass.ch"

CREATE CLASS HtmlMetaAttributeDataFactory INHERIT JObject
   VAR f_NAME
   VAR f_HTTP_EQUIV
   VAR f_CONTENT
   MESSAGE initFields_HtmlMetaAttributeDataFactory METHOD jm1()
   MESSAGE jinit_HtmlMetaAttributeDataFactory_0 METHOD jm2()
ENDCLASS

CREATE CLASS HtmlMetaAttributeDataFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION HtmlMetaAttributeDataFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HtmlMetaAttributeDataFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HtmlMetaAttributeDataFactory_jstatics
    ::f_instance := HtmlMetaAttributeDataFactory():jinit_HtmlMetaAttributeDataFactory_0()
   RETURN Self

METHOD jm1() CLASS HtmlMetaAttributeDataFactory
   HtmlMetaAttributeDataFactory_jcls()
    ::f_NAME := HtmlMetaAttributeData():jinit_HtmlMetaAttributeData_2( 0, e"HTMLMETA_ATTRIBUTE_NAME" )
    ::f_HTTP_EQUIV := HtmlMetaAttributeData():jinit_HtmlMetaAttributeData_2( 1, e"HTMLMETA_ATTRIBUTE_HTTPEQUIV" )
    ::f_CONTENT := HtmlMetaAttributeData():jinit_HtmlMetaAttributeData_2( 2, e"HTMLMETA_ATTRIBUTE_CONTENT" )
   RETURN Self

    
METHOD getInstance_0() CLASS HtmlMetaAttributeDataFactory_jstatics
        RETURN HtmlMetaAttributeDataFactory_jcls():f_instance

    
METHOD jm2() CLASS HtmlMetaAttributeDataFactory
   ::JObject:jinit_JObject_0()
   ::initFields_HtmlMetaAttributeDataFactory()
   RETURN Self



