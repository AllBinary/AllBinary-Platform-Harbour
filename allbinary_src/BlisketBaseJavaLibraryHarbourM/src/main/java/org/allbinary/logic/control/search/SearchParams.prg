// Generated Code Do Not Modify
// package org.allbinary.logic.control.search
#include "hbclass.ch"

CREATE CLASS SearchParams INHERIT JObject
   VAR f_columnsAndSearchValues
   VAR f_order
   VAR f_sortBy
   VAR f_listLength
   VAR f_startPage
   VAR f_endPage
   METHOD initFields_SearchParams()
   METHOD jinit_SearchParams_1(l_request)
   METHOD add_2(l_column, l_value)
   METHOD setOrder_1(l_value)
   METHOD setSortBy_1(l_value)
   METHOD setLength_1(l_value)
   METHOD setStartPage_1(l_value)
   METHOD setEndPage_1(l_value)
   METHOD get_0()
   METHOD getOrder_0()
   METHOD getSortBy_0()
   METHOD getLength_0()
   METHOD getLengthInt_0()
   METHOD getStartPage_0()
   METHOD getEndPage_0()
   METHOD getStartPageInt_0()
   METHOD getEndPageInt_0()
   METHOD getParamsNode_1(l_document)
   METHOD getFieldsNode_1(l_document)
   METHOD getOrderNode_1(l_document)
   METHOD getSortByNode_1(l_document)
   METHOD getLengthNode_1(l_document)
ENDCLASS

CREATE CLASS SearchParams_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SearchParams_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SearchParams_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SearchParams_jstatics
   RETURN Self

METHOD initFields_SearchParams() CLASS SearchParams
   SearchParams_jcls()
   RETURN Self

    
METHOD jinit_SearchParams_1(l_request) CLASS SearchParams
   LOCAL l_page, l_index, l_columnName, l_columnValue
   ::JObject:jinit_JObject_0()
   ::initFields_SearchParams()
        Self:f_columnsAndSearchValues := StdUtil_jcls():getInstance_0():createHashMap_0()
        ::setLength_1( l_request:getParameter_1( SearchData_jcls():f_LENGTH ) )
        ::setOrder_1( l_request:getParameter_1( SearchData_jcls():f_ORDER ) )
        l_page := l_request:getParameter_1( SearchData_jcls():f_PAGE )
        ::setStartPage_1( l_page )
        ::setEndPage_1( l_page )
        ::setSortBy_1( l_request:getParameter_1( SearchData_jcls():f_SORTBY ) )
        l_index := 0
        l_columnName := l_request:getParameter_1( ( SearchData_jcls():f_COLUMNNAME + e"[0]" ) )
        l_columnValue := l_request:getParameter_1( ( SearchData_jcls():f_COLUMNVALUE + e"[0]" ) )
        DO WHILE ( l_columnName != NIL )
            ::add_2( l_columnName, l_columnValue )
            l_index++
            l_columnName := l_request:getParameter_1( ( ( ( SearchData_jcls():f_COLUMNNAME + e"[" ) + JR_Str( l_index ) ) + e"]" ) )
            l_columnValue := l_request:getParameter_1( ( ( ( SearchData_jcls():f_COLUMNVALUE + e"[" ) + JR_Str( l_index ) ) + e"]" ) )
        ENDDO
   RETURN Self

    
METHOD add_2(l_column, l_value) CLASS SearchParams
        Self:f_columnsAndSearchValues:put_2( l_column, l_value )
    RETURN NIL

    
METHOD setOrder_1(l_value) CLASS SearchParams
        Self:f_order := l_value
    RETURN NIL

    
METHOD setSortBy_1(l_value) CLASS SearchParams
        Self:f_sortBy := l_value
    RETURN NIL

    
METHOD setLength_1(l_value) CLASS SearchParams
        Self:f_listLength := l_value
    RETURN NIL

    
METHOD setStartPage_1(l_value) CLASS SearchParams
        Self:f_startPage := l_value
    RETURN NIL

    
