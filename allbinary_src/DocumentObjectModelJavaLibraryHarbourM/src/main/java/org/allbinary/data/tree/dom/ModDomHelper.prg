// Generated Code Do Not Modify
// package org.allbinary.data.tree.dom
#include "hbclass.ch"

CREATE CLASS ModDomHelper INHERIT JObject
   METHOD initFields_ModDomHelper()
   METHOD jinit_ModDomHelper_0()
ENDCLASS

CREATE CLASS ModDomHelper_jstatics
   METHOD jclinit()
   METHOD createTextNode_3(l_document, l_name, l_text)
   METHOD createValueNode_2(l_document, l_text)
   METHOD createNameNode_2(l_document, l_text)
   METHOD createIndexNode_2(l_document, l_index)
   MESSAGE createNameValueNodes_4_Document__39a541c617 METHOD jm1(l_document, l_elementName, l_nameText, l_valueText)
   MESSAGE createNameValueNodes_3_Document__3f38bcb63a METHOD jm2(l_document, l_elementNameAndNameText, l_valueText)
   MESSAGE createNameValueIndexNodes_4_Docu_334cd63a31 METHOD jm3(l_document, l_elementNameAndNameText, l_index, l_valueText)
   MESSAGE createNameValueNodes_3_Document__a578969865 METHOD jm4(l_document, l_rootNode, l_hashMap)
   MESSAGE createNameValueNodes_3_Document_Node_HashMap METHOD jm5(l_document, l_node, l_hashMap)
   MESSAGE createNameValueNodes_4_Document__41644ee20f METHOD jm6(l_document, l_rootNodeName, l_duplicateNodeName, l_valueVector)
   MESSAGE createNameValueIndexNodes_4_Docu_127ab61647 METHOD jm7(l_document, l_rootNodeName, l_duplicateNodeName, l_valueVector)
   MESSAGE createNodeWithValueNodes_3_Docum_de90016cc2 METHOD jm8(l_document, l_rootNode, l_hashMap)
   MESSAGE createNodeWithValueNodes_3_Docum_367fa83a33 METHOD jm9(l_document, l_node, l_hashMap)
   METHOD createNameValueNodes_4(a1, a2, a3, a4)
   METHOD createNameValueNodes_3(a1, a2, a3)
   METHOD createNameValueIndexNodes_4(a1, a2, a3, a4)
   METHOD createNodeWithValueNodes_3(a1, a2, a3)
ENDCLASS

FUNCTION ModDomHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ModDomHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ModDomHelper_jstatics
   RETURN Self

METHOD initFields_ModDomHelper() CLASS ModDomHelper
   ModDomHelper_jcls()
   RETURN Self

    
METHOD jinit_ModDomHelper_0() CLASS ModDomHelper
   ::JObject:jinit_JObject_0()
   ::initFields_ModDomHelper()
   RETURN Self

    
METHOD createTextNode_3(l_document, l_name, l_text) CLASS ModDomHelper_jstatics
   LOCAL l_newValueNode, l_newValueTextNode
        l_newValueNode := l_document:createElement_1( l_name )
        l_newValueTextNode := l_document:createTextNode_1( l_text )
        l_newValueNode:appendChild_1( l_newValueTextNode )
        RETURN l_newValueNode

    
METHOD createValueNode_2(l_document, l_text) CLASS ModDomHelper_jstatics
        RETURN ModDomHelper_jcls():createTextNode_3( l_document, DomData_jcls():f_VALUE, l_text )

    
METHOD createNameNode_2(l_document, l_text) CLASS ModDomHelper_jstatics
        RETURN ModDomHelper_jcls():createTextNode_3( l_document, DomData_jcls():f_NAME, l_text )

    
METHOD createIndexNode_2(l_document, l_index) CLASS ModDomHelper_jstatics
        RETURN ModDomHelper_jcls():createTextNode_3( l_document, DomData_jcls():f_INDEX, l_index:toString_0() )

    
METHOD jm1(l_document, l_elementName, l_nameText, l_valueText) CLASS ModDomHelper_jstatics
   LOCAL l_newNode
        l_newNode := l_document:createElement_1( l_elementName )
        l_newNode:appendChild_1( ModDomHelper_jcls():createNameNode_2( l_document, l_nameText ) )
        l_newNode:appendChild_1( ModDomHelper_jcls():createValueNode_2( l_document, l_valueText ) )
        RETURN l_newNode

    
