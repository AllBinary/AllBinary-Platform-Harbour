// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS BasicOptionItemsRequestHelper INHERIT ModifyTable
   VAR f_logUtil
   VAR f_basicItemData
   VAR f_request
   VAR f_id
   VAR f_optionOneTitle
   VAR f_defaultOptionItem
   VAR f_defaultOptionValue
   VAR f_optionItem
   VAR f_optionValue
   VAR f_timeEntered
   VAR f_lastModified
   MESSAGE initFields_BasicOptionItemsRequestHelper METHOD jm1()
   MESSAGE jinit_BasicOptionItemsRequestHelper_2 METHOD jm2(l_hashMap, l_pageContext)
   METHOD getFormData_0()
   METHOD getHashMap_0()
   METHOD insert_0()
   METHOD delete_0()
   METHOD update_0()
ENDCLASS

CREATE CLASS BasicOptionItemsRequestHelper_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicOptionItemsRequestHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicOptionItemsRequestHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicOptionItemsRequestHelper_jstatics
   RETURN Self

METHOD jm1() CLASS BasicOptionItemsRequestHelper
   BasicOptionItemsRequestHelper_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_basicItemData := BasicItemData_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2(l_hashMap, l_pageContext) CLASS BasicOptionItemsRequestHelper
   ::ModifyTable:jinit_ModifyTable_0()
   ::initFields_BasicOptionItemsRequestHelper()
        Self:f_request := l_pageContext:getRequest_0()
        ::getFormData_0()
   RETURN Self

    
METHOD getFormData_0() CLASS BasicOptionItemsRequestHelper
        Self:f_optionItem := BasicArrayListD():jinit_BasicArrayListD_0()
        Self:f_optionValue := BasicArrayListD():jinit_BasicArrayListD_0()
        Self:f_id := Self:f_request:getParameter_1( ::f_basicItemData:f_ID )
        Self:f_optionOneTitle := Self:f_request:getParameter_1( BasicOptionItemData_jcls():f_OPTION_ONE_TITLE )
        Self:f_defaultOptionItem := Self:f_request:getParameter_1( BasicOptionItemData_jcls():f_DEFAULT_OPTION_ITEM )
        Self:f_defaultOptionValue := Self:f_request:getParameter_1( BasicOptionItemData_jcls():f_DEFAULT_OPTION_VALUE )
        Self:f_optionItem:add_1( Self:f_request:getParameter_1( BasicOptionItemData_jcls():f_OPTION_ONE_ONE_ITEM ) )
        Self:f_optionValue:add_1( Self:f_request:getParameter_1( BasicOptionItemData_jcls():f_OPTION_ONE_ONE_VALUE ) )
        Self:f_optionItem:add_1( Self:f_request:getParameter_1( BasicOptionItemData_jcls():f_OPTION_ONE_TWO_ITEM ) )
        Self:f_optionValue:add_1( Self:f_request:getParameter_1( BasicOptionItemData_jcls():f_OPTION_ONE_TWO_VALUE ) )
        Self:f_optionItem:add_1( Self:f_request:getParameter_1( BasicOptionItemData_jcls():f_OPTION_ONE_THREE_ITEM ) )
        Self:f_optionValue:add_1( Self:f_request:getParameter_1( BasicOptionItemData_jcls():f_OPTION_ONE_THREE_VALUE ) )
        Self:f_optionItem:add_1( Self:f_request:getParameter_1( BasicOptionItemData_jcls():f_OPTION_ONE_FOUR_ITEM ) )
        Self:f_optionValue:add_1( Self:f_request:getParameter_1( BasicOptionItemData_jcls():f_OPTION_ONE_FOUR_VALUE ) )
        Self:f_optionItem:add_1( Self:f_request:getParameter_1( BasicOptionItemData_jcls():f_OPTION_ONE_FIVE_ITEM ) )
        Self:f_optionValue:add_1( Self:f_request:getParameter_1( BasicOptionItemData_jcls():f_OPTION_ONE_FIVE_VALUE ) )
        Self:f_optionItem:add_1( Self:f_request:getParameter_1( BasicOptionItemData_jcls():f_OPTION_ONE_SIX_ITEM ) )
        Self:f_optionValue:add_1( Self:f_request:getParameter_1( BasicOptionItemData_jcls():f_OPTION_ONE_SIX_VALUE ) )
        Self:f_optionItem:add_1( Self:f_request:getParameter_1( BasicOptionItemData_jcls():f_OPTION_ONE_SEVEN_ITEM ) )
        Self:f_optionValue:add_1( Self:f_request:getParameter_1( BasicOptionItemData_jcls():f_OPTION_ONE_SEVEN_VALUE ) )
        Self:f_optionItem:add_1( Self:f_request:getParameter_1( BasicOptionItemData_jcls():f_OPTION_ONE_EIGHT_ITEM ) )
        Self:f_optionValue:add_1( Self:f_request:getParameter_1( BasicOptionItemData_jcls():f_OPTION_ONE_EIGHT_VALUE ) )
        Self:f_optionItem:add_1( Self:f_request:getParameter_1( BasicOptionItemData_jcls():f_OPTION_ONE_NINE_ITEM ) )
        Self:f_optionValue:add_1( Self:f_request:getParameter_1( BasicOptionItemData_jcls():f_OPTION_ONE_NINE_VALUE ) )
        Self:f_timeEntered := Self:f_request:getParameter_1( EntryData_jcls():getInstance_0():f_TIMECREATED )
        Self:f_lastModified := Self:f_request:getParameter_1( EntryData_jcls():getInstance_0():f_LASTMODIFIED )
    RETURN NIL

    
