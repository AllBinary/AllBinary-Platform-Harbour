// Generated Code Do Not Modify
// package org.allbinary.data.tables.user.commerce.inventory.order
#include "hbclass.ch"

CREATE CLASS OrderHistoryEntity INHERIT AbSqlBean
   VAR f_logUtil
   VAR f_tableName
   METHOD initFields_OrderHistoryEntity()
   METHOD jifaces()
   METHOD jinit_OrderHistoryEntity_0()
   METHOD insert_2(l_userName, l_order)
   METHOD insert_1(l_values)
   METHOD setStatus_2(l_orderId, l_status)
   METHOD setPaymentMethod_2(l_orderId, l_paymentMethod)
   METHOD getStoreOrders_1(l_storeFrontInterface)
   METHOD getOrders_1(l_userName)
   METHOD getOrders_3(l_status, l_fromDate, l_toDate)
   METHOD getOrders_2(l_fromDate, l_toDate)
   METHOD getOrder_1(l_id)
   METHOD createTableStatement_0()
   METHOD createTable_0()
   METHOD dropTable_0()
   METHOD update_2(l_whereHashMap, l_orderHashMap)
ENDCLASS

CREATE CLASS OrderHistoryEntity_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION OrderHistoryEntity_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OrderHistoryEntity_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OrderHistoryEntity_jstatics
   RETURN Self

METHOD initFields_OrderHistoryEntity() CLASS OrderHistoryEntity
   OrderHistoryEntity_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_tableName := e"orderhistory"
   RETURN Self

METHOD jifaces() CLASS OrderHistoryEntity
   RETURN " OrderHistoryEntityInterface " + ::AbSqlBean:jifaces()

    
METHOD jinit_OrderHistoryEntity_0() CLASS OrderHistoryEntity
        ::AbSqlBean:jinit_AbSqlBean_1( HistoryDbInitInfo():jinit_HistoryDbInitInfo_0() )
        ::initFields_OrderHistoryEntity()
        ::setTableName_1( Self:f_tableName )
   RETURN Self

    