METHOD jm2(l_document, l_elementNameAndNameText, l_valueText) CLASS ModDomHelper_jstatics
   LOCAL l_newNode
        l_newNode := ModDomHelper_jcls():createNameValueNodes_4( l_document, l_elementNameAndNameText, l_elementNameAndNameText, l_valueText )
        RETURN l_newNode

    
METHOD jm3(l_document, l_elementNameAndNameText, l_index, l_valueText) CLASS ModDomHelper_jstatics
   LOCAL l_newNode
        l_newNode := ModDomHelper_jcls():createNameValueNodes_3( l_document, l_elementNameAndNameText, l_valueText )
        l_newNode:appendChild_1( ModDomHelper_jcls():createIndexNode_2( l_document, l_index ) )
        RETURN l_newNode

    
METHOD jm4(l_document, l_rootNode, l_hashMap) CLASS ModDomHelper_jstatics
   LOCAL l_node
        l_node := l_document:createElement_1( l_rootNode )
        RETURN ModDomHelper_jcls():createNameValueNodes_3( l_document, l_node, l_hashMap )

    
METHOD jm5(l_document, l_node, l_hashMap) CLASS ModDomHelper_jstatics
   LOCAL l_stringUtil, l_keySet, l_keyArray, l_size, l_i, jvforN69613, l_objectKey, l_name, l_anyType, l_value
        l_stringUtil := StringUtil_jcls():getInstance_0()
        l_keySet := l_hashMap:keySet_0()
        l_keyArray := l_keySet:toArray_0()
        l_size := Len( l_keyArray )
        l_i := 0
        jvforN69613 := .T.
        DO WHILE IIF( jvforN69613, ( jvforN69613 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < l_size ) )
            l_objectKey := l_keyArray[ l_i + 1 ]
            l_name := l_objectKey
            l_anyType := l_hashMap:get_1( l_objectKey )
            IF ( l_anyType == NIL )
                l_value := l_stringUtil:f_EMPTY_STRING
                l_node:appendChild_1( ModDomHelper_jcls():createNameValueNodes_3( l_document, l_name, l_value ) )
            ELSEIF JR_InstanceOf( l_anyType, "String" )
                l_value := l_stringUtil:getNonNull_1( l_anyType )
                l_node:appendChild_1( ModDomHelper_jcls():createNameValueNodes_3( l_document, l_name, l_value ) )
            ELSEIF JR_InstanceOf( l_anyType, "HashMap" )
                l_node:appendChild_1( ModDomHelper_jcls():createNameValueNodes_3( l_document, l_name, l_hashMap ) )
            ELSE
                Break( JR_Throwable( Exception():jinit_Exception_1( ( e"HashMap value is the wrong instance and is: " + ClassUtil_jcls():viewAll_2( l_anyType, CommonSeps_jcls():getInstance_0():f_NEW_LINE ) ) ) ) )
            ENDIF
        ENDDO
        RETURN l_node

    
METHOD jm6(l_document, l_rootNodeName, l_duplicateNodeName, l_valueVector) CLASS ModDomHelper_jstatics
   LOCAL l_stringUtil, l_node, l_size, l_i, jvforN70593, l_value
        l_stringUtil := StringUtil_jcls():getInstance_0()
        l_node := l_document:createElement_1( l_rootNodeName )
        l_size := l_valueVector:size_0()
        l_i := 0
        jvforN70593 := .T.
        DO WHILE IIF( jvforN70593, ( jvforN70593 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < l_size ) )
            l_value := l_stringUtil:getNonNull_1( l_valueVector:get_1( l_i ) )
            l_node:appendChild_1( ModDomHelper_jcls():createNameValueNodes_3( l_document, l_duplicateNodeName, l_value ) )
        ENDDO
        RETURN l_node

    
