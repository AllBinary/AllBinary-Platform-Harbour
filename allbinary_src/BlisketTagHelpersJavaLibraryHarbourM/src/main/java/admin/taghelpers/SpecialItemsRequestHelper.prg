// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS SpecialItemsRequestHelper INHERIT ModifyTable
   VAR f_logUtil
   VAR f_basicItemData
   VAR f_request
   VAR f_id
   VAR f_enabled
   VAR f_number
   VAR f_startTime
   VAR f_endTime
   VAR f_price
   VAR f_timeEntered
   VAR f_lastModified
   METHOD initFields_SpecialItemsRequestHelper()
   METHOD jinit_SpecialItemsRequestHelper_2(l_hashMap, l_pageContext)
   METHOD getFormData_0()
   METHOD getHashMap_0()
   METHOD insert_0()
   METHOD delete_0()
   METHOD update_0()
ENDCLASS

CREATE CLASS SpecialItemsRequestHelper_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SpecialItemsRequestHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SpecialItemsRequestHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SpecialItemsRequestHelper_jstatics
   RETURN Self

METHOD initFields_SpecialItemsRequestHelper() CLASS SpecialItemsRequestHelper
   SpecialItemsRequestHelper_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_basicItemData := BasicItemData_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_SpecialItemsRequestHelper_2(l_hashMap, l_pageContext) CLASS SpecialItemsRequestHelper
   ::ModifyTable:jinit_ModifyTable_0()
   ::initFields_SpecialItemsRequestHelper()
        Self:f_request := l_pageContext:getRequest_0()
        ::getFormData_0()
   RETURN Self

    
METHOD getFormData_0() CLASS SpecialItemsRequestHelper
        Self:f_id := Self:f_request:getParameter_1( ::f_basicItemData:f_ID )
        Self:f_number := Self:f_request:getParameter_1( ::f_basicItemData:f_NUMBER )
        Self:f_enabled := Self:f_request:getParameter_1( EntryData_jcls():getInstance_0():f_ENABLE )
        Self:f_startTime := Self:f_request:getParameter_1( SpecialItemData_jcls():f_START_TIME )
        Self:f_endTime := Self:f_request:getParameter_1( SpecialItemData_jcls():f_END_TIME )
        Self:f_price := Self:f_request:getParameter_1( ::f_basicItemData:f_PRICE )
        Self:f_timeEntered := Self:f_request:getParameter_1( EntryData_jcls():getInstance_0():f_TIMECREATED )
        Self:f_lastModified := Self:f_request:getParameter_1( EntryData_jcls():getInstance_0():f_LASTMODIFIED )
    RETURN NIL

    
METHOD getHashMap_0() CLASS SpecialItemsRequestHelper
   LOCAL l_values, l_calendar, l_time
        l_values := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_values:put_2( ::f_basicItemData:f_ID, Self:f_id )
        l_values:put_2( ::f_basicItemData:f_NUMBER, Self:f_number )
        l_values:put_2( EntryData_jcls():getInstance_0():f_ENABLE, Self:f_enabled )
        l_values:put_2( SpecialItemData_jcls():f_START_TIME, Self:f_startTime )
        l_values:put_2( SpecialItemData_jcls():f_END_TIME, Self:f_endTime )
        l_values:put_2( ::f_basicItemData:f_PRICE, Self:f_price )
        l_calendar := Calendar_jcls():getInstance_0()
        l_time := String_jcls():newString_1( l_calendar:getTimeInMillis_0():toString_0() )
        l_values:put_2( EntryData_jcls():getInstance_0():f_LASTMODIFIED, l_time )
        RETURN l_values

    
METHOD insert_0() CLASS SpecialItemsRequestHelper
   LOCAL l_calendar, l_time, l_values, l_success, jvrv, jvx := "", jvcN72797, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_calendar := Calendar_jcls():getInstance_0()
            l_time := String_jcls():newString_1( l_calendar:getTimeInMillis_0():toString_0() )
            l_values := BasicArrayListD():jinit_BasicArrayListD_0()
            l_values:add_1( Self:f_id )
            l_values:add_1( Self:f_number )
            l_values:add_1( Self:f_enabled )
            l_values:add_1( Self:f_startTime )
            l_values:add_1( Self:f_endTime )
            l_values:add_1( Self:f_price )
            l_values:add_1( l_time )
            l_values:add_1( l_time )
            SpecialItemsEntityFactory_jcls():getInstance_0():getSpecialItemsEntityInstance_0():insert_1( l_values )
            l_success := ( ( e"Successfully inserted " + Self:f_id ) + e" into items table" )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"insert()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN72797
            IF ValType( jvcN72797 ) != "C"
                jvcN72797 := JR_Caught( jvcN72797 )
                IF JR_InstanceOf( jvcN72797, "Exception" )
                l_e := jvcN72797
            l_error := ( ( e"Failed to insert " + Self:f_id ) + e" into items table" )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"inserts()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN72797 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD delete_0() CLASS SpecialItemsRequestHelper
   LOCAL l_success, jvrv, jvx := "", jvcN73707, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            SpecialItemsEntityFactory_jcls():getInstance_0():getSpecialItemsEntityInstance_0():delete_1( Self:f_id )
            l_success := e"Successfully deleted"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"delete()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN73707
            IF ValType( jvcN73707 ) != "C"
                jvcN73707 := JR_Caught( jvcN73707 )
                IF JR_InstanceOf( jvcN73707, "Exception" )
                l_e := jvcN73707
            l_error := e"Failed to delete"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"delete()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN73707 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD update_0() CLASS SpecialItemsRequestHelper
   LOCAL l_success, l_values, jvrv, jvx := "", jvcN74141, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"Update Successful"
            l_values := ::getHashMap_0()
            SpecialItemsEntityFactory_jcls():getInstance_0():getSpecialItemsEntityInstance_0():update_1( l_values )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( Self:f_id ):append_1( CommonSeps_jcls():getInstance_0():f_SPACE ):append_1( l_success ):toString_0(), Self, e"update()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN74141
            IF ValType( jvcN74141 ) != "C"
                jvcN74141 := JR_Caught( jvcN74141 )
                IF JR_InstanceOf( jvcN74141, "Exception" )
                l_e := jvcN74141
            l_error := ( e"Failed to update: " + Self:f_id )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"update()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN74141 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



