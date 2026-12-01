// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.inventory.item
#include "hbclass.ch"

CREATE CLASS ItemView INHERIT JObject
   VAR f_itemInterface
   VAR f_vector
   METHOD initFields_ItemView()
   METHOD jinit_ItemView_2(l_itemInterface, l_vector)
   METHOD toXmlNode_1(l_document)
ENDCLASS

CREATE CLASS ItemView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ItemView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ItemView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ItemView_jstatics
   RETURN Self

METHOD initFields_ItemView() CLASS ItemView
   ItemView_jcls()
   RETURN Self

    
METHOD jinit_ItemView_2(l_itemInterface, l_vector) CLASS ItemView
   ::JObject:jinit_JObject_0()
   ::initFields_ItemView()
        Self:f_itemInterface := l_itemInterface
        Self:f_vector := l_vector
   RETURN Self

    
METHOD toXmlNode_1(l_document) CLASS ItemView
   LOCAL l_hashMap, l_keySet, l_node, l_basicItemView, l_stringUtil, l_nameArray, l_size, l_index, jvforN69591, l_name, l_value, l_shippingAddressNode
        l_hashMap := Self:f_itemInterface:toHashMap_0()
        l_keySet := l_hashMap:keySet_0()
        l_node := l_document:createElement_1( ItemData_jcls():f_ITEM )
        l_basicItemView := BasicItemView():jinit_BasicItemView_2( Self:f_itemInterface, Self:f_vector )
        l_node:appendChild_1( l_basicItemView:toXmlNode_1( l_document ) )
        l_stringUtil := StringUtil_jcls():getInstance_0()
        l_nameArray := l_keySet:toArray_0()
        l_size := Len( l_nameArray )
        l_index := 0
        jvforN69591 := .T.
        DO WHILE IIF( jvforN69591, ( jvforN69591 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_name := l_nameArray[ l_index + 1 ]
            l_value := l_hashMap:get_1( l_name )
            l_value := l_stringUtil:getNonNull_1( l_value )
            l_node:appendChild_1( ModDomHelper_jcls():createNameValueNodes_3( l_document, l_name, l_value ) )
        ENDDO
        l_shippingAddressNode := l_document:createElement_1( StreetAddressData_jcls():f_NAME )
        l_shippingAddressNode:appendChild_1( Self:f_itemInterface:getShippingAddress_0():toXmlNode_1( l_document ) )
        RETURN l_node



