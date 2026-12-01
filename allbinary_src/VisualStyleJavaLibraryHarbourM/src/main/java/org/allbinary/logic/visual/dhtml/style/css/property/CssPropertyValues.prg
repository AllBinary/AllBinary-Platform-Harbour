// Generated Code Do Not Modify
// package org.allbinary.logic.visual.dhtml.style.css.property
#include "hbclass.ch"

CREATE CLASS CssPropertyValues INHERIT JObject
   VAR f_logUtil
   VAR f_propertyValueVector
   METHOD initFields_CssPropertyValues()
   METHOD jifaces()
   METHOD jinit_CssPropertyValues_0()
   METHOD jinit_CssPropertyValues_1(l_node)
   METHOD toHashMap_0()
   METHOD toXmlNode_1(l_document)
ENDCLASS

CREATE CLASS CssPropertyValues_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CssPropertyValues_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CssPropertyValues_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CssPropertyValues_jstatics
   RETURN Self

METHOD initFields_CssPropertyValues() CLASS CssPropertyValues
   CssPropertyValues_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS CssPropertyValues
   RETURN " DomNodeInterface " + ::JObject:jifaces()

    
METHOD jinit_CssPropertyValues_0() CLASS CssPropertyValues
   ::JObject:jinit_JObject_0()
   ::initFields_CssPropertyValues()
        Self:f_propertyValueVector := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

    
METHOD jinit_CssPropertyValues_1(l_node) CLASS CssPropertyValues
   LOCAL l_indexPropertyValueHashMap, l_cssPropertyNodeVector, l_size, l_index, jvforN70634, l_cssPropertyValueNode, l_valueNode, l_propertyValue, l_indexNode, l_indexValue, l_size2, jvforN71243, l_indexInt
   ::JObject:jinit_JObject_0()
   ::initFields_CssPropertyValues()
        l_indexPropertyValueHashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        Self:f_propertyValueVector := BasicArrayListD():jinit_BasicArrayListD_0()
        l_cssPropertyNodeVector := DomSearchHelper_jcls():getAllNodes_2( CssPropertyValueData_jcls():getInstance_0():f_NAME, l_node:getChildNodes_0() )
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_STYLE )
            Self:f_logUtil:putF_3( ( e"Number Of Properties: " + JR_Str( l_cssPropertyNodeVector:size_0() ) ), Self, e"CssProperties()" )
        ENDIF
        l_size := l_cssPropertyNodeVector:size_0()
        l_index := 0
        jvforN70634 := .T.
        DO WHILE IIF( jvforN70634, ( jvforN70634 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_cssPropertyValueNode := l_cssPropertyNodeVector:get_1( l_index )
            l_valueNode := DomSearchHelper_jcls():getNode_2( DomData_jcls():f_VALUE, l_cssPropertyValueNode:getChildNodes_0() )
            l_propertyValue := DomNodeHelper_jcls():getTextNodeValue_1( l_valueNode )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_STYLE )
                Self:f_logUtil:putF_3( ( e"Property Value: " + l_propertyValue ), Self, e"CssProperties()" )
            ENDIF
            l_indexNode := DomSearchHelper_jcls():getNode_2( DomData_jcls():f_INDEX, l_cssPropertyValueNode:getChildNodes_0() )
            l_indexValue := DomNodeHelper_jcls():getTextNodeValue_1( l_indexNode )
            l_indexPropertyValueHashMap:put_2( l_indexValue, l_propertyValue )
        ENDDO
        l_size2 := l_indexPropertyValueHashMap:keySet_0():size_0()
        l_index := 0
        jvforN71243 := .T.
        DO WHILE IIF( jvforN71243, ( jvforN71243 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size2 ) )
            l_indexInt := l_index
            l_propertyValue := l_indexPropertyValueHashMap:get_1( l_indexInt:toString_0() )
            Self:f_propertyValueVector:add_1( l_propertyValue )
        ENDDO
   RETURN Self

    
METHOD toHashMap_0() CLASS CssPropertyValues
   LOCAL l_commonSeps, l_cssPropertyValueData, l_hashMap, l_stringBuffer, l_size, l_index, jvforN71782, l_value
        l_commonSeps := CommonSeps_jcls():getInstance_0()
        l_cssPropertyValueData := CssPropertyValueData_jcls():getInstance_0()
        l_hashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_size := Self:f_propertyValueVector:size_0()
        l_index := 0
        jvforN71782 := .T.
        DO WHILE IIF( jvforN71782, ( jvforN71782 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_value := Self:f_propertyValueVector:get_1( l_index )
            l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
            l_stringBuffer:append_1( l_cssPropertyValueData:f_NAME )
            l_stringBuffer:append_1( l_commonSeps:f_BRACKET_OPEN )
            l_stringBuffer:appendint_1( l_index )
            l_stringBuffer:append_1( l_commonSeps:f_BRACKET_CLOSE )
            l_hashMap:put_2( l_stringBuffer:toString_0(), l_value )
            l_index++
        ENDDO
        RETURN l_hashMap

    
METHOD toXmlNode_1(l_document) CLASS CssPropertyValues
   LOCAL l_hashMap
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            l_hashMap := ::toHashMap_0()
            Self:f_logUtil:putF_3( ( e"CssPropertyValues HashMap: " + l_hashMap:toString_0() ), Self, e"toXmlNode()" )
        ENDIF
        RETURN ModDomHelper_jcls():createNameValueIndexNodes_4( l_document, CssPropertyData_jcls():getInstance_0():f_VALUES, CssPropertyValueData_jcls():getInstance_0():f_NAME, Self:f_propertyValueVector )