METHOD getHashMap_0() CLASS BasicOptionItemsRequestHelper
   LOCAL l_values, l_calendar, l_time
        l_values := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_values:put_2( ::f_basicItemData:f_ID, ::f_id )
        l_values:put_2( BasicOptionItemData_jcls():f_OPTION_ONE_ONE_ITEM, Self:f_optionItem:get_1( 0 ) )
        l_values:put_2( BasicOptionItemData_jcls():f_OPTION_ONE_ONE_VALUE, Self:f_optionValue:get_1( 0 ) )
        l_values:put_2( BasicOptionItemData_jcls():f_OPTION_ONE_TWO_ITEM, Self:f_optionItem:get_1( 1 ) )
        l_values:put_2( BasicOptionItemData_jcls():f_OPTION_ONE_TWO_VALUE, Self:f_optionValue:get_1( 1 ) )
        l_values:put_2( BasicOptionItemData_jcls():f_OPTION_ONE_THREE_ITEM, Self:f_optionItem:get_1( 2 ) )
        l_values:put_2( BasicOptionItemData_jcls():f_OPTION_ONE_THREE_VALUE, Self:f_optionValue:get_1( 2 ) )
        l_values:put_2( BasicOptionItemData_jcls():f_OPTION_ONE_FOUR_ITEM, Self:f_optionItem:get_1( 3 ) )
        l_values:put_2( BasicOptionItemData_jcls():f_OPTION_ONE_FOUR_VALUE, Self:f_optionValue:get_1( 3 ) )
        l_values:put_2( BasicOptionItemData_jcls():f_OPTION_ONE_FIVE_ITEM, Self:f_optionItem:get_1( 4 ) )
        l_values:put_2( BasicOptionItemData_jcls():f_OPTION_ONE_FIVE_VALUE, Self:f_optionValue:get_1( 4 ) )
        l_values:put_2( BasicOptionItemData_jcls():f_OPTION_ONE_SIX_ITEM, Self:f_optionItem:get_1( 5 ) )
        l_values:put_2( BasicOptionItemData_jcls():f_OPTION_ONE_SIX_VALUE, Self:f_optionValue:get_1( 5 ) )
        l_values:put_2( BasicOptionItemData_jcls():f_OPTION_ONE_SEVEN_ITEM, Self:f_optionItem:get_1( 6 ) )
        l_values:put_2( BasicOptionItemData_jcls():f_OPTION_ONE_SEVEN_VALUE, Self:f_optionValue:get_1( 6 ) )
        l_values:put_2( BasicOptionItemData_jcls():f_OPTION_ONE_EIGHT_ITEM, Self:f_optionItem:get_1( 7 ) )
        l_values:put_2( BasicOptionItemData_jcls():f_OPTION_ONE_EIGHT_VALUE, Self:f_optionValue:get_1( 7 ) )
        l_values:put_2( BasicOptionItemData_jcls():f_OPTION_ONE_NINE_ITEM, Self:f_optionItem:get_1( 8 ) )
        l_values:put_2( BasicOptionItemData_jcls():f_OPTION_ONE_NINE_VALUE, Self:f_optionValue:get_1( 8 ) )
        l_calendar := Calendar_jcls():getInstance_0()
        l_time := String_jcls():newString_1( l_calendar:getTimeInMillis_0():toString_0() )
        l_values:put_2( EntryData_jcls():getInstance_0():f_LASTMODIFIED, l_time )
        RETURN l_values

    
