// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS CustomItemsRequestHelper INHERIT ModifyTable
   VAR f_logUtil
   VAR f_basicItemData
   VAR f_request
   VAR f_id
   VAR f_className
   VAR f_packageName
   VAR f_timeEntered
   VAR f_lastModified
   METHOD initFields_CustomItemsRequestHelper()
   METHOD jinit_CustomItemsRequestHelper_2(l_hashMap, l_pageContext)
   METHOD getFormData_0()
   METHOD getHashMap_0()
   METHOD insert_0()
   METHOD delete_0()
   METHOD update_0()
ENDCLASS

CREATE CLASS CustomItemsRequestHelper_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CustomItemsRequestHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CustomItemsRequestHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CustomItemsRequestHelper_jstatics
   RETURN Self

METHOD initFields_CustomItemsRequestHelper() CLASS CustomItemsRequestHelper
   CustomItemsRequestHelper_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_basicItemData := BasicItemData_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_CustomItemsRequestHelper_2(l_hashMap, l_pageContext) CLASS CustomItemsRequestHelper
   ::ModifyTable:jinit_ModifyTable_0()
   ::initFields_CustomItemsRequestHelper()
        Self:f_request := l_pageContext:getRequest_0()
        ::getFormData_0()
   RETURN Self

    
METHOD getFormData_0() CLASS CustomItemsRequestHelper
        Self:f_id := Self:f_request:getParameter_1( ::f_basicItemData:f_ID )
        Self:f_className := Self:f_request:getParameter_1( DynamicObjectData_jcls():f_NAME )
        Self:f_packageName := Self:f_request:getParameter_1( CustomItemData_jcls():f_PACKAGE )
        Self:f_timeEntered := Self:f_request:getParameter_1( EntryData_jcls():getInstance_0():f_TIMECREATED )
        Self:f_lastModified := Self:f_request:getParameter_1( EntryData_jcls():getInstance_0():f_LASTMODIFIED )
    RETURN NIL

    
METHOD getHashMap_0() CLASS CustomItemsRequestHelper
   LOCAL l_values, l_calendar, l_time
        l_values := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_values:put_2( ::f_basicItemData:f_ID, Self:f_id )
        l_values:put_2( DynamicObjectData_jcls():f_NAME, Self:f_className )
        l_values:put_2( CustomItemData_jcls():f_PACKAGE, Self:f_packageName )
        l_calendar := Calendar_jcls():getInstance_0()
        l_time := String_jcls():newString_1( l_calendar:getTimeInMillis_0():toString_0() )
        l_values:put_2( EntryData_jcls():getInstance_0():f_LASTMODIFIED, l_time )
        RETURN l_values

    
METHOD insert_0() CLASS CustomItemsRequestHelper
   LOCAL l_calendar, l_time, l_values, l_success, jvrv, jvx := "", jvcN72388, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_calendar := Calendar_jcls():getInstance_0()
            l_time := String_jcls():newString_1( l_calendar:getTimeInMillis_0():toString_0() )
            l_values := BasicArrayListD():jinit_BasicArrayListD_0()
            l_values:add_1( Self:f_id )
            l_values:add_1( Self:f_className )
            l_values:add_1( Self:f_packageName )
            l_values:add_1( l_time )
            l_values:add_1( l_time )
            CustomItemsEntityFactory_jcls():getInstance_0():getCustomItemsEntityInstance_0():insert_1( l_values )
            l_success := ( ( e"Successfully inserted " + Self:f_id ) + e" into items table" )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"insert()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN72388
            IF ValType( jvcN72388 ) != "C"
                jvcN72388 := JR_Caught( jvcN72388 )
                IF JR_InstanceOf( jvcN72388, "Exception" )
                l_e := jvcN72388
            l_error := ( ( e"Failed to insert " + Self:f_id ) + e" into items table" )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"inserts()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN72388 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD delete_0() CLASS CustomItemsRequestHelper
   LOCAL l_success, jvrv, jvx := "", jvcN73196, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            CustomItemsEntityFactory_jcls():getInstance_0():getCustomItemsEntityInstance_0():delete_1( Self:f_id )
            l_success := e"Successfully deleted"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"delete()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN73196
            IF ValType( jvcN73196 ) != "C"
                jvcN73196 := JR_Caught( jvcN73196 )
                IF JR_InstanceOf( jvcN73196, "Exception" )
                l_e := jvcN73196
            l_error := e"Failed to delete"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"delete()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN73196 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD update_0() CLASS CustomItemsRequestHelper
   LOCAL l_success, l_values, jvrv, jvx := "", jvcN73630, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"Update Pricing Successful"
            l_values := ::getHashMap_0()
            CustomItemsEntityFactory_jcls():getInstance_0():getCustomItemsEntityInstance_0():update_1( l_values )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( Self:f_id ):append_1( CommonSeps_jcls():getInstance_0():f_SPACE ):append_1( l_success ):toString_0(), Self, e"update()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN73630
            IF ValType( jvcN73630 ) != "C"
                jvcN73630 := JR_Caught( jvcN73630 )
                IF JR_InstanceOf( jvcN73630, "Exception" )
                l_e := jvcN73630
            l_error := ( e"Failed to update: " + Self:f_id )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"update()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN73630 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



