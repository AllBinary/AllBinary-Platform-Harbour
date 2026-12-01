// Generated Code Do Not Modify
// package org.allbinary.globals
#include "hbclass.ch"

CREATE CLASS UrlGlobalsView INHERIT JObject
   METHOD initFields_UrlGlobalsView()
   METHOD jifaces()
   METHOD jinit_UrlGlobalsView_0()
   METHOD toXmlNode_1(l_document)
ENDCLASS

CREATE CLASS UrlGlobalsView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION UrlGlobalsView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UrlGlobalsView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UrlGlobalsView_jstatics
   RETURN Self

METHOD initFields_UrlGlobalsView() CLASS UrlGlobalsView
   UrlGlobalsView_jcls()
   RETURN Self

METHOD jifaces() CLASS UrlGlobalsView
   RETURN " DomNodeInterface " + ::JObject:jifaces()

    
METHOD jinit_UrlGlobalsView_0() CLASS UrlGlobalsView
   ::JObject:jinit_JObject_0()
   ::initFields_UrlGlobalsView()
   RETURN Self

    
METHOD toXmlNode_1(l_document) CLASS UrlGlobalsView
   LOCAL l_hashMap, l_node
        l_hashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_hashMap:put_2( UrlGlobalsData_jcls():f_WEBAPPPATH, JR_GetStatic( "UrlGlobalsView", "f_URLGLOBALS" ):getWebappPath_0() )
        l_node := ModDomHelper_jcls():createNameValueNodes_3( l_document, UrlGlobalsData_jcls():f_NAME, l_hashMap )
        RETURN l_node