METHOD insert_0() CLASS BasicOptionItemsRequestHelper
   LOCAL l_calendar, l_time, l_values, l_size, l_index, jvforN75189, l_success, jvrv, jvx := "", jvcN74914, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_calendar := Calendar_jcls():getInstance_0()
            l_time := String_jcls():newString_1( l_calendar:getTimeInMillis_0():toString_0() )
            l_values := BasicArrayListD():jinit_BasicArrayListD_0()
            l_values:add_1( Self:f_id )
            l_size := Self:f_optionValue:size_0()
            l_index := 0
            jvforN75189 := .T.
            DO WHILE IIF( jvforN75189, ( jvforN75189 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_values:add_1( Self:f_optionValue:get_1( l_index ) )
                l_values:add_1( Self:f_optionItem:get_1( l_index ) )
            ENDDO
            l_values:add_1( l_time )
            l_values:add_1( l_time )
            BasicOptionItemsEntityFactory_jcls():getInstance_0():getBasicOptionItemsEntityInstance_0():insert_1( l_values )
            l_success := ( ( e"Successfully inserted " + Self:f_id ) + e" into items table" )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"insert()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN74914
            IF ValType( jvcN74914 ) != "C"
                jvcN74914 := JR_Caught( jvcN74914 )
                IF JR_InstanceOf( jvcN74914, "Exception" )
                l_e := jvcN74914
            l_error := ( ( e"Failed to insert " + Self:f_id ) + e" into items table" )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"inserts()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN74914 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD delete_0() CLASS BasicOptionItemsRequestHelper
   LOCAL l_success, jvrv, jvx := "", jvcN75911, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            BasicOptionItemsEntityFactory_jcls():getInstance_0():getBasicOptionItemsEntityInstance_0():delete_1( Self:f_id )
            l_success := e"Successfully deleted"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"delete()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN75911
            IF ValType( jvcN75911 ) != "C"
                jvcN75911 := JR_Caught( jvcN75911 )
                IF JR_InstanceOf( jvcN75911, "Exception" )
                l_e := jvcN75911
            l_error := e"Failed to delete"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"delete()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN75911 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD update_0() CLASS BasicOptionItemsRequestHelper
   LOCAL l_success, l_values, jvrv, jvx := "", jvcN76345, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"Update Pricing Successful"
            l_values := ::getHashMap_0()
            BasicOptionItemsEntityFactory_jcls():getInstance_0():getBasicOptionItemsEntityInstance_0():update_1( l_values )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( Self:f_id ):append_1( CommonSeps_jcls():getInstance_0():f_SPACE ):append_1( l_success ):toString_0(), Self, e"update()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN76345
            IF ValType( jvcN76345 ) != "C"
                jvcN76345 := JR_Caught( jvcN76345 )
                IF JR_InstanceOf( jvcN76345, "Exception" )
                l_e := jvcN76345
            l_error := ( e"Failed to update: " + Self:f_id )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"update()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN76345 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



