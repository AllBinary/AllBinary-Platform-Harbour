// Generated Code Do Not Modify
// package views.generic.inventory
#include "hbclass.ch"

CREATE CLASS InventorySearchUtil INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_commonPhoneStrings
   VAR f_basicItemData
   METHOD initFields_InventorySearchUtil()
   METHOD jinit_InventorySearchUtil_0()
   METHOD getBasicItemIdColumn_1(l_searchRequest)
   METHOD getNoResults_2(l_viewDocumentInterface, l_inventoryNode)
   METHOD search_3(l_abeClientInformation, l_searchRequest, l_column)
ENDCLASS

CREATE CLASS InventorySearchUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION InventorySearchUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InventorySearchUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InventorySearchUtil_jstatics
    ::f_instance := InventorySearchUtil():jinit_InventorySearchUtil_0()
   RETURN Self

METHOD initFields_InventorySearchUtil() CLASS InventorySearchUtil
   InventorySearchUtil_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_commonPhoneStrings := CommonPhoneStrings_jcls():getInstance_0()
    ::f_basicItemData := BasicItemData_jcls():getInstance_0()
   RETURN Self

METHOD jinit_InventorySearchUtil_0() CLASS InventorySearchUtil
   ::JObject:jinit_JObject_0()
   ::initFields_InventorySearchUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS InventorySearchUtil_jstatics
        RETURN InventorySearchUtil_jcls():f_instance

    
METHOD getBasicItemIdColumn_1(l_searchRequest) CLASS InventorySearchUtil
   LOCAL l_inventoryEntityInterface, l_storeFrontInterface, l_inventorySearchUtil, l_column, l_subStoreVector, l_size, l_index, jvforN78055, l_subStore, l_substoreIdColumn
        l_inventoryEntityInterface := InventoryEntityFactory_jcls():getInstance_0():getInventoryEntityInstance_0()
        l_storeFrontInterface := l_searchRequest:getStoreFront_0()
        l_inventorySearchUtil := InventoryColumnUtil_jcls():getInstance_0()
        l_column := l_inventorySearchUtil:getColumnWhereLike_3( l_inventoryEntityInterface, l_storeFrontInterface:getCategoryPath_0(), ::f_basicItemData:f_ID )
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_PRODUCTSEARCHLOGGING )
            Self:f_logUtil:putF_3( ( e"Number Of Items Found: " + JR_Str( l_column:size_0() ) ), Self, e"search" )
        ENDIF
        l_subStoreVector := l_storeFrontInterface:getSubStores_0()
        l_size := l_subStoreVector:size_0()
        l_index := 0
        jvforN78055 := .T.
        DO WHILE IIF( jvforN78055, ( jvforN78055 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_subStore := l_subStoreVector:get_1( l_index )
            l_substoreIdColumn := l_inventorySearchUtil:getColumnWhereLike_3( l_inventoryEntityInterface, l_subStore, ::f_basicItemData:f_ID )
            l_column:addAllList_1( l_substoreIdColumn )
        ENDDO
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_PRODUCTSEARCHLOGGING )
            Self:f_logUtil:putF_3( ( e"Number Of Items Found Including SubStores: " + JR_Str( l_column:size_0() ) ), Self, e"search" )
        ENDIF
        RETURN l_column

    
METHOD getNoResults_2(l_viewDocumentInterface, l_inventoryNode) CLASS InventorySearchUtil
   LOCAL l_success
        l_inventoryNode:appendChild_1( ModDomHelper_jcls():createNameValueNodes_3( l_viewDocumentInterface:getDoc_0(), SearchData_jcls():f_TOTAL_NUMBER_PAGES, Self:f_commonPhoneStrings:f_ZERO ) )
        l_inventoryNode:appendChild_1( ModDomHelper_jcls():createNameValueNodes_3( l_viewDocumentInterface:getDoc_0(), SearchData_jcls():f_TOTAL_NUMBER_ITEMS, Self:f_commonPhoneStrings:f_ZERO ) )
        l_success := XmlDocumentHelper_jcls():toString_1( l_viewDocumentInterface:getDoc_0() )
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_PRODUCTSEARCHLOGGING )
            Self:f_logUtil:putF_3( ( e"No Results Xml: " + l_success ), Self, e"search" )
        ENDIF
        RETURN l_success

    
