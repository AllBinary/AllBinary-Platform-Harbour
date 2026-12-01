// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.inventory.item
#include "hbclass.ch"

CREATE CLASS BasicItemView INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_basicItemData
   VAR f_itemInterface
   VAR f_vector
   METHOD initFields_BasicItemView()
   METHOD jifaces()
   METHOD jinit_BasicItemView_2(l_itemInterface, l_vector)
   METHOD toXmlNode_1(l_document)
   METHOD toXmlDoc_0()
   METHOD view_0()
ENDCLASS

CREATE CLASS BasicItemView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicItemView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicItemView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicItemView_jstatics
   RETURN Self

METHOD initFields_BasicItemView() CLASS BasicItemView
   BasicItemView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_basicItemData := BasicItemData_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS BasicItemView
   RETURN " DomNodeInterface " + ::JObject:jifaces()

    
METHOD jinit_BasicItemView_2(l_itemInterface, l_vector) CLASS BasicItemView
   ::JObject:jinit_JObject_0()
   ::initFields_BasicItemView()
        Self:f_itemInterface := l_itemInterface
        Self:f_vector := l_vector
   RETURN Self

    
METHOD toXmlNode_1(l_document) CLASS BasicItemView
   LOCAL l_hashMap, l_EMPTY_STRING, l_stringUtil, l_keySet, l_node, l_nameArray, l_size2, l_index, jvforN70936, l_name, l_value, l_totalNode, l_size, jvforN71425, l_domNodeInterface, l_customNode
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_PRODUCTSEARCHLOGGING )
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, e"toXmlNode" )
        ENDIF
        l_hashMap := Self:f_itemInterface:toHashMap_0()
        l_EMPTY_STRING := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
        l_hashMap:put_2( Self:f_basicItemData:f_IMAGE, l_EMPTY_STRING )
        l_stringUtil := StringUtil_jcls():getInstance_0()
        l_keySet := l_hashMap:keySet_0()
        l_node := l_document:createElement_1( Self:f_basicItemData:f_ITEM )
        l_nameArray := l_keySet:toArray_0()
        l_size2 := Len( l_nameArray )
        l_index := 0
        jvforN70936 := .T.
        DO WHILE IIF( jvforN70936, ( jvforN70936 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size2 ) )
            l_name := l_nameArray[ l_index + 1 ]
            l_value := l_hashMap:get_1( l_name )
            l_value := l_stringUtil:getNonNull_1( l_value )
            l_node:appendChild_1( ModDomHelper_jcls():createNameValueNodes_3( l_document, l_name, l_value ) )
        ENDDO
        l_totalNode := ModDomHelper_jcls():createNameValueNodes_3( l_document, Self:f_basicItemData:f_TOTAL, Self:f_itemInterface:getTotal_0():toString_0() )
        l_node:appendChild_1( l_totalNode )
        l_size := Self:f_vector:size_0()
        l_index := 0
        jvforN71425 := .T.
        DO WHILE IIF( jvforN71425, ( jvforN71425 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_domNodeInterface := Self:f_vector:get_1( l_index )
            l_customNode := l_domNodeInterface:toXmlNode_1( l_document )
            l_node:appendChild_1( l_customNode )
        ENDDO
        RETURN l_node

    
METHOD toXmlDoc_0() CLASS BasicItemView
        RETURN NIL

    
METHOD view_0() CLASS BasicItemView
        RETURN NIL



