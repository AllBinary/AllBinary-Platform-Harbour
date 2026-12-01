// Generated Code Do Not Modify
// package org.allbinary.logic.visual.theme
#include "hbclass.ch"

CREATE CLASS ThemePropertiesView INHERIT JObject
   VAR f_themeInterface
   METHOD initFields_ThemePropertiesView()
   METHOD jifaces()
   METHOD jinit_ThemePropertiesView_1(l_themeInterface)
   METHOD toXmlNode_1(l_document)
ENDCLASS

CREATE CLASS ThemePropertiesView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ThemePropertiesView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ThemePropertiesView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ThemePropertiesView_jstatics
   RETURN Self

METHOD initFields_ThemePropertiesView() CLASS ThemePropertiesView
   ThemePropertiesView_jcls()
   RETURN Self

METHOD jifaces() CLASS ThemePropertiesView
   RETURN " DomNodeInterface " + ::JObject:jifaces()

    
METHOD jinit_ThemePropertiesView_1(l_themeInterface) CLASS ThemePropertiesView
   ::JObject:jinit_JObject_0()
   ::initFields_ThemePropertiesView()
        Self:f_themeInterface := l_themeInterface
   RETURN Self

    
METHOD toXmlNode_1(l_document) CLASS ThemePropertiesView
   LOCAL l_node
        l_node := ModDomHelper_jcls():createNameValueNodes_3( l_document, ThemeData_jcls():getInstance_0():f_NAME, Self:f_themeInterface:toHashMap_0() )
        RETURN l_node