METHOD setEndPage_1(l_value) CLASS SearchParams
        Self:f_endPage := l_value
    RETURN NIL

    
METHOD get_0() CLASS SearchParams
        RETURN Self:f_columnsAndSearchValues

    
METHOD getOrder_0() CLASS SearchParams
        RETURN Self:f_order

    
METHOD getSortBy_0() CLASS SearchParams
        RETURN Self:f_sortBy

    
METHOD getLength_0() CLASS SearchParams
        RETURN Self:f_listLength

    
METHOD getLengthInt_0() CLASS SearchParams
        IF ( Self:f_listLength != NIL )
            RETURN Self:f_listLength
        ELSE
            RETURN 0
        ENDIF
    RETURN NIL

    
METHOD getStartPage_0() CLASS SearchParams
        RETURN Self:f_startPage

    
METHOD getEndPage_0() CLASS SearchParams
        RETURN Self:f_endPage

    
METHOD getStartPageInt_0() CLASS SearchParams
        IF ( Self:f_startPage != NIL )
            RETURN Self:f_startPage
        ELSE
            RETURN 0
        ENDIF
    RETURN NIL

    
METHOD getEndPageInt_0() CLASS SearchParams
        IF ( Self:f_endPage != NIL )
            RETURN Self:f_endPage
        ELSE
            RETURN 0
        ENDIF
    RETURN NIL

    
METHOD getParamsNode_1(l_document) CLASS SearchParams
   LOCAL l_paramsNode
        l_paramsNode := ModDomHelper_jcls():createNameValueNodes_3( l_document, SearchData_jcls():f_PARAMS, SearchData_jcls():f_PARAMS )
        l_paramsNode:appendChild_1( ::getFieldsNode_1( l_document ) )
        l_paramsNode:appendChild_1( ::getOrderNode_1( l_document ) )
        l_paramsNode:appendChild_1( ::getSortByNode_1( l_document ) )
        l_paramsNode:appendChild_1( ::getLengthNode_1( l_document ) )
        RETURN l_paramsNode

    
METHOD getFieldsNode_1(l_document) CLASS SearchParams
   LOCAL l_fieldsNode, l_set, l_searchValueArray, l_size, l_index, jvforN70892, l_key, l_searchValue
        l_fieldsNode := ModDomHelper_jcls():createNameValueNodes_3( l_document, SearchData_jcls():f_FIELDS, Self:f_columnsAndSearchValues:size_0():toString_0() )
        l_set := Self:f_columnsAndSearchValues:keySet_0()
        l_searchValueArray := l_set:toArray_0()
        l_size := Len( l_searchValueArray )
        l_index := 0
        jvforN70892 := .T.
        DO WHILE IIF( jvforN70892, ( jvforN70892 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_key := l_searchValueArray[ l_index + 1 ]
            l_searchValue := Self:f_columnsAndSearchValues:get_1( l_key )
            l_fieldsNode:appendChild_1( ModDomHelper_jcls():createNameValueNodes_4( l_document, SearchData_jcls():f_FIELD, l_key, ToDomHelper_jcls():convertNull_1( l_searchValue ) ) )
        ENDDO
        RETURN l_fieldsNode

    
METHOD getOrderNode_1(l_document) CLASS SearchParams
        RETURN ModDomHelper_jcls():createNameValueNodes_3( l_document, SearchData_jcls():f_ORDER, ToDomHelper_jcls():convertNull_1( ::getOrder_0() ) )

    
METHOD getSortByNode_1(l_document) CLASS SearchParams
        RETURN ModDomHelper_jcls():createNameValueNodes_3( l_document, SearchData_jcls():f_SORTBY, ToDomHelper_jcls():convertNull_1( ::getSortBy_0() ) )

    
METHOD getLengthNode_1(l_document) CLASS SearchParams
        RETURN ModDomHelper_jcls():createNameValueNodes_3( l_document, SearchData_jcls():f_LENGTH, ToDomHelper_jcls():convertNull_1( ::getLength_0() ) )



