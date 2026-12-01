// Generated Code Do Not Modify
// package org.allbinary.business.user.quoterequest
#include "hbclass.ch"

CREATE CLASS QuoteRequest INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_id
   VAR f_userName
   VAR f_projectInfo
   VAR f_userComments
   VAR f_budget
   VAR f_timeFrame
   VAR f_comments
   METHOD initFields_QuoteRequest()
   METHOD jinit_QuoteRequest_2(l_userName, l_request)
   METHOD jinit_QuoteRequest_1(l_hashMap)
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toVector_0()
   METHOD toHashMap_0()
   METHOD setUserName_1(l_value)
   METHOD setProjectInfo_1(l_value)
   METHOD setUserComments_1(l_value)
   METHOD setBudget_1(l_value)
   METHOD setTimeFrame_1(l_value)
   METHOD setComments_1(l_value)
   METHOD getUserName_0()
   METHOD getProjectInfo_0()
   METHOD getUserComments_0()
   METHOD getBudget_0()
   METHOD getTimeFrame_0()
   METHOD getComments_0()
ENDCLASS

CREATE CLASS QuoteRequest_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION QuoteRequest_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := QuoteRequest_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS QuoteRequest_jstatics
   RETURN Self

METHOD initFields_QuoteRequest() CLASS QuoteRequest
   QuoteRequest_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_QuoteRequest_2(l_userName, l_request) CLASS QuoteRequest
   LOCAL l_quoteRequestData
   ::JObject:jinit_JObject_0()
   ::initFields_QuoteRequest()
        l_quoteRequestData := QuoteRequestData_jcls():getInstance_0()
        Self:f_id := QuoteRequestIdGenerator():jinit_QuoteRequestIdGenerator_0():getNext_0()
        ::setUserName_1( l_userName )
        ::setProjectInfo_1( l_request:getParameter_1( l_quoteRequestData:f_PROJECT_INFO ) )
        ::setUserComments_1( l_request:getParameter_1( l_quoteRequestData:f_CUSTOMER_COMMENTS ) )
        ::setBudget_1( l_request:getParameter_1( l_quoteRequestData:f_BUDGET ) )
        ::setTimeFrame_1( l_request:getParameter_1( l_quoteRequestData:f_TIMEFRAME ) )
        ::setComments_1( l_request:getParameter_1( l_quoteRequestData:f_COMMENTS ) )
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPER )
            Self:f_logUtil:putF_3( ( e"Created with: " + JR_Str( ::toHashMap_0() ) ), Self, Self:f_commonStrings:f_CONSTRUCTOR )
        ENDIF
   RETURN Self

    
METHOD jinit_QuoteRequest_1(l_hashMap) CLASS QuoteRequest
   LOCAL l_quoteRequestData
   ::JObject:jinit_JObject_0()
   ::initFields_QuoteRequest()
        l_quoteRequestData := QuoteRequestData_jcls():getInstance_0()
        Self:f_id := l_hashMap:get_1( l_quoteRequestData:f_ID )
        ::setUserName_1( l_hashMap:get_1( UserData_jcls():f_USERNAME ) )
        ::setProjectInfo_1( l_hashMap:get_1( l_quoteRequestData:f_PROJECT_INFO ) )
        ::setUserComments_1( l_hashMap:get_1( l_quoteRequestData:f_CUSTOMER_COMMENTS ) )
        ::setBudget_1( l_hashMap:get_1( l_quoteRequestData:f_BUDGET ) )
        ::setTimeFrame_1( l_hashMap:get_1( l_quoteRequestData:f_TIMEFRAME ) )
        ::setComments_1( l_hashMap:get_1( l_quoteRequestData:f_COMMENTS ) )
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPER )
            Self:f_logUtil:putF_3( ( e"Created with: " + JR_Str( ::toHashMap_0() ) ), Self, Self:f_commonStrings:f_CONSTRUCTOR )
        ENDIF
   RETURN Self

    
