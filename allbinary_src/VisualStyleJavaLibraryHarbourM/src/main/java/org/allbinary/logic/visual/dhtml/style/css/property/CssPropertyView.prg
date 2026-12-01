// Generated Code Do Not Modify
// package org.allbinary.logic.visual.dhtml.style.css.property
#include "hbclass.ch"

CREATE CLASS CssPropertyView INHERIT JObject
   VAR f_commonStrings
   VAR f_cssProperty
   METHOD initFields_CssPropertyView()
   METHOD jifaces()
   METHOD jinit_CssPropertyView_1_String(l_name)
   METHOD jinit_CssPropertyView_1_Node(l_node)
   METHOD jinit_CssPropertyView_1_CssProperty(l_cssProperty)
   METHOD getProperty_0()
   METHOD toXmlNode_1(l_document)
   METHOD jinit_CssPropertyView_1(a1)
ENDCLASS

CREATE CLASS CssPropertyView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CssPropertyView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CssPropertyView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CssPropertyView_jstatics
   RETURN Self

METHOD initFields_CssPropertyView() CLASS CssPropertyView
   CssPropertyView_jcls()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS CssPropertyView
   RETURN " DomNodeInterface " + ::JObject:jifaces()

    
METHOD jinit_CssPropertyView_1_String(l_name) CLASS CssPropertyView
   ::JObject:jinit_JObject_0()
   ::initFields_CssPropertyView()
        Self:f_cssProperty := CssProperty():jinit_CssProperty_1( l_name )
   RETURN Self

    
METHOD jinit_CssPropertyView_1_Node(l_node) CLASS CssPropertyView
   ::JObject:jinit_JObject_0()
   ::initFields_CssPropertyView()
        Self:f_cssProperty := CssProperty():jinit_CssProperty_1( l_node )
   RETURN Self

    
METHOD jinit_CssPropertyView_1_CssProperty(l_cssProperty) CLASS CssPropertyView
   ::JObject:jinit_JObject_0()
   ::initFields_CssPropertyView()
        Self:f_cssProperty := l_cssProperty
   RETURN Self

    
METHOD getProperty_0() CLASS CssPropertyView
        RETURN Self:f_cssProperty

    
METHOD toXmlNode_1(l_document) CLASS CssPropertyView
        RETURN Self:f_cssProperty:toXmlNode_1( l_document )


METHOD jinit_CssPropertyView_1(a1) CLASS CssPropertyView
    IF JR_IsStr(a1)
        RETURN ::jinit_CssPropertyView_1_String(a1)
    ENDIF
    IF JR_IsA(a1, "Node")
        RETURN ::jinit_CssPropertyView_1_Node(a1)
    ENDIF
    IF JR_IsA(a1, "CssProperty")
        RETURN ::jinit_CssPropertyView_1_CssProperty(a1)
    ENDIF
    RETURN ::jinit_CssPropertyView_1_String(a1)


