// Generated Code Do Not Modify
// package org.allbinary.data.tables.user.commerce.inventory.order
#include "hbclass.ch"

CREATE CLASS OrderItemsEntity INHERIT AbSqlBean
   VAR f_logUtil
   VAR f_basicItemData
   VAR f_tableName
   METHOD initFields_OrderItemsEntity()
   METHOD jifaces()
   METHOD jinit_OrderItemsEntity_0()
   METHOD insert_2(l_userName, l_order)
   METHOD setStatus_3(l_orderId, l_groupId, l_status)
   METHOD isEverythingShipped_1(l_orderId)
   METHOD getBasketReview_1(l_orderId)
   METHOD createTableStatement_0()
   METHOD createTable_0()
   METHOD dropTable_0()
   METHOD insert_1(l_values)
ENDCLASS

CREATE CLASS OrderItemsEntity_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION OrderItemsEntity_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OrderItemsEntity_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OrderItemsEntity_jstatics
   RETURN Self

METHOD initFields_OrderItemsEntity() CLASS OrderItemsEntity
   OrderItemsEntity_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_basicItemData := BasicItemData_jcls():getInstance_0()
    ::f_tableName := e"orderitems"
   RETURN Self

METHOD jifaces() CLASS OrderItemsEntity
   RETURN " OrderItemsEntityInterface " + ::AbSqlBean:jifaces()

    
METHOD jinit_OrderItemsEntity_0() CLASS OrderItemsEntity
        ::AbSqlBean:jinit_AbSqlBean_1( HistoryDbInitInfo():jinit_HistoryDbInitInfo_0() )
        ::initFields_OrderItemsEntity()
        ::setTableName_1( Self:f_tableName )
   RETURN Self

    