METHOD isValid_0() CLASS QuoteRequest
   LOCAL l_valid, jvrv, jvx := "", jvcN73671, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_valid := .T.
            IF ( ( ( Self:f_userName == NIL ) .OR. ( Self:f_userName:length_0() < 4 ) ) .OR. ( Self:f_userName:length_0() > 250 ) )
                l_valid := .F.
            ENDIF
            IF ( ( ( Self:f_projectInfo == NIL ) .OR. ( Self:f_projectInfo:length_0() < 0 ) ) .OR. ( Self:f_projectInfo:length_0() > AbSqlData_jcls():f_MAXBLOB ) )
                l_valid := .F.
            ENDIF
            IF ( ( ( Self:f_userComments == NIL ) .OR. ( Self:f_userComments:length_0() < 0 ) ) .OR. ( Self:f_userComments:length_0() > AbSqlData_jcls():f_MAXBLOB ) )
                l_valid := .F.
            ENDIF
            IF ( ( ( Self:f_budget == NIL ) .OR. ( Self:f_budget:length_0() < 0 ) ) .OR. ( Self:f_budget:length_0() > AbSqlData_jcls():f_MAXBLOB ) )
                l_valid := .F.
            ENDIF
            IF ( ( ( Self:f_timeFrame == NIL ) .OR. ( Self:f_timeFrame:length_0() < 0 ) ) .OR. ( Self:f_timeFrame:length_0() > AbSqlData_jcls():f_MAXBLOB ) )
                l_valid := .F.
            ENDIF
            IF ( ( ( Self:f_comments == NIL ) .OR. ( Self:f_comments:length_0() < 0 ) ) .OR. ( Self:f_comments:length_0() > AbSqlData_jcls():f_MAXBLOB ) )
                l_valid := .F.
            ENDIF
            jvrv := l_valid
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN73671
            IF ValType( jvcN73671 ) != "C"
                jvcN73671 := JR_Caught( jvcN73671 )
                IF JR_InstanceOf( jvcN73671, "Exception" )
                l_e := jvcN73671
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( e"Failed to validate form", Self, Self:f_commonStrings:f_IS_VALID, l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN73671 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD validationInfo_0() CLASS QuoteRequest
   LOCAL l_stringBuffer, jvrv, jvx := "", jvcN74775, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            IF ( ( ( Self:f_userName == NIL ) .OR. ( Self:f_userName:length_0() < 4 ) ) .OR. ( Self:f_userName:length_0() > 250 ) )
                l_stringBuffer:append_1( e"Please enter a User Name with more than 4 characters.<br>" )
            ENDIF
            IF ( ( ( Self:f_projectInfo == NIL ) .OR. ( Self:f_projectInfo:length_0() < 0 ) ) .OR. ( Self:f_projectInfo:length_0() > AbSqlData_jcls():f_MAXBLOB ) )
                l_stringBuffer:append_1( ( ( e"Please enter Project Info with less than " + JR_Str( AbSqlData_jcls():f_MAXBLOB ) ) + e" characters.<br>" ) )
            ENDIF
            IF ( ( ( Self:f_userComments == NIL ) .OR. ( Self:f_userComments:length_0() < 0 ) ) .OR. ( Self:f_userComments:length_0() > AbSqlData_jcls():f_MAXBLOB ) )
                l_stringBuffer:append_1( ( ( e"Please enter User Comments with less than " + JR_Str( AbSqlData_jcls():f_MAXBLOB ) ) + e" characters.<br>" ) )
            ENDIF
            IF ( ( ( Self:f_budget == NIL ) .OR. ( Self:f_budget:length_0() < 0 ) ) .OR. ( Self:f_budget:length_0() > AbSqlData_jcls():f_MAXBLOB ) )
                l_stringBuffer:append_1( ( ( e"Please enter Budget with less than " + JR_Str( AbSqlData_jcls():f_MAXBLOB ) ) + e" characters.<br>" ) )
            ENDIF
            IF ( ( ( Self:f_timeFrame == NIL ) .OR. ( Self:f_timeFrame:length_0() < 0 ) ) .OR. ( Self:f_timeFrame:length_0() > AbSqlData_jcls():f_MAXBLOB ) )
                l_stringBuffer:append_1( ( ( e"Please enter time frame with less than " + JR_Str( AbSqlData_jcls():f_MAXBLOB ) ) + e" characters.<br>" ) )
            ENDIF
            IF ( ( ( Self:f_comments == NIL ) .OR. ( Self:f_comments:length_0() < 0 ) ) .OR. ( Self:f_comments:length_0() > AbSqlData_jcls():f_MAXBLOB ) )
                l_stringBuffer:append_1( ( ( e"Please enter comments with less than " + JR_Str( AbSqlData_jcls():f_MAXBLOB ) ) + e" characters.<br>" ) )
            ENDIF
            jvrv := l_stringBuffer:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN74775
            IF ValType( jvcN74775 ) != "C"
                jvcN74775 := JR_Caught( jvcN74775 )
                IF JR_InstanceOf( jvcN74775, "Exception" )
                l_e := jvcN74775
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( e"Failed to generate validation error info", Self, e"validationInfo()", l_e )
            ENDIF
            RETURN e"Error Validating Form"
                ELSE
                    Break( jvcN74775 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toVector_0() CLASS QuoteRequest
   LOCAL l_values, l_calendar, l_time
        l_values := BasicArrayListD():jinit_BasicArrayListD_0()
        l_values:add_1( Self:f_id )
        l_values:add_1( Self:f_userName )
        l_values:add_1( Self:f_projectInfo )
        l_values:add_1( Self:f_userComments )
        l_values:add_1( Self:f_budget )
        l_values:add_1( Self:f_timeFrame )
        l_values:add_1( Self:f_comments )
        l_calendar := Calendar_jcls():getInstance_0()
        l_time := String_jcls():newString_1( l_calendar:getTimeInMillis_0():toString_0() )
        l_values:add_1( l_time )
        l_values:add_1( l_time )
        RETURN l_values

    
METHOD toHashMap_0() CLASS QuoteRequest
   LOCAL l_quoteRequestData, l_values, l_calendar, l_time
        l_quoteRequestData := QuoteRequestData_jcls():getInstance_0()
        l_values := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_values:put_2( UserData_jcls():f_USERNAME, ::f_userName )
        l_values:put_2( l_quoteRequestData:f_PROJECT_INFO, Self:f_projectInfo )
        l_values:put_2( l_quoteRequestData:f_CUSTOMER_COMMENTS, Self:f_userComments )
        l_values:put_2( l_quoteRequestData:f_BUDGET, Self:f_budget )
        l_values:put_2( l_quoteRequestData:f_TIMEFRAME, Self:f_timeFrame )
        l_values:put_2( l_quoteRequestData:f_COMMENTS, Self:f_comments )
        l_calendar := Calendar_jcls():getInstance_0()
        l_time := String_jcls():newString_1( l_calendar:getTimeInMillis_0():toString_0() )
        l_values:put_2( EntryData_jcls():getInstance_0():f_LASTMODIFIED, l_time )
        RETURN l_values

    
METHOD setUserName_1(l_value) CLASS QuoteRequest
        Self:f_userName := l_value
    RETURN NIL

    
METHOD setProjectInfo_1(l_value) CLASS QuoteRequest
        Self:f_projectInfo := l_value
    RETURN NIL

    
METHOD setUserComments_1(l_value) CLASS QuoteRequest
        Self:f_userComments := l_value
    RETURN NIL

    
METHOD setBudget_1(l_value) CLASS QuoteRequest
        Self:f_budget := l_value
    RETURN NIL

    
METHOD setTimeFrame_1(l_value) CLASS QuoteRequest
        Self:f_timeFrame := l_value
    RETURN NIL

    
METHOD setComments_1(l_value) CLASS QuoteRequest
   LOCAL l_stringUtil
        Self:f_comments := l_value
        l_stringUtil := StringUtil_jcls():getInstance_0()
        IF ( Self:f_comments == NIL )
            Self:f_comments := l_stringUtil:f_EMPTY_STRING
        ENDIF
    RETURN NIL

    
METHOD getUserName_0() CLASS QuoteRequest
        RETURN Self:f_userName

    
METHOD getProjectInfo_0() CLASS QuoteRequest
        RETURN Self:f_projectInfo

    
METHOD getUserComments_0() CLASS QuoteRequest
        RETURN Self:f_userComments

    
METHOD getBudget_0() CLASS QuoteRequest
        RETURN Self:f_budget

    
METHOD getTimeFrame_0() CLASS QuoteRequest
        RETURN Self:f_timeFrame

    
METHOD getComments_0() CLASS QuoteRequest
        RETURN Self:f_comments



