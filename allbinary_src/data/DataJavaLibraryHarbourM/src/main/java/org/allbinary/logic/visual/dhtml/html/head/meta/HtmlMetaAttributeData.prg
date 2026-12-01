// Generated Code Do Not Modify
// package org.allbinary.logic.visual.dhtml.html.head.meta
#include "hbclass.ch"

CREATE CLASS HtmlMetaAttributeData INHERIT JObject
   VAR f_id INIT 0
   VAR f_name
   METHOD initFields_HtmlMetaAttributeData()
   METHOD jinit_HtmlMetaAttributeData_2(l_id, l_value)
   METHOD equals_1(l_htmlMetaAttributeData)
   METHOD toString_0()
ENDCLASS

CREATE CLASS HtmlMetaAttributeData_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HtmlMetaAttributeData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HtmlMetaAttributeData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HtmlMetaAttributeData_jstatics
   RETURN Self

METHOD initFields_HtmlMetaAttributeData() CLASS HtmlMetaAttributeData
   HtmlMetaAttributeData_jcls()
   RETURN Self

    
METHOD jinit_HtmlMetaAttributeData_2(l_id, l_value) CLASS HtmlMetaAttributeData
   ::JObject:jinit_JObject_0()
   ::initFields_HtmlMetaAttributeData()
        Self:f_name := l_value
        Self:f_id := l_id
   RETURN Self

    
METHOD equals_1(l_htmlMetaAttributeData) CLASS HtmlMetaAttributeData
        IF ( JR_Eq( l_htmlMetaAttributeData:f_id, Self:f_id ) )
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL

    
METHOD toString_0() CLASS HtmlMetaAttributeData
        RETURN Self:f_name