METHOD insert_2(l_userName, l_order) CLASS OrderItemsEntity
   LOCAL l_vector, l_basket, l_items, l_ZERO_STRING, l_EMPTY_STRING, l_inventoryEntity, l_itemsArray, l_itemsSize, l_i, jvforN79459, l_item, l_itemInterface, jvcN79107, l_e
        l_vector := BasicArrayListD():jinit_BasicArrayListD_0()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_basket := l_order:getBasket_0()
            l_items := l_basket:getIds_0()
            l_ZERO_STRING := TableDataFactory_jcls():getInstance_0():f_ZERO_STRING
            l_EMPTY_STRING := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
            l_inventoryEntity := InventoryEntityFactory_jcls():getInstance_0():getInventoryEntityInstance_0()
            l_itemsArray := l_items:toArray_0()
            l_itemsSize := Len( l_itemsArray )
            l_i := 0
            jvforN79459 := .T.
            DO WHILE IIF( jvforN79459, ( jvforN79459 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < l_itemsSize ) )
                l_item := l_itemsArray[ l_i + 1 ]
                l_itemInterface := l_inventoryEntity:getItem_1( l_item )
                l_vector := BasicArrayListD():jinit_BasicArrayListD_0()
                l_vector:add_1( OrderItemIdGenerator():jinit_OrderItemIdGenerator_0():getNext_0() )
                l_vector:add_1( l_order:getId_0() )
                l_vector:add_1( TableDataFactory_jcls():getInstance_0():f_INTEGER_MAX_VALUE_STRING )
                l_vector:add_1( l_userName )
                l_vector:add_1( l_order:getStoreName_0() )
                l_vector:add_1( l_itemInterface:getId_0() )
                l_vector:add_1( l_basket:getNumberOf_1( l_item ):toString_0() )
                l_vector:add_1( l_itemInterface:getNewOrUsed_0() )
                l_vector:add_1( l_itemInterface:getSummary_0() )
                l_vector:add_1( l_itemInterface:getDistributor_0() )
                l_vector:add_1( l_itemInterface:getIdUsedByDistributor_0() )
                l_vector:add_1( l_itemInterface:getProducedBy_0() )
                l_vector:add_1( l_itemInterface:getProductionDate_0() )
                l_vector:add_1( l_itemInterface:getStartProductionDate_0() )
                l_vector:add_1( l_itemInterface:getDescription_0() )
                l_vector:add_1( l_itemInterface:getKeywords_0() )
                l_vector:add_1( l_itemInterface:getCategory_0() )
                l_vector:add_1( l_itemInterface:getType_0() )
                l_vector:add_1( l_itemInterface:getSmallImage_0() )
                l_vector:add_1( l_itemInterface:getMediumImage_0() )
                l_vector:add_1( l_itemInterface:getLargeImage_0() )
                l_vector:add_1( l_itemInterface:getWeight_0() )
                l_vector:add_1( l_itemInterface:getPrice_0():toString_0() )
                l_vector:add_1( l_itemInterface:getComment_0() )
                l_vector:add_1( l_itemInterface:getCustoms_0() )
                l_vector:add_1( l_itemInterface:getDownloads_0() )
                l_vector:add_1( l_EMPTY_STRING )
                l_vector:add_1( l_EMPTY_STRING )
                l_vector:add_1( l_EMPTY_STRING )
                l_vector:add_1( l_EMPTY_STRING )
                l_vector:add_1( l_EMPTY_STRING )
                l_vector:add_1( l_EMPTY_STRING )
                l_vector:add_1( l_EMPTY_STRING )
                l_vector:add_1( l_EMPTY_STRING )
                l_vector:add_1( l_EMPTY_STRING )
                l_vector:add_1( l_EMPTY_STRING )
                l_vector:add_1( l_EMPTY_STRING )
                l_vector:add_1( l_EMPTY_STRING )
                l_vector:add_1( l_EMPTY_STRING )
                l_vector:add_1( l_ZERO_STRING )
                l_vector:add_1( l_ZERO_STRING )
                l_vector:add_1( l_ZERO_STRING )
                l_vector:add_1( l_ZERO_STRING )
                ::insert_1( l_vector )
            ENDDO
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:putF_3( ( e"Command Success Added: " + JR_Str( l_items:size_0() ) ), Self, ::f_INSERT )
            ENDIF
        RECOVER USING jvcN79107
            IF ValType( jvcN79107 ) != "C"
                jvcN79107 := JR_Caught( jvcN79107 )
                IF JR_InstanceOf( jvcN79107, "Exception" )
                l_e := jvcN79107
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( ( e"Command Failed: " + l_vector:toString_0() ), Self, ::f_INSERT, l_e )
            ENDIF
                ELSE
                    Break( jvcN79107 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD setStatus_3(l_orderId, l_groupId, l_status) CLASS OrderItemsEntity
   LOCAL l_whereHashMap, l_updateHashMap, jvcN81634, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_whereHashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
            l_updateHashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
            l_whereHashMap:put_2( OrderData_jcls():f_ID, l_orderId )
            l_whereHashMap:put_2( ShippingMethodData_jcls():f_GROUP, l_groupId )
            l_updateHashMap:put_2( OrderHistoryData_jcls():f_STATUS, l_status )
            ::AbSqlBean:updateWhere_2( l_whereHashMap, l_updateHashMap )
        RECOVER USING jvcN81634
            IF ValType( jvcN81634 ) != "C"
                jvcN81634 := JR_Caught( jvcN81634 )
                IF JR_InstanceOf( jvcN81634, "Exception" )
                l_e := jvcN81634
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, e"setStatus", l_e )
            ENDIF
                ELSE
                    Break( jvcN81634 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD isEverythingShipped_1(l_orderId) CLASS OrderItemsEntity
   LOCAL l_itemStatusVector, l_size, l_index, jvforN82301, l_status, jvrv, jvx := "", jvcN82159, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_itemStatusVector := ::AbSqlBean:getColumnWhere_3( OrderHistoryData_jcls():f_STATUS, OrderData_jcls():f_ID, l_orderId )
            l_size := l_itemStatusVector:size_0()
            l_index := 0
            jvforN82301 := .T.
            DO WHILE IIF( jvforN82301, ( jvforN82301 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_status := l_itemStatusVector:get_1( l_index )
                IF ( l_status:compareTo_1( OrderHistoryData_jcls():f_SHIPPED ) != 0 )
                    jvrv := .F.
                    jvx := "r"
                    EXIT
                ENDIF
            ENDDO
            IF jvx == "r"
                Break( JR_Esc() )
            ENDIF
            jvrv := .T.
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN82159
            IF ValType( jvcN82159 ) != "C"
                jvcN82159 := JR_Caught( jvcN82159 )
                IF JR_InstanceOf( jvcN82159, "Exception" )
                l_e := jvcN82159
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, e"isEverythingShipped", l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN82159 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD getBasketReview_1(l_orderId) CLASS OrderItemsEntity
   LOCAL l_basketReview, l_keyValues, l_items, l_entryData, l_EMPTY_STRING, l_itemsArray, l_itemsSize, l_i, jvforN83173, l_itemHashMap, l_item, jvrv, jvx := "", jvcN82723, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_basketReview := BasketReview():jinit_BasketReview_0()
            l_keyValues := StdUtil_jcls():getInstance_0():createHashMap_0()
            l_keyValues:put_2( OrderData_jcls():f_ID, l_orderId )
            l_items := ::AbSqlBean:getRows_1( l_keyValues )
            l_entryData := EntryData_jcls():getInstance_0()
            IF ( ( l_items != NIL ) .AND. ( l_items:size_0() > 0 ) )
                l_EMPTY_STRING := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
                l_itemsArray := l_items:toArray_0()
                l_itemsSize := Len( l_itemsArray )
                l_i := 0
                jvforN83173 := .T.
                DO WHILE IIF( jvforN83173, ( jvforN83173 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < l_itemsSize ) )
                    l_itemHashMap := l_itemsArray[ l_i + 1 ]
                    l_itemHashMap:put_2( ::f_basicItemData:f_INBASKETS, l_EMPTY_STRING )
                    l_itemHashMap:put_2( l_entryData:f_ENABLE, l_EMPTY_STRING )
                    l_itemHashMap:put_2( l_entryData:f_TIMECREATED, l_EMPTY_STRING )
                    l_itemHashMap:put_2( l_entryData:f_LASTMODIFIED, l_EMPTY_STRING )
                    l_itemHashMap:put_2( ::f_basicItemData:f_GROUPS, l_EMPTY_STRING )
                    l_itemHashMap:put_2( ::f_basicItemData:f_OPTIONS, l_EMPTY_STRING )
                    l_itemHashMap:put_2( ::f_basicItemData:f_PERMISSIONS, l_EMPTY_STRING )
                    l_itemHashMap:put_2( ::f_basicItemData:f_SPECIALS, l_EMPTY_STRING )
                    l_item := Item():jinit_Item_1( l_itemHashMap )
                    l_basketReview:addItem_1( l_item )
                ENDDO
                jvrv := l_basketReview
                jvx := "r"
                Break( JR_Esc() )
            ELSE
                jvrv := NIL
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
        RECOVER USING jvcN82723
            IF ValType( jvcN82723 ) != "C"
                jvcN82723 := JR_Caught( jvcN82723 )
                IF JR_InstanceOf( jvcN82723, "Exception" )
                l_e := jvcN82723
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, e"getBasketReview", l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN82723 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD createTableStatement_0() CLASS OrderItemsEntity
   LOCAL l_entryData, l_stringBuffer
        l_entryData := EntryData_jcls():getInstance_0()
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( e"CREATE TABLE " )
        l_stringBuffer:append_1( Self:f_tableName )
        l_stringBuffer:append_1( e" (" )
        l_stringBuffer:append_1( l_entryData:f_ID )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL )
        l_stringBuffer:append_1( OrderData_jcls():f_ID )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL )
        l_stringBuffer:append_1( ShippingMethodData_jcls():f_GROUP )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL )
        l_stringBuffer:append_1( UserData_jcls():f_USERNAME )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( StoreFrontData_jcls():getInstance_0():f_NAME )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( ::f_basicItemData:f_ID )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( ::f_basicItemData:f_NUMBER )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( ::f_basicItemData:f_NEWORUSED )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( ::f_basicItemData:f_SUMMARY )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( ::f_basicItemData:f_DISTRIBUTOR )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( ::f_basicItemData:f_IDUSEDBYDISTRIBUTOR )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( ::f_basicItemData:f_PRODUCEDBY )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( ::f_basicItemData:f_PRODUCTIONDATE )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( ::f_basicItemData:f_STARTPRODUCTIONDATE )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( ::f_basicItemData:f_DESCRIPTION )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_BLOB_NOT_NULL )
        l_stringBuffer:append_1( ::f_basicItemData:f_KEYWORDS )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( ::f_basicItemData:f_CATEGORY )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( ::f_basicItemData:f_TYPE )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( ::f_basicItemData:f_SMALLIMAGE )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( ::f_basicItemData:f_MEDIUMIMAGE )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( ::f_basicItemData:f_LARGEIMAGE )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( ::f_basicItemData:f_WEIGHT )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( ::f_basicItemData:f_PRICE )
        l_stringBuffer:append_1( e" VARCHAR(20) NOT NULL," )
        l_stringBuffer:append_1( ::f_basicItemData:f_COMMENT )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_BLOB_NOT_NULL )
        l_stringBuffer:append_1( ::f_basicItemData:f_CUSTOMS )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL )
        l_stringBuffer:append_1( ::f_basicItemData:f_DOWNLOADS )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL )
        l_stringBuffer:append_1( ShippingMethodData_jcls():f_COST )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( OrderHistoryData_jcls():f_TAX )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( ShippingAddressData_jcls():f_NAME )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( ShippingAddressData_jcls():f_STREET )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( ShippingAddressData_jcls():f_CITY )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( ShippingAddressData_jcls():f_STATE )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( ShippingAddressData_jcls():f_CODE )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( ShippingAddressData_jcls():f_COUNTRY )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( ShippingMethodData_jcls():f_NAME )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( l_entryData:f_SPECIAL )
        l_stringBuffer:append_1( e" VARCHAR(255) ," )
        l_stringBuffer:append_1( OrderHistoryData_jcls():f_STATUS )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( OrderHistoryData_jcls():f_CANCELINFO )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( OrderHistoryData_jcls():f_CANCELTYPE )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( OrderHistoryData_jcls():f_SHIPPEDDATE )
        l_stringBuffer:append_1( e" BIGINT(19) UNSIGNED ," )
        l_stringBuffer:append_1( OrderHistoryData_jcls():f_ORDERDATE )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL )
        l_stringBuffer:append_1( OrderHistoryData_jcls():f_TRANSDATE )
        l_stringBuffer:append_1( e" BIGINT(19) UNSIGNED ," )
        l_stringBuffer:append_1( OrderHistoryData_jcls():f_CANCELDATE )
        l_stringBuffer:append_1( e" BIGINT(19) UNSIGNED ," )
        l_stringBuffer:append_1( e"PRIMARY KEY(" )
        l_stringBuffer:append_1( l_entryData:f_ID )
        l_stringBuffer:append_1( e") )" )
        RETURN l_stringBuffer:toString_0()

    
METHOD createTable_0() CLASS OrderItemsEntity
        RETURN ::AbSqlBean:createTable_1( ::createTableStatement_0() )

    
METHOD dropTable_0() CLASS OrderItemsEntity
        RETURN ::AbSqlBean:dropTable_0()

    
METHOD insert_1(l_values) CLASS OrderItemsEntity
        ::AbSqlBean:insert_1( l_values )
    RETURN NIL