METHOD insert_2(l_userName, l_order) CLASS OrderHistoryEntity
   LOCAL l_vector, l_paymentInterface, l_billingAddress, l_shippingAddress, l_abeClientInformation, l_storeFrontInterface, l_shippingInterface, l_shippingCost, l_basketInterface, l_subTotal, l_taxRate, l_tax, l_total, l_empty, l_ZERO, l_calendar, l_time, l_random, jvcN80719, l_e
        l_vector := BasicArrayListD():jinit_BasicArrayListD_0()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_paymentInterface := PaymentEntity():jinit_PaymentEntity_0():getDefault_1( l_userName )
            l_billingAddress := BillingAddressesEntity():jinit_BillingAddressesEntity_1( l_userName ):getDefault_0()
            l_shippingAddress := ShippingAddressesEntity():jinit_ShippingAddressesEntity_1( l_userName ):getDefault_0()
            l_abeClientInformation := ServiceClientInformationInterfaceFactory_jcls():getInstance_0()
            l_storeFrontInterface := StoreFrontFactory_jcls():getInstance_1( l_order:getStoreName_0() )
            l_shippingInterface := ShippingMethods():jinit_ShippingMethods_2( l_abeClientInformation, l_storeFrontInterface ):getShippingInterface_1( l_order:getShippingMethod_0() )
            l_shippingCost := l_shippingInterface:getCost_1( l_order )
            l_basketInterface := l_order:getBasket_0()
            l_subTotal := l_basketInterface:getSubTotal_0()
            l_taxRate := TaxFactory_jcls():getInstance_0():getInstance_2( l_abeClientInformation, l_storeFrontInterface ):getTaxRate_2( l_shippingAddress, l_storeFrontInterface )
            l_tax := Money():jinit_Money_0()
            l_total := Money():jinit_Money_0()
            l_total:add_1( l_shippingCost:toString_0() )
            l_total:add_1( l_subTotal:toString_0() )
            l_tax:add_1( l_total:toString_0() )
            l_tax:multiply_1( l_taxRate )
            l_total:add_1( l_tax:toString_0() )
            l_empty := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
            l_vector:add_1( OrderHistoryIdGenerator():jinit_OrderHistoryIdGenerator_0():getNext_0() )
            l_ZERO := TableDataFactory_jcls():getInstance_0():f_ZERO_STRING
            l_vector:add_1( l_order:getId_0() )
            l_vector:add_1( l_userName )
            l_vector:add_1( l_order:getStoreName_0() )
            l_calendar := Calendar_jcls():getInstance_0()
            l_time := String_jcls():newString_1( l_calendar:getTimeInMillis_0():toString_0() )
            l_vector:add_1( l_ZERO )
            l_vector:add_1( l_time )
            l_vector:add_1( l_ZERO )
            l_vector:add_1( l_ZERO )
            l_vector:add_1( OrderHistoryData_jcls():f_PREPROCESSING )
            l_vector:add_1( l_order:getPaymentMethod_0() )
            IF ( l_paymentInterface != NIL )
                l_vector:add_1( l_paymentInterface:getName_0() )
                l_vector:add_1( l_paymentInterface:getType_0() )
                l_vector:add_1( l_paymentInterface:getExpiration_0() )
                l_random := JRandom():jinit_JRandom_0():nextInt_1( SuperCrypt_jcls():f_KEYMAX )
                l_vector:add_1( SuperCrypt():jinit_SuperCrypt_1( l_random ):encrypt_1( l_paymentInterface:getNumber_0() ) )
                l_vector:add_1( l_random:toString_0() )
            ELSE
                l_vector:add_1( l_empty )
                l_vector:add_1( l_empty )
                l_vector:add_1( l_empty )
                l_vector:add_1( l_empty )
                l_vector:add_1( l_ZERO )
            ENDIF
            IF ( l_billingAddress != NIL )
                l_vector:add_1( l_billingAddress:getName_0() )
                l_vector:add_1( l_billingAddress:getStreet_0() )
                l_vector:add_1( l_billingAddress:getCity_0() )
                l_vector:add_1( l_billingAddress:getState_0() )
                l_vector:add_1( l_billingAddress:getCode_0() )
                l_vector:add_1( l_billingAddress:getCountry_0() )
            ELSE
                l_vector:add_1( l_empty )
                l_vector:add_1( l_empty )
                l_vector:add_1( l_empty )
                l_vector:add_1( l_empty )
                l_vector:add_1( l_empty )
                l_vector:add_1( l_empty )
            ENDIF
            IF ( l_shippingAddress != NIL )
                l_vector:add_1( l_shippingAddress:getName_0() )
                l_vector:add_1( l_shippingAddress:getStreet_0() )
                l_vector:add_1( l_shippingAddress:getCity_0() )
                l_vector:add_1( l_shippingAddress:getState_0() )
                l_vector:add_1( l_shippingAddress:getCode_0() )
                l_vector:add_1( l_shippingAddress:getCountry_0() )
            ELSE
                l_vector:add_1( l_empty )
                l_vector:add_1( l_empty )
                l_vector:add_1( l_empty )
                l_vector:add_1( l_empty )
                l_vector:add_1( l_empty )
                l_vector:add_1( l_empty )
            ENDIF
            l_vector:add_1( l_order:getShippingMethod_0() )
            l_vector:add_1( l_subTotal:toString_0() )
            l_vector:add_1( l_shippingCost:toString_0() )
            l_vector:add_1( l_tax:toString_0() )
            l_vector:add_1( l_total:toString_0() )
            l_vector:add_1( l_order:getSpecial_0() )
            l_vector:add_1( l_order:getUserComments_0() )
            l_vector:add_1( l_order:getUserCancelComments_0() )
            l_vector:add_1( l_order:getStoreComments_0() )
            l_vector:add_1( l_order:getStoreCancelComments_0() )
            ::insert_1( l_vector )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:putF_3( Self:f_commonStrings:f_SUCCESS, Self, ::f_INSERT )
            ENDIF
        RECOVER USING jvcN80719
            IF ValType( jvcN80719 ) != "C"
                jvcN80719 := JR_Caught( jvcN80719 )
                IF JR_InstanceOf( jvcN80719, "Exception" )
                l_e := jvcN80719
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( ( e"Command Failed: " + JR_Str( l_vector ) ), Self, ::f_INSERT, l_e )
            ENDIF
                ELSE
                    Break( jvcN80719 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD insert_1(l_values) CLASS OrderHistoryEntity
   LOCAL jvcN84433, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::AbSqlBean:insert_1( l_values )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:putF_3( Self:f_commonStrings:f_SUCCESS, Self, ::f_INSERT )
            ENDIF
        RECOVER USING jvcN84433
            IF ValType( jvcN84433 ) != "C"
                jvcN84433 := JR_Caught( jvcN84433 )
                IF JR_InstanceOf( jvcN84433, "Exception" )
                l_e := jvcN84433
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, ::f_INSERT, l_e )
            ENDIF
                ELSE
                    Break( jvcN84433 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD setStatus_2(l_orderId, l_status) CLASS OrderHistoryEntity
   LOCAL l_calendar, l_time, l_updateHashMap, jvcN84791, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_calendar := Calendar_jcls():getInstance_0()
            l_time := String_jcls():newString_1( l_calendar:getTimeInMillis_0():toString_0() )
            l_updateHashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
            l_updateHashMap:put_2( OrderHistoryData_jcls():f_STATUS, l_status )
            IF ( l_status:compareTo_1( OrderHistoryData_jcls():f_CANCELLED ) == 0 )
                l_updateHashMap:put_2( OrderHistoryData_jcls():f_CANCELDATE, l_time )
            ELSEIF ( l_status:compareTo_1( OrderHistoryData_jcls():f_SHIPPED ) == 0 )
                l_updateHashMap:put_2( OrderHistoryData_jcls():f_SHIPPEDDATE, l_time )
            ENDIF
            ::AbSqlBean:updateWhere_3( OrderData_jcls():f_ID, l_orderId, l_updateHashMap )
        RECOVER USING jvcN84791
            IF ValType( jvcN84791 ) != "C"
                jvcN84791 := JR_Caught( jvcN84791 )
                IF JR_InstanceOf( jvcN84791, "Exception" )
                l_e := jvcN84791
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, e"setStatus", l_e )
            ENDIF
                ELSE
                    Break( jvcN84791 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD setPaymentMethod_2(l_orderId, l_paymentMethod) CLASS OrderHistoryEntity
   LOCAL l_calendar, l_time, l_updateHashMap, jvcN85494, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_calendar := Calendar_jcls():getInstance_0()
            l_time := String_jcls():newString_1( l_calendar:getTimeInMillis_0():toString_0() )
            l_updateHashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
            l_updateHashMap:put_2( PaymentData_jcls():f_METHOD, l_paymentMethod )
            l_updateHashMap:put_2( OrderHistoryData_jcls():f_TRANSDATE, l_time )
            ::AbSqlBean:updateWhere_3( OrderData_jcls():f_ID, l_orderId, l_updateHashMap )
        RECOVER USING jvcN85494
            IF ValType( jvcN85494 ) != "C"
                jvcN85494 := JR_Caught( jvcN85494 )
                IF JR_InstanceOf( jvcN85494, "Exception" )
                l_e := jvcN85494
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, e"setPaymentMethod", l_e )
            ENDIF
                ELSE
                    Break( jvcN85494 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD getStoreOrders_1(l_storeFrontInterface) CLASS OrderHistoryEntity
   LOCAL l_orderReviewVector, l_whereHashMap, l_orderHashMapVector, l_size, l_i, jvforN86281, l_orderReviewHashMap, l_orderReview
        l_orderReviewVector := BasicArrayListD():jinit_BasicArrayListD_0()
        l_whereHashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_whereHashMap:put_2( StoreFrontData_jcls():getInstance_0():f_NAME, l_storeFrontInterface:getName_0() )
        l_orderHashMapVector := ::AbSqlBean:getRows_1( l_whereHashMap )
        l_size := l_orderHashMapVector:size_0()
        l_i := 0
        jvforN86281 := .T.
        DO WHILE IIF( jvforN86281, ( jvforN86281 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < l_size ) )
            l_orderReviewHashMap := l_orderHashMapVector:get_1( l_i )
            l_orderReview := OrderHistory():jinit_OrderHistory_2( Basket():jinit_Basket_0(), l_orderReviewHashMap )
            l_orderReviewVector:add_1( l_orderReview )
        ENDDO
        RETURN l_orderReviewVector

    
METHOD getOrders_1(l_userName) CLASS OrderHistoryEntity
   LOCAL l_orderReviewVector, l_whereHashMap, l_orderHashMapVector, l_size, l_index, jvforN86824, l_orderReviewHashMap, l_orderReview
        l_orderReviewVector := BasicArrayListD():jinit_BasicArrayListD_0()
        l_whereHashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_whereHashMap:put_2( UserData_jcls():f_USERNAME, l_userName )
        l_orderHashMapVector := ::AbSqlBean:getRows_1( l_whereHashMap )
        l_size := l_orderHashMapVector:size_0()
        l_index := 0
        jvforN86824 := .T.
        DO WHILE IIF( jvforN86824, ( jvforN86824 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_orderReviewHashMap := l_orderHashMapVector:get_1( l_index )
            l_orderReview := OrderHistory():jinit_OrderHistory_2( Basket():jinit_Basket_0(), l_orderReviewHashMap )
            l_orderReviewVector:add_1( l_orderReview )
        ENDDO
        RETURN l_orderReviewVector

    
METHOD getOrders_3(l_status, l_fromDate, l_toDate) CLASS OrderHistoryEntity
   LOCAL l_orderReviewVector, l_whereHashMap, l_orderHashMapVector, l_size, l_index, jvforN87395, l_orderReviewHashMap, l_orderReview
        l_orderReviewVector := BasicArrayListD():jinit_BasicArrayListD_0()
        l_whereHashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_whereHashMap:put_2( OrderHistoryData_jcls():f_STATUS, l_status )
        l_orderHashMapVector := ::AbSqlBean:getRowsWhereBetween_4( l_whereHashMap, OrderHistoryData_jcls():f_ORDERDATE, l_fromDate, l_toDate )
        l_size := l_orderHashMapVector:size_0()
        l_index := 0
        jvforN87395 := .T.
        DO WHILE IIF( jvforN87395, ( jvforN87395 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_orderReviewHashMap := l_orderHashMapVector:get_1( l_index )
            l_orderReview := OrderHistory():jinit_OrderHistory_2( Basket():jinit_Basket_0(), l_orderReviewHashMap )
            l_orderReviewVector:add_1( l_orderReview )
        ENDDO
        RETURN l_orderReviewVector

    
METHOD getOrders_2(l_fromDate, l_toDate) CLASS OrderHistoryEntity
   LOCAL l_orderReviewVector, l_orderHashMapVector, l_size, l_index, jvforN87894, l_orderReviewHashMap, l_orderReview
        l_orderReviewVector := BasicArrayListD():jinit_BasicArrayListD_0()
        l_orderHashMapVector := ::AbSqlBean:getRowsWhereBetween_3( OrderHistoryData_jcls():f_ORDERDATE, l_fromDate, l_toDate )
        l_size := l_orderHashMapVector:size_0()
        l_index := 0
        jvforN87894 := .T.
        DO WHILE IIF( jvforN87894, ( jvforN87894 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_orderReviewHashMap := l_orderHashMapVector:get_1( l_index )
            l_orderReview := OrderHistory():jinit_OrderHistory_2( Basket():jinit_Basket_0(), l_orderReviewHashMap )
            l_orderReviewVector:add_1( l_orderReview )
        ENDDO
        RETURN l_orderReviewVector

    
METHOD getOrder_1(l_id) CLASS OrderHistoryEntity
   LOCAL l_whereHashMap, l_orderReviewHashMap, l_orderHistory
        l_whereHashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_whereHashMap:put_2( OrderData_jcls():f_ID, l_id )
        l_orderReviewHashMap := ::AbSqlBean:getRow_1( l_whereHashMap )
        IF ( l_orderReviewHashMap != NIL )
            l_orderHistory := OrderHistory():jinit_OrderHistory_2( Basket():jinit_Basket_0(), l_orderReviewHashMap )
            RETURN l_orderHistory
        ELSE
            RETURN NIL
        ENDIF
    RETURN NIL

    
METHOD createTableStatement_0() CLASS OrderHistoryEntity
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
        l_stringBuffer:append_1( UserData_jcls():f_USERNAME )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( StoreFrontData_jcls():getInstance_0():f_NAME )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( OrderHistoryData_jcls():f_SHIPPEDDATE )
        l_stringBuffer:append_1( e" BIGINT(19) UNSIGNED ," )
        l_stringBuffer:append_1( OrderHistoryData_jcls():f_ORDERDATE )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL )
        l_stringBuffer:append_1( OrderHistoryData_jcls():f_TRANSDATE )
        l_stringBuffer:append_1( e" BIGINT(19) UNSIGNED ," )
        l_stringBuffer:append_1( OrderHistoryData_jcls():f_CANCELDATE )
        l_stringBuffer:append_1( e" BIGINT(19) UNSIGNED ," )
        l_stringBuffer:append_1( OrderHistoryData_jcls():f_STATUS )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( PaymentData_jcls():f_METHOD )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( PaymentData_jcls():f_NAME )
        l_stringBuffer:append_1( e" VARCHAR(255) ," )
        l_stringBuffer:append_1( PaymentData_jcls():f_TYPE )
        l_stringBuffer:append_1( e" VARCHAR(255) ," )
        l_stringBuffer:append_1( PaymentData_jcls():f_EXPIRATION )
        l_stringBuffer:append_1( e" VARCHAR(255) ," )
        l_stringBuffer:append_1( PaymentData_jcls():f_NUMBER )
        l_stringBuffer:append_1( e" VARCHAR(255) ," )
        l_stringBuffer:append_1( l_entryData:f_ENCRYPTION )
        l_stringBuffer:append_1( e" BIGINT(19) UNSIGNED ," )
        l_stringBuffer:append_1( BillingAddressData_jcls():f_NAME )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( BillingAddressData_jcls():f_STREET )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( BillingAddressData_jcls():f_CITY )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( BillingAddressData_jcls():f_STATE )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( BillingAddressData_jcls():f_CODE )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( BillingAddressData_jcls():f_COUNTRY )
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
        l_stringBuffer:append_1( OrderHistoryData_jcls():f_SUBTOTAL )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( OrderHistoryData_jcls():f_SHIPPINGCOST )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( OrderHistoryData_jcls():f_TAX )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( OrderHistoryData_jcls():f_TOTAL )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( l_entryData:f_SPECIAL )
        l_stringBuffer:append_1( e" VARCHAR(255) ," )
        l_stringBuffer:append_1( OrderData_jcls():f_CUSTOMERCOMMENT )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_BLOB_NOT_NULL )
        l_stringBuffer:append_1( OrderData_jcls():f_CUSTOMERCANCELCOMMENT )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_BLOB_NOT_NULL )
        l_stringBuffer:append_1( OrderData_jcls():f_STORECOMMENT )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_BLOB_NOT_NULL )
        l_stringBuffer:append_1( OrderData_jcls():f_STORECANCELCOMMENT )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_BLOB_NOT_NULL )
        l_stringBuffer:append_1( e"PRIMARY KEY(" )
        l_stringBuffer:append_1( l_entryData:f_ID )
        l_stringBuffer:append_1( e") )" )
        RETURN l_stringBuffer:toString_0()

    
METHOD createTable_0() CLASS OrderHistoryEntity
        RETURN ::AbSqlBean:createTable_1( ::createTableStatement_0() )

    
METHOD dropTable_0() CLASS OrderHistoryEntity
        RETURN ::AbSqlBean:dropTable_0()

    
METHOD update_2(l_whereHashMap, l_orderHashMap) CLASS OrderHistoryEntity
   LOCAL jvcN91836, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::updateWhere_2( l_whereHashMap, l_orderHashMap )
        RECOVER USING jvcN91836
            IF ValType( jvcN91836 ) != "C"
                jvcN91836 := JR_Caught( jvcN91836 )
                IF JR_InstanceOf( jvcN91836, "Exception" )
                l_e := jvcN91836
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN91836 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL



