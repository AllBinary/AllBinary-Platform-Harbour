// Generated Code Do Not Modify
// package views.admin.orderhistory
#include "hbclass.ch"

CREATE CLASS DateRangeOrderHistoryView INHERIT HttpStoreComponentView
   VAR f_logUtil
   VAR f_VIEWALLORDERS
   VAR f_VIEWORDERSINLASTHOUR
   VAR f_VIEWORDERSINLASTDAY
   VAR f_VIEWORDERSINLASTWEEK
   VAR f_VIEWORDERSINLAST30DAYS
   VAR f_request
   VAR f_shipped
   VAR f_partiallyShipped
   VAR f_processing
   VAR f_preprocessing
   VAR f_cancelled
   VAR f_dateType
   VAR f_toDate
   VAR f_fromDate
   VAR f_fromYear
   VAR f_fromMonth
   VAR f_fromDay
   VAR f_fromHour
   VAR f_toYear
   VAR f_toMonth
   VAR f_toDay
   VAR f_toHour
   VAR f_command
   VAR f_ON
   VAR f_MAXLEN INIT 0
   METHOD initFields_DateRangeOrderHistoryView()
   METHOD jifaces()
   METHOD jinit_DateRangeOrderHistoryView_1(l_transformInfoInterface)
   METHOD getFormData_0()
   METHOD addDomNodeInterfaces_0()
   METHOD view_0()
   METHOD toXmlNode_1(l_document)
   METHOD isValid_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD validationInfo_0()
   METHOD getTransformInfoInterface_0()
ENDCLASS

CREATE CLASS DateRangeOrderHistoryView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION DateRangeOrderHistoryView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DateRangeOrderHistoryView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DateRangeOrderHistoryView_jstatics
   RETURN Self

METHOD initFields_DateRangeOrderHistoryView() CLASS DateRangeOrderHistoryView
   DateRangeOrderHistoryView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_VIEWALLORDERS := e"View All"
    ::f_VIEWORDERSINLASTHOUR := e"Last Hour"
    ::f_VIEWORDERSINLASTDAY := e"Last Day"
    ::f_VIEWORDERSINLASTWEEK := e"Last Week"
    ::f_VIEWORDERSINLAST30DAYS := e"30 Days"
    ::f_ON := e"on"
    ::f_MAXLEN := 15
   RETURN Self

METHOD jifaces() CLASS DateRangeOrderHistoryView
   RETURN " ValidationComponentInterface DomNodeInterface " + ::HttpStoreComponentView:jifaces()

    
METHOD jinit_DateRangeOrderHistoryView_1(l_transformInfoInterface) CLASS DateRangeOrderHistoryView
        ::HttpStoreComponentView:jinit_HttpStoreComponentView_1( l_transformInfoInterface )
        ::initFields_DateRangeOrderHistoryView()
        Self:f_request := ::getPageContext_0():getRequest_0()
        ::getFormData_0()
   RETURN Self

    
METHOD getFormData_0() CLASS DateRangeOrderHistoryView
        Self:f_dateType := Self:f_request:getParameter_1( OrderHistoryData_jcls():f_DATETYPE )
        Self:f_preprocessing := Self:f_request:getParameter_1( OrderHistoryData_jcls():f_PREPROCESSINGNAME )
        Self:f_shipped := Self:f_request:getParameter_1( OrderHistoryData_jcls():f_SHIPPEDNAME )
        Self:f_partiallyShipped := Self:f_request:getParameter_1( OrderHistoryData_jcls():f_PARTIALLYSHIPPEDNAME )
        Self:f_processing := Self:f_request:getParameter_1( OrderHistoryData_jcls():f_PROCESSINGNAME )
        Self:f_cancelled := Self:f_request:getParameter_1( OrderHistoryData_jcls():f_CANCELLEDNAME )
        Self:f_fromYear := Self:f_request:getParameter_1( OrderHistoryData_jcls():f_FROMYEAR )
        Self:f_fromMonth := Self:f_request:getParameter_1( OrderHistoryData_jcls():f_FROMMONTH )
        Self:f_fromDay := Self:f_request:getParameter_1( OrderHistoryData_jcls():f_FROMDAY )
        Self:f_fromHour := Self:f_request:getParameter_1( OrderHistoryData_jcls():f_FROMHOUR )
        Self:f_toYear := Self:f_request:getParameter_1( OrderHistoryData_jcls():f_TOYEAR )
        Self:f_toMonth := Self:f_request:getParameter_1( OrderHistoryData_jcls():f_TOMONTH )
        Self:f_toDay := Self:f_request:getParameter_1( OrderHistoryData_jcls():f_TODAY )
        Self:f_toHour := Self:f_request:getParameter_1( OrderHistoryData_jcls():f_TOHOUR )
        Self:f_command := Self:f_request:getParameter_1( GLOBALS2_jcls():f_ADMINCOMMAND )
    RETURN NIL

    
METHOD addDomNodeInterfaces_0() CLASS DateRangeOrderHistoryView
        ::addDomNodeInterface_1( Self )
    RETURN NIL

    
METHOD view_0() CLASS DateRangeOrderHistoryView
   LOCAL jvrv, jvx := "", jvcN76485, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::addDomNodeInterfaces_0()
            jvrv := ::HttpStoreComponentView:view_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN76485
            IF ValType( jvcN76485 ) != "C"
                jvcN76485 := JR_Caught( jvcN76485 )
                IF JR_InstanceOf( jvcN76485, "Exception" )
                l_e := jvcN76485
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"view()", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN76485 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toXmlNode_1(l_document) CLASS DateRangeOrderHistoryView
   LOCAL l_stringBuffer, l_node, l_orderHistoryVector, l_size, l_index, jvforN77407, l_orderHistory, jvforN77909, jvforN78407, jvforN78905, jvforN79403, jvrv, jvx := "", jvcN76733, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                l_stringBuffer := StringMaker():jinit_StringMaker_0()
                l_stringBuffer:append_1( e"Attempt to View orders in (fromDate=" )
                l_stringBuffer:append_1( Self:f_fromDate )
                l_stringBuffer:append_1( e",toDate=" )
                l_stringBuffer:append_1( Self:f_toDate )
                l_stringBuffer:append_1( e") and status" )
                Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"view" )
            ENDIF
            l_node := l_document:createElement_1( OrderData_jcls():f_ORDERS )
            IF ( ( Self:f_preprocessing != NIL ) .AND. ( Self:f_preprocessing:compareTo_1( Self:f_ON ) == 0 ) )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                    Self:f_logUtil:putF_3( e"Adding Preprocessing Orders", Self, e"toXmlNode" )
                ENDIF
                l_orderHistoryVector := OrderHistoryEntityFactory_jcls():getInstance_0():getOrders_3( OrderHistoryData_jcls():f_PREPROCESSING, ::f_fromDate, ::f_toDate )
                l_size := l_orderHistoryVector:size_0()
                l_index := 0
                jvforN77407 := .T.
                DO WHILE IIF( jvforN77407, ( jvforN77407 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                    l_orderHistory := l_orderHistoryVector:get_1( l_index )
                    l_node:appendChild_1( l_orderHistory:toXmlNode_1( l_document ) )
                ENDDO
            ENDIF
            IF ( ( Self:f_shipped != NIL ) .AND. ( Self:f_shipped:compareTo_1( Self:f_ON ) == 0 ) )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                    Self:f_logUtil:putF_3( e"Adding Shipped Orders", Self, e"toXmlNode" )
                ENDIF
                l_orderHistoryVector := OrderHistoryEntityFactory_jcls():getInstance_0():getOrders_3( OrderHistoryData_jcls():f_SHIPPED, ::f_fromDate, ::f_toDate )
                l_size := l_orderHistoryVector:size_0()
                l_index := 0
                jvforN77909 := .T.
                DO WHILE IIF( jvforN77909, ( jvforN77909 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                    l_orderHistory := l_orderHistoryVector:get_1( l_index )
                    l_node:appendChild_1( l_orderHistory:toXmlNode_1( l_document ) )
                ENDDO
            ENDIF
            IF ( ( Self:f_partiallyShipped != NIL ) .AND. ( Self:f_partiallyShipped:compareTo_1( Self:f_ON ) == 0 ) )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                    Self:f_logUtil:putF_3( e"Adding Partially Shipped Orders", Self, e"toDomNode" )
                ENDIF
                l_orderHistoryVector := OrderHistoryEntityFactory_jcls():getInstance_0():getOrders_3( OrderHistoryData_jcls():f_PARTIALLYSHIPPED, ::f_fromDate, ::f_toDate )
                l_size := l_orderHistoryVector:size_0()
                l_index := 0
                jvforN78407 := .T.
                DO WHILE IIF( jvforN78407, ( jvforN78407 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                    l_orderHistory := l_orderHistoryVector:get_1( l_index )
                    l_node:appendChild_1( l_orderHistory:toXmlNode_1( l_document ) )
                ENDDO
            ENDIF
            IF ( ( Self:f_processing != NIL ) .AND. ( Self:f_processing:compareTo_1( Self:f_ON ) == 0 ) )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                    Self:f_logUtil:putF_3( e"Adding Processing Orders", Self, e"toXmlNode" )
                ENDIF
                l_orderHistoryVector := OrderHistoryEntityFactory_jcls():getInstance_0():getOrders_3( OrderHistoryData_jcls():f_PROCESSING, ::f_fromDate, ::f_toDate )
                l_size := l_orderHistoryVector:size_0()
                l_index := 0
                jvforN78905 := .T.
                DO WHILE IIF( jvforN78905, ( jvforN78905 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                    l_orderHistory := l_orderHistoryVector:get_1( l_index )
                    l_node:appendChild_1( l_orderHistory:toXmlNode_1( l_document ) )
                ENDDO
            ENDIF
            IF ( ( Self:f_cancelled != NIL ) .AND. ( Self:f_cancelled:compareTo_1( Self:f_ON ) == 0 ) )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                    Self:f_logUtil:putF_3( e"Adding Cancelled Orders", Self, e"view" )
                ENDIF
                l_orderHistoryVector := OrderHistoryEntityFactory_jcls():getInstance_0():getOrders_3( OrderHistoryData_jcls():f_CANCELLED, ::f_fromDate, ::f_toDate )
                l_size := l_orderHistoryVector:size_0()
                l_index := 0
                jvforN79403 := .T.
                DO WHILE IIF( jvforN79403, ( jvforN79403 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                    l_orderHistory := l_orderHistoryVector:get_1( l_index )
                    l_node:appendChild_1( l_orderHistory:toXmlNode_1( l_document ) )
                ENDDO
            ENDIF
            l_node:appendChild_1( ModDomHelper_jcls():createNameValueNodes_3( l_document, OrderHistoryData_jcls():f_PREPROCESSINGNAME, OrderHistoryData_jcls():f_PREPROCESSING ) )
            l_node:appendChild_1( ModDomHelper_jcls():createNameValueNodes_3( l_document, OrderHistoryData_jcls():f_PROCESSINGNAME, OrderHistoryData_jcls():f_PROCESSING ) )
            l_node:appendChild_1( ModDomHelper_jcls():createNameValueNodes_3( l_document, OrderHistoryData_jcls():f_CANCELLEDNAME, OrderHistoryData_jcls():f_CANCELLED ) )
            l_node:appendChild_1( ModDomHelper_jcls():createNameValueNodes_3( l_document, OrderHistoryData_jcls():f_PARTIALLYSHIPPEDNAME, OrderHistoryData_jcls():f_PARTIALLYSHIPPED ) )
            l_node:appendChild_1( ModDomHelper_jcls():createNameValueNodes_3( l_document, OrderHistoryData_jcls():f_SHIPPEDNAME, OrderHistoryData_jcls():f_SHIPPED ) )
            l_node:appendChild_1( ModDomHelper_jcls():createNameValueNodes_3( l_document, GLOBALS2_jcls():f_VIEWNAME, GLOBALS2_jcls():f_VIEW ) )
            jvrv := l_node
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN76733
            IF ValType( jvcN76733 ) != "C"
                jvcN76733 := JR_Caught( jvcN76733 )
                IF JR_InstanceOf( jvcN76733, "Exception" )
                l_e := jvcN76733
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_XSLLOGGINGERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, e"toXmlNode", l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN76733 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD isValid_0() CLASS DateRangeOrderHistoryView
   LOCAL l_isValid, l_calendar, l_currentTime, l_rangeDate, l_oneHour, l_oneDay, l_oneWeek, l_thirtyDays, l_rangeDateLong, l_time, l_stringBuffer, jvrv, jvx := "", jvcN80314, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_isValid := .T.
            IF ( ( Self:f_dateType == NIL ) .OR. (( ( Self:f_dateType:compareTo_1( OrderHistoryData_jcls():f_TYPELONG ) != 0 ) .AND. ( Self:f_dateType:compareTo_1( OrderHistoryData_jcls():f_TYPECAESAR ) != 0 ) )) )
                l_isValid := .F.
            ENDIF
            IF ( Self:f_dateType != NIL )
                IF ( Self:f_dateType:compareTo_1( OrderHistoryData_jcls():f_TYPELONG ) == 0 )
                    l_calendar := Calendar_jcls():getInstance_0()
                    l_currentTime := l_calendar:getTimeInMillis_0()
                    l_rangeDate := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
                    IF ( Self:f_command:compareTo_1( Self:f_VIEWORDERSINLASTHOUR ) == 0 )
                        l_oneHour := JR_I64( JR_I64( 60 * 60 ) * 1000 )
                        l_rangeDate := l_oneHour:toString_0()
                    ELSEIF ( Self:f_command:compareTo_1( Self:f_VIEWORDERSINLASTDAY ) == 0 )
                        l_oneDay := JR_I64( JR_I64( JR_I64( 24 * 60 ) * 60 ) * 1000 )
                        l_rangeDate := l_oneDay:toString_0()
                    ELSEIF ( Self:f_command:compareTo_1( Self:f_VIEWORDERSINLASTWEEK ) == 0 )
                        l_oneWeek := JR_I64( JR_I64( JR_I64( JR_I64( 7 * 24 ) * 60 ) * 60 ) * 1000 )
                        l_rangeDate := l_oneWeek:toString_0()
                    ELSEIF ( Self:f_command:compareTo_1( Self:f_VIEWORDERSINLAST30DAYS ) == 0 )
                        l_thirtyDays := JR_I64( JR_I64( JR_I64( JR_I64( 30 * 24 ) * 60 ) * 60 ) * 1000 )
                        l_rangeDate := l_thirtyDays:toString_0()
                    ELSEIF ( Self:f_command:compareTo_1( Self:f_VIEWALLORDERS ) == 0 )
                        l_rangeDate := l_currentTime:toString_0()
                    ENDIF
                    l_rangeDateLong := l_rangeDate:longValue_0()
                    Self:f_fromDate := JR_I64( l_currentTime - l_rangeDateLong ):toString_0()
                    l_time := String_jcls():newString_1( l_currentTime:toString_0() )
                    Self:f_toDate := l_time
                ELSEIF ( Self:f_dateType:compareTo_1( OrderHistoryData_jcls():f_TYPECAESAR ) == 0 )
                    l_calendar := Calendar_jcls():getInstance_0()
                    TimeUtil_jcls():getInstance_0():setCalendar_5( l_calendar, Self:f_fromYear, Self:f_fromMonth, Self:f_fromDay, Self:f_fromHour )
                    Self:f_fromDate := l_calendar:getTimeInMillis_0():toString_0()
                    TimeUtil_jcls():getInstance_0():setCalendar_5( l_calendar, Self:f_toYear, Self:f_toMonth, Self:f_toDay, Self:f_toHour )
                    Self:f_toDate := l_calendar:getTimeInMillis_0():toString_0()
                ENDIF
                IF ( StringValidationUtil_jcls():getInstance_0():isEmpty_1( Self:f_toDate ) .OR. ( Self:f_toDate:length_0() > Self:f_MAXLEN ) )
                    l_isValid := .F.
                ENDIF
                IF ( StringValidationUtil_jcls():getInstance_0():isEmpty_1( Self:f_fromDate ) .OR. ( Self:f_fromDate:length_0() > Self:f_MAXLEN ) )
                    l_isValid := .F.
                ENDIF
            ENDIF
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                l_stringBuffer := StringMaker():jinit_StringMaker_0()
                l_stringBuffer:append_1( e"Attempt to View orders in (fromDate=" )
                l_stringBuffer:append_1( Self:f_fromDate )
                l_stringBuffer:append_1( e",toDate=" )
                l_stringBuffer:append_1( Self:f_toDate )
                l_stringBuffer:append_1( e")" )
                Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, Self:f_commonStrings:f_IS_VALID )
            ENDIF
            jvrv := l_isValid
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN80314
            IF ValType( jvcN80314 ) != "C"
                jvcN80314 := JR_Caught( jvcN80314 )
                IF JR_InstanceOf( jvcN80314, "Exception" )
                l_e := jvcN80314
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                Self:f_logUtil:put_4( e"Exception in validation", Self, Self:f_commonStrings:f_IS_VALID, l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN80314 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toValidationInfoDoc_0() CLASS DateRangeOrderHistoryView
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS DateRangeOrderHistoryView
        RETURN NIL

    
METHOD validationInfo_0() CLASS DateRangeOrderHistoryView
   LOCAL l_result, jvrv, jvx := "", jvcN83000, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_result := StringMaker():jinit_StringMaker_0()
            IF ( ( Self:f_dateType == NIL ) .OR. (( ( Self:f_dateType:compareTo_1( OrderHistoryData_jcls():f_TYPELONG ) != 0 ) .AND. ( Self:f_dateType:compareTo_1( OrderHistoryData_jcls():f_TYPECAESAR ) != 0 ) )) )
                l_result:append_1( e"DATETYPE not recognized" )
            ENDIF
            IF ( StringValidationUtil_jcls():getInstance_0():isEmpty_1( Self:f_toDate ) .OR. ( Self:f_toDate:length_0() > Self:f_MAXLEN ) )
                l_result:append_1( e"Invalid To Date" )
            ENDIF
            IF ( StringValidationUtil_jcls():getInstance_0():isEmpty_1( Self:f_fromDate ) .OR. ( Self:f_fromDate:length_0() > Self:f_MAXLEN ) )
                l_result:append_1( e"Invalid From Date" )
            ENDIF
            jvrv := l_result:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN83000
            IF ValType( jvcN83000 ) != "C"
                jvcN83000 := JR_Caught( jvcN83000 )
                IF JR_InstanceOf( jvcN83000, "Exception" )
                l_e := jvcN83000
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to generate validation error info", Self, e"validationInfo()", l_e )
            ENDIF
            RETURN e"Error Getting Validation Info"
                ELSE
                    Break( jvcN83000 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD getTransformInfoInterface_0() CLASS DateRangeOrderHistoryView
        RETURN ::HttpStoreComponentView:getTransformInfoInterface_0()