METHOD jm7(l_document, l_rootNodeName, l_duplicateNodeName, l_valueVector) CLASS ModDomHelper_jstatics
   LOCAL l_stringUtil, l_node, l_size, l_index, jvforN71087, l_value
        l_stringUtil := StringUtil_jcls():getInstance_0()
        l_node := l_document:createElement_1( l_rootNodeName )
        l_size := l_valueVector:size_0()
        l_index := 0
        jvforN71087 := .T.
        DO WHILE IIF( jvforN71087, ( jvforN71087 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_value := l_stringUtil:getNonNull_1( l_valueVector:get_1( l_index ) )
            l_node:appendChild_1( ModDomHelper_jcls():createNameValueIndexNodes_4( l_document, l_duplicateNodeName, l_index, l_value ) )
        ENDDO
        RETURN l_node

    
METHOD jm8(l_document, l_rootNode, l_hashMap) CLASS ModDomHelper_jstatics
   LOCAL l_node
        l_node := l_document:createElement_1( l_rootNode )
        RETURN ModDomHelper_jcls():createNodeWithValueNodes_3( l_document, l_node, l_hashMap )

    
METHOD jm9(l_document, l_node, l_hashMap) CLASS ModDomHelper_jstatics
   LOCAL l_stringUtil, l_keySet, l_keyArray, l_size, l_i, jvforN71827, l_name, l_anyType, l_value
        l_stringUtil := StringUtil_jcls():getInstance_0()
        l_keySet := l_hashMap:keySet_0()
        l_keyArray := l_keySet:toArray_0()
        l_size := Len( l_keyArray )
        l_i := 0
        jvforN71827 := .T.
        DO WHILE IIF( jvforN71827, ( jvforN71827 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < l_size ) )
            l_name := l_keyArray[ l_i + 1 ]
            l_anyType := l_hashMap:get_1( l_name )
            l_value := l_stringUtil:getNonNull_1( l_anyType )
            l_node:appendChild_1( ModDomHelper_jcls():createTextNode_3( l_document, l_name, l_value ) )
        ENDDO
        RETURN l_node


METHOD createNameValueNodes_4(a1, a2, a3, a4) CLASS ModDomHelper_jstatics
    IF JR_IsA(a1, "Document") .AND. JR_IsStr(a2) .AND. JR_IsStr(a3) .AND. JR_IsStr(a4)
        RETURN ::createNameValueNodes_4_Document__39a541c617(a1, a2, a3, a4)
    ENDIF
    IF JR_IsA(a1, "Document") .AND. JR_IsStr(a2) .AND. JR_IsStr(a3) .AND. JR_IsA(a4, "BasicArrayList")
        RETURN ::createNameValueNodes_4_Document__41644ee20f(a1, a2, a3, a4)
    ENDIF
    RETURN ::createNameValueNodes_4_Document__39a541c617(a1, a2, a3, a4)

METHOD createNameValueNodes_3(a1, a2, a3) CLASS ModDomHelper_jstatics
    IF JR_IsA(a1, "Document") .AND. JR_IsStr(a2) .AND. JR_IsStr(a3)
        RETURN ::createNameValueNodes_3_Document__3f38bcb63a(a1, a2, a3)
    ENDIF
    IF JR_IsA(a1, "Document") .AND. JR_IsStr(a2) .AND. JR_IsA(a3, "HashMap")
        RETURN ::createNameValueNodes_3_Document__a578969865(a1, a2, a3)
    ENDIF
    IF JR_IsA(a1, "Document") .AND. JR_IsA(a2, "Node") .AND. JR_IsA(a3, "HashMap")
        RETURN ::createNameValueNodes_3_Document_Node_HashMap(a1, a2, a3)
    ENDIF
    RETURN ::createNameValueNodes_3_Document__3f38bcb63a(a1, a2, a3)

METHOD createNameValueIndexNodes_4(a1, a2, a3, a4) CLASS ModDomHelper_jstatics
    IF JR_IsA(a1, "Document") .AND. JR_IsStr(a2) .AND. JR_IsInt(a3) .AND. JR_IsStr(a4)
        RETURN ::createNameValueIndexNodes_4_Docu_334cd63a31(a1, a2, a3, a4)
    ENDIF
    IF JR_IsA(a1, "Document") .AND. JR_IsStr(a2) .AND. JR_IsStr(a3) .AND. JR_IsA(a4, "BasicArrayList")
        RETURN ::createNameValueIndexNodes_4_Docu_127ab61647(a1, a2, a3, a4)
    ENDIF
    RETURN ::createNameValueIndexNodes_4_Docu_334cd63a31(a1, a2, a3, a4)

METHOD createNodeWithValueNodes_3(a1, a2, a3) CLASS ModDomHelper_jstatics
    IF JR_IsA(a1, "Document") .AND. JR_IsStr(a2) .AND. JR_IsA(a3, "HashMap")
        RETURN ::createNodeWithValueNodes_3_Docum_de90016cc2(a1, a2, a3)
    ENDIF
    IF JR_IsA(a1, "Document") .AND. JR_IsA(a2, "Node") .AND. JR_IsA(a3, "HashMap")
        RETURN ::createNodeWithValueNodes_3_Docum_367fa83a33(a1, a2, a3)
    ENDIF
    RETURN ::createNodeWithValueNodes_3_Docum_de90016cc2(a1, a2, a3)


