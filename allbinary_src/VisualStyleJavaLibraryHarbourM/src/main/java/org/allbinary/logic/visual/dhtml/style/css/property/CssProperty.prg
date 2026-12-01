// Generated Code Do Not Modify
// package org.allbinary.logic.visual.dhtml.style.css.property
#include "hbclass.ch"

CREATE CLASS CssProperty INHERIT JObject
   VAR f_logUtil
   VAR f_propertyName
   VAR f_cssPropertyValues
   METHOD initFields_CssProperty()
   METHOD jifaces()
   METHOD jinit_CssProperty_1_String(l_name)
   METHOD jinit_CssProperty_1_Node(l_node)
   METHOD getName_0()
   METHOD toHashMap_0()
   METHOD toXmlNode_1(l_document)
   METHOD jinit_CssProperty_1(a1)
ENDCLASS

CREATE CLASS CssProperty_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CssProperty_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CssProperty_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CssProperty_jstatics
   RETURN Self

METHOD initFields_CssProperty() CLASS CssProperty
   CssProperty_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS CssProperty
   RETURN " DomNodeInterface " + ::JObject:jifaces()

    
METHOD jinit_CssProperty_1_String(l_name) CLASS CssProperty
   ::JObject:jinit_JObject_0()
   ::initFields_CssProperty()
        Self:f_propertyName := l_name
        Self:f_cssPropertyValues := CssPropertyValues():jinit_CssPropertyValues_0()
   RETURN Self

    
METHOD jinit_CssProperty_1_Node(l_node) CLASS CssProperty
   LOCAL l_propertyNode, l_propertyValuesNode
   ::JObject:jinit_JObject_0()
   ::initFields_CssProperty()
        l_propertyNode := DomSearchHelper_jcls():getNode_2( DomData_jcls():f_VALUE, l_node:getChildNodes_0() )
        Self:f_propertyName := DomNodeHelper_jcls():getTextNodeValue_1( l_propertyNode )
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_STYLE )
            Self:f_logUtil:putF_3( ( e"Name: " + ::getName_0() ), Self, e"CssProperty()" )
        ENDIF
        l_propertyValuesNode := DomSearchHelper_jcls():getNode_2( CssPropertyData_jcls():getInstance_0():f_VALUES, l_node:getChildNodes_0() )
        Self:f_cssPropertyValues := CssPropertyValues():jinit_CssPropertyValues_1( l_propertyValuesNode )
   RETURN Self

    
METHOD getName_0() CLASS CssProperty
        RETURN Self:f_propertyName

    
METHOD toHashMap_0() CLASS CssProperty
   LOCAL l_hashMap
        l_hashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_hashMap:put_2( CssPropertyData_jcls():getInstance_0():f_NAME, Self:f_propertyName )
        RETURN l_hashMap

    
METHOD toXmlNode_1(l_document) CLASS CssProperty
   LOCAL l_hashMap, l_node
        l_hashMap := ::toHashMap_0()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            Self:f_logUtil:putF_3( ( e"CssView HashMap: " + l_hashMap:toString_0() ), Self, e"toXmlNode()" )
        ENDIF
        l_node := ModDomHelper_jcls():createNameValueNodes_3( l_document, CssPropertyData_jcls():getInstance_0():f_NAME, Self:f_propertyName )
        l_node:appendChild_1( Self:f_cssPropertyValues:toXmlNode_1( l_document ) )
        RETURN l_node


METHOD jinit_CssProperty_1(a1) CLASS CssProperty
    IF JR_IsStr(a1)
        RETURN ::jinit_CssProperty_1_String(a1)
    ENDIF
    IF JR_IsA(a1, "Node")
        RETURN ::jinit_CssProperty_1_Node(a1)
    ENDIF
    RETURN ::jinit_CssProperty_1_String(a1)


