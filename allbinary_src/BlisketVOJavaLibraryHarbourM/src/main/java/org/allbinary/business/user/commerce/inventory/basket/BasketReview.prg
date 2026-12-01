// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.inventory.basket
#include "hbclass.ch"

CREATE CLASS BasketReview INHERIT JObject
   VAR f_items
   METHOD initFields_BasketReview()
   METHOD jinit_BasketReview_0()
   METHOD isValid_0()
   METHOD addItem_1(l_item)
   METHOD getItems_0()
   METHOD removeItem_1(l_id)
   METHOD adjustItem_2(l_id, l_num)
   METHOD getTotalWeight_0()
   METHOD getNumberOfItems_0()
   METHOD getIds_0()
   METHOD getNumberOf_1(l_id)
   METHOD toXmlNode_1(l_document)
ENDCLASS

CREATE CLASS BasketReview_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasketReview_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasketReview_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasketReview_jstatics
   RETURN Self

METHOD initFields_BasketReview() CLASS BasketReview
   BasketReview_jcls()
    ::f_items := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

    
METHOD jinit_BasketReview_0() CLASS BasketReview
   ::JObject:jinit_JObject_0()
   ::initFields_BasketReview()
   RETURN Self

    
METHOD isValid_0() CLASS BasketReview
        RETURN .T.

    
METHOD addItem_1(l_item) CLASS BasketReview
        Self:f_items:add_1( l_item )
    RETURN NIL

    
METHOD getItems_0() CLASS BasketReview
        RETURN Self:f_items

    
METHOD removeItem_1(l_id) CLASS BasketReview
   LOCAL l_itemArray, l_size, l_index, jvforN72501, l_item
        l_itemArray := Self:f_items:toArray_0()
        l_size := Len( l_itemArray )
        l_index := 0
        jvforN72501 := .T.
        DO WHILE IIF( jvforN72501, ( jvforN72501 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_item := l_itemArray[ l_index + 1 ]
            IF ( l_item:getId_0():compareTo_1( l_id ) == 0 )
                Self:f_items:remove_1( l_item )
            ENDIF
        ENDDO
    RETURN NIL

    
METHOD adjustItem_2(l_id, l_num) CLASS BasketReview
   LOCAL l_itemArray, l_size, l_index, jvforN72873, l_item
        l_itemArray := Self:f_items:toArray_0()
        l_size := Len( l_itemArray )
        l_index := 0
        jvforN72873 := .T.
        DO WHILE IIF( jvforN72873, ( jvforN72873 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_item := l_itemArray[ l_index + 1 ]
            IF ( l_item:getId_0():compareTo_1( l_id ) == 0 )
                l_item:setNumber_1( l_num )
            ENDIF
        ENDDO
    RETURN NIL

    
METHOD getTotalWeight_0() CLASS BasketReview
   LOCAL l_weightFloat, l_itemArray, l_size, l_index, jvforN73286, l_item
        l_weightFloat := 0.0
        l_itemArray := Self:f_items:toArray_0()
        l_size := Len( l_itemArray )
        l_index := 0
        jvforN73286 := .T.
        DO WHILE IIF( jvforN73286, ( jvforN73286 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_item := l_itemArray[ l_index + 1 ]
            l_weightFloat := JR_F32( l_weightFloat + JR_F32( l_item:getWeight_0() ):floatValue_0() )
        ENDDO
        RETURN JR_F32( l_weightFloat ):toString_0()

    
METHOD getNumberOfItems_0() CLASS BasketReview
        RETURN Self:f_items:size_0()

    
METHOD getIds_0() CLASS BasketReview
   LOCAL l_idSet, l_itemArray, l_size, l_index, jvforN73753, l_item
        l_idSet := HashSet():jinit_HashSet_0()
        l_itemArray := Self:f_items:toArray_0()
        l_size := Len( l_itemArray )
        l_index := 0
        jvforN73753 := .T.
        DO WHILE IIF( jvforN73753, ( jvforN73753 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_item := l_itemArray[ l_index + 1 ]
            l_idSet:add_1( l_item:getId_0() )
        ENDDO
        RETURN l_idSet

    
METHOD getNumberOf_1(l_id) CLASS BasketReview
   LOCAL l_itemArray, l_size, l_index, jvforN74084, l_item
        l_itemArray := Self:f_items:toArray_0()
        l_size := Len( l_itemArray )
        l_index := 0
        jvforN74084 := .T.
        DO WHILE IIF( jvforN74084, ( jvforN74084 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_item := l_itemArray[ l_index + 1 ]
            IF ( l_item:getId_0():compareTo_1( l_id ) == 0 )
                RETURN l_item:getNumber_0()
            ENDIF
        ENDDO
        RETURN 0

    
METHOD toXmlNode_1(l_document) CLASS BasketReview
   LOCAL l_node, l_itemArray, l_size, l_index, jvforN74547, l_item
        l_node := l_document:createElement_1( BasketData_jcls():f_BASKET )
        l_itemArray := Self:f_items:toArray_0()
        l_size := Len( l_itemArray )
        l_index := 0
        jvforN74547 := .T.
        DO WHILE IIF( jvforN74547, ( jvforN74547 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_item := l_itemArray[ l_index + 1 ]
            l_node:appendChild_1( ItemView():jinit_ItemView_2( l_item, BasicArrayListD():jinit_BasicArrayListD_0() ):toXmlNode_1( l_document ) )
        ENDDO
        RETURN l_node