METHOD search_3(l_abeClientInformation, l_searchRequest, l_column) CLASS InventorySearchUtil
   LOCAL l_inventoryEntityInterface, l_searchParams, l_startPage, l_endPage, l_pageLength, l_savedPagesInRange, l_columnValueHashMap, l_keyword, jvrv, jvx := "", l_stringBuffer, l_MAXPAGES, l_productListingPages, l_documents, l_inventoryNodes, l_lastPage, l_numberOfResultsOnCurrentPage, l_numberOfResults, l_viewDocumentInterface, l_inventoryNode, l_currentPage, l_size, l_index, jvforN80388, l_product, l_itemInterface, l_keywords, l_itemNode, jvforN82350, l_tempDocument, l_pageIndex, jvforN82665, l_success, l_result, jvcN78953, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_inventoryEntityInterface := InventoryEntityFactory_jcls():getInstance_0():getInventoryEntityInstance_0()
            l_searchParams := l_searchRequest:getParams_0()
            l_startPage := l_searchParams:getStartPageInt_0():intValue_0()
            l_endPage := l_searchParams:getEndPageInt_0():intValue_0()
            l_pageLength := l_searchParams:getLengthInt_0():intValue_0()
            l_savedPagesInRange := 0
            l_columnValueHashMap := l_searchParams:get_0()
            l_keyword := Replace():jinit_Replace_2( e"-", CommonSeps_jcls():getInstance_0():f_SPACE ):all_1( l_columnValueHashMap:get_1( ::f_basicItemData:f_KEYWORDS ) )
            IF StringValidationUtil_jcls():getInstance_0():isEmpty_1( l_keyword )
                jvrv := NIL
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            IF ( l_startPage >= 0 )
                IF ( l_pageLength == 0 )
                    l_pageLength := SearchData_jcls():f_DEFAULT_PAGE_LENGTH
                ENDIF
                l_MAXPAGES := 100
                l_productListingPages := JR_NewArray( l_MAXPAGES, NIL )
                l_documents := JR_NewArray( l_MAXPAGES, NIL )
                l_inventoryNodes := JR_NewArray( l_MAXPAGES, NIL )
                l_keyword := l_keyword:toUpperCase_0()
                l_lastPage := JR_I32( - ( 1 ) )
                l_numberOfResultsOnCurrentPage := 0
                l_numberOfResults := 0
                l_viewDocumentInterface := TransformStoreDocumentFactory_jcls():getInstance_1( l_searchRequest )
                l_inventoryNode := l_viewDocumentInterface:getDoc_0():createElement_1( InventoryData_jcls():f_INVENTORY )
                l_viewDocumentInterface:getBaseNode_0():appendChild_1( l_inventoryNode )
                l_inventoryNode:appendChild_1( ModDomHelper_jcls():createNameValueNodes_3( l_viewDocumentInterface:getDoc_0(), SearchData_jcls():f_PAGE, l_startPage:toString_0() ) )
                IF ( l_searchRequest:getFileBaseName_0() != NIL )
                    l_inventoryNode:appendChild_1( l_searchRequest:getFileBaseNameNode_1( l_viewDocumentInterface:getDoc_0() ) )
                ENDIF
                l_currentPage := JR_I32( - ( 1 ) )
                l_size := l_column:size_0()
                l_index := 0
                jvforN80388 := .T.
                DO WHILE IIF( jvforN80388, ( jvforN80388 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                    l_product := String_jcls():newString_1( l_column:get_1( l_index ) )
                    l_itemInterface := l_inventoryEntityInterface:getItem_1( l_product )
                    l_keywords := l_itemInterface:getKeywords_0()
                    l_keywords := l_keywords:toUpperCase_0()
                    IF ( l_keywords:indexOf_1( l_keyword ) != JR_I32( - ( 1 ) ) )
                        IF ( ( JR_I32( l_currentPage + 1 ) >= l_startPage ) .AND. ( JR_I32( l_currentPage + 1 ) <= l_endPage ) )
                            l_itemNode := BasicItemView():jinit_BasicItemView_2( l_itemInterface, BasicArrayListD():jinit_BasicArrayListD_0() ):toXmlNode_1( l_viewDocumentInterface:getDoc_0() )
                            l_itemNode:appendChild_1( ModDomHelper_jcls():createNameValueNodes_3( l_viewDocumentInterface:getDoc_0(), BasketData_jcls():f_ITEMTOTALINBASKET, Self:f_commonPhoneStrings:f_ONE ) )
                            l_inventoryNode:appendChild_1( l_itemNode:cloneNode_1( .T. ) )
                        ENDIF
                        l_currentPage := JR_I32( (JR_IDiv( (JR_I32( l_numberOfResults + 1 )), l_pageLength )) - 1 )
                        l_numberOfResultsOnCurrentPage++
                        IF ( l_lastPage < l_currentPage )
                            IF ( ( l_currentPage >= l_startPage ) .AND. ( l_currentPage <= l_endPage ) )
                                l_inventoryNode:appendChild_1( ModDomHelper_jcls():createNameValueNodes_3( l_viewDocumentInterface:getDoc_0(), SearchData_jcls():f_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE, l_numberOfResultsOnCurrentPage:toString_0() ) )
                                l_documents[ l_currentPage + 1 ] := l_viewDocumentInterface:getDoc_0()
                                l_inventoryNodes[ l_currentPage + 1 ] := l_inventoryNode
                                l_savedPagesInRange++
                                l_viewDocumentInterface := TransformStoreDocumentFactory_jcls():getInstance_1( l_searchRequest )
                                l_inventoryNode := l_viewDocumentInterface:getDoc_0():createElement_1( InventoryData_jcls():f_INVENTORY )
                                l_viewDocumentInterface:getBaseNode_0():appendChild_1( l_inventoryNode )
                                l_inventoryNode:appendChild_1( ModDomHelper_jcls():createNameValueNodes_3( l_viewDocumentInterface:getDoc_0(), SearchData_jcls():f_PAGE, JR_I32( l_currentPage + 1 ):toString_0() ) )
                                IF ( l_searchRequest:getFileBaseName_0() != NIL )
                                    l_inventoryNode:appendChild_1( l_searchRequest:getFileBaseNameNode_1( l_viewDocumentInterface:getDoc_0() ) )
                                ENDIF
                            ENDIF
                            l_lastPage := l_currentPage
                            l_numberOfResultsOnCurrentPage := 0
                        ENDIF
                        l_numberOfResults++
                        IF ( l_lastPage >= JR_I32( l_MAXPAGES - 1 ) )
                            EXIT
                        ENDIF
                    ENDIF
                ENDDO
                IF ( ( l_numberOfResultsOnCurrentPage > 0 ) .AND. (( ( JR_I32( l_currentPage + 1 ) >= l_startPage ) .AND. ( JR_I32( l_currentPage + 1 ) <= l_endPage ) )) )
                    l_inventoryNode:appendChild_1( ModDomHelper_jcls():createNameValueNodes_3( l_viewDocumentInterface:getDoc_0(), SearchData_jcls():f_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE, JR_I32( l_numberOfResultsOnCurrentPage - 1 ):toString_0() ) )
                    l_documents[ JR_I32( l_lastPage + 1 ) + 1 ] := l_viewDocumentInterface:getDoc_0()
                    l_inventoryNodes[ JR_I32( l_lastPage + 1 ) + 1 ] := l_inventoryNode
                    l_savedPagesInRange++
                ENDIF
                IF ( l_numberOfResultsOnCurrentPage > 0 )
                    l_lastPage++
                ENDIF
                IF ( l_endPage > JR_I32( l_MAXPAGES - 1 ) )
                    l_endPage := JR_I32( l_MAXPAGES - 1 )
                ENDIF
                l_index := l_startPage
                jvforN82350 := .T.
                DO WHILE IIF( jvforN82350, ( jvforN82350 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index <= l_endPage ) )
                    IF ( l_index <= l_lastPage )
                        l_tempDocument := l_documents[ l_index + 1 ]
                        l_inventoryNodes[ l_index + 1 ]:appendChild_1( ModDomHelper_jcls():createNameValueNodes_3( l_tempDocument, SearchData_jcls():f_TOTAL_NUMBER_PAGES, JR_I32( l_lastPage + 1 ):toString_0() ) )
                        l_inventoryNodes[ l_index + 1 ]:appendChild_1( ModDomHelper_jcls():createNameValueNodes_3( l_tempDocument, SearchData_jcls():f_TOTAL_NUMBER_ITEMS, l_numberOfResults:toString_0() ) )
                        l_pageIndex := 0
                        jvforN82665 := .T.
                        DO WHILE IIF( jvforN82665, ( jvforN82665 := .F., .T. ), ( l_pageIndex++, .T. ) ) .AND. ( ( l_pageIndex <= l_lastPage ) )
                            l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
                            l_stringBuffer:append_1( l_searchRequest:getFileBaseName_0() )
                            IF ( l_stringBuffer:length_0() > 0 )
                                IF ( l_pageIndex != 0 )
                                    l_stringBuffer:append_1( Integer_jcls():toString_1( l_pageIndex ) )
                                ENDIF
                                l_inventoryNodes[ l_index + 1 ]:appendChild_1( ModDomHelper_jcls():createNameValueNodes_4( l_tempDocument, SearchData_jcls():f_PAGE_INFO, Integer_jcls():toString_1( l_pageIndex ), l_stringBuffer:toString_0() ) )
                            ELSE
                                l_inventoryNodes[ l_index + 1 ]:appendChild_1( ModDomHelper_jcls():createNameValueNodes_4( l_tempDocument, SearchData_jcls():f_PAGE_INFO, Integer_jcls():toString_1( l_pageIndex ), SearchData_jcls():f_SEARCH ) )
                            ENDIF
                        ENDDO
                        l_success := XmlDocumentHelper_jcls():toString_1( l_tempDocument )
                        l_productListingPages[ l_index + 1 ] := StoreTransformer():jinit_StoreTransformer_2( l_abeClientInformation, TransformInfoHttpSearch():jinit_TransformInfoHttpSearch_1( l_searchRequest ) ):translate_1( l_success )
                    ENDIF
                ENDDO
                IF ( l_savedPagesInRange == 0 )
                    l_result := ::getNoResults_2( l_viewDocumentInterface, l_inventoryNode )
                    l_productListingPages[ 1 ] := StoreTransformer():jinit_StoreTransformer_2( l_abeClientInformation, TransformInfoHttpSearch():jinit_TransformInfoHttpSearch_1( l_searchRequest ) ):translate_1( l_result )
                ENDIF
                jvrv := l_productListingPages
                jvx := "r"
                Break( JR_Esc() )
            ELSE
                jvrv := NIL
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
        RECOVER USING jvcN78953
            IF ValType( jvcN78953 ) != "C"
                jvcN78953 := JR_Caught( jvcN78953 )
                IF JR_InstanceOf( jvcN78953, "Exception" )
                l_e := jvcN78953
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_PRODUCTSEARCHLOGGINGERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, e"search", l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN78953 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



