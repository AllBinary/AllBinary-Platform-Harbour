// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS BasicGroupItemsRequestHelper INHERIT ModifyTable
   VAR f_logUtil
   VAR f_basicItemData
   VAR f_request
   VAR f_id
   VAR f_itemOne
   VAR f_itemTwo
   VAR f_itemThree
   VAR f_itemFour
   VAR f_itemFive
   VAR f_itemSix
   VAR f_itemSeven
   VAR f_itemEight
   VAR f_itemNine
   VAR f_itemTen
   VAR f_timeEntered
   VAR f_lastModified
   MESSAGE initFields_BasicGroupItemsRequestHelper METHOD jm1()
   MESSAGE jinit_BasicGroupItemsRequestHelper_2 METHOD jm2(l_hashMap, l_pageContext)
   METHOD getFormData_0()
   METHOD getHashMap_0()
   METHOD insert_0()
   METHOD delete_0()
   METHOD update_0()
ENDCLASS

CREATE CLASS BasicGroupItemsRequestHelper_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicGroupItemsRequestHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicGroupItemsRequestHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicGroupItemsRequestHelper_jstatics
   RETURN Self

METHOD jm1() CLASS BasicGroupItemsRequestHelper
   BasicGroupItemsRequestHelper_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_basicItemData := BasicItemData_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2(l_hashMap, l_pageContext) CLASS BasicGroupItemsRequestHelper
   ::ModifyTable:jinit_ModifyTable_0()
   ::initFields_BasicGroupItemsRequestHelper()
        Self:f_request := l_pageContext:getRequest_0()
        ::getFormData_0()
   RETURN Self

    
METHOD getFormData_0() CLASS BasicGroupItemsRequestHelper
        Self:f_id := Self:f_request:getParameter_1( ::f_basicItemData:f_ID )
        Self:f_itemOne := Self:f_request:getParameter_1( BasicGroupItemData_jcls():f_ITEM_ONE )
        Self:f_itemTwo := Self:f_request:getParameter_1( BasicGroupItemData_jcls():f_ITEM_TWO )
        Self:f_itemThree := Self:f_request:getParameter_1( BasicGroupItemData_jcls():f_ITEM_THREE )
        Self:f_itemFour := Self:f_request:getParameter_1( BasicGroupItemData_jcls():f_ITEM_FOUR )
        Self:f_itemFive := Self:f_request:getParameter_1( BasicGroupItemData_jcls():f_ITEM_FIVE )
        Self:f_itemSix := Self:f_request:getParameter_1( BasicGroupItemData_jcls():f_ITEM_SIX )
        Self:f_itemSeven := Self:f_request:getParameter_1( BasicGroupItemData_jcls():f_ITEM_SEVEN )
        Self:f_itemEight := Self:f_request:getParameter_1( BasicGroupItemData_jcls():f_ITEM_EIGHT )
        Self:f_itemNine := Self:f_request:getParameter_1( BasicGroupItemData_jcls():f_ITEM_NINE )
        Self:f_itemTen := Self:f_request:getParameter_1( BasicGroupItemData_jcls():f_ITEM_TEN )
        Self:f_timeEntered := Self:f_request:getParameter_1( EntryData_jcls():getInstance_0():f_TIMECREATED )
        Self:f_lastModified := Self:f_request:getParameter_1( EntryData_jcls():getInstance_0():f_LASTMODIFIED )
    RETURN NIL

    
METHOD getHashMap_0() CLASS BasicGroupItemsRequestHelper
   LOCAL l_values, l_calendar, l_time
        l_values := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_values:put_2( ::f_basicItemData:f_ID, ::f_id )
        l_values:put_2( BasicGroupItemData_jcls():f_ITEM_ONE, Self:f_itemOne )
        l_values:put_2( BasicGroupItemData_jcls():f_ITEM_TWO, Self:f_itemTwo )
        l_values:put_2( BasicGroupItemData_jcls():f_ITEM_THREE, Self:f_itemThree )
        l_values:put_2( BasicGroupItemData_jcls():f_ITEM_FOUR, Self:f_itemFour )
        l_values:put_2( BasicGroupItemData_jcls():f_ITEM_FIVE, Self:f_itemFive )
        l_values:put_2( BasicGroupItemData_jcls():f_ITEM_SIX, Self:f_itemSix )
        l_values:put_2( BasicGroupItemData_jcls():f_ITEM_SEVEN, Self:f_itemSeven )
        l_values:put_2( BasicGroupItemData_jcls():f_ITEM_EIGHT, Self:f_itemEight )
        l_values:put_2( BasicGroupItemData_jcls():f_ITEM_NINE, Self:f_itemNine )
        l_values:put_2( BasicGroupItemData_jcls():f_ITEM_TEN, Self:f_itemTen )
        l_calendar := Calendar_jcls():getInstance_0()
        l_time := String_jcls():newString_1( l_calendar:getTimeInMillis_0():toString_0() )
        l_values:put_2( EntryData_jcls():getInstance_0():f_LASTMODIFIED, l_time )
        RETURN l_values

    
METHOD insert_0() CLASS BasicGroupItemsRequestHelper
   LOCAL l_calendar, l_time, l_values, l_success, jvrv, jvx := "", jvcN73533, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_calendar := Calendar_jcls():getInstance_0()
            l_time := String_jcls():newString_1( l_calendar:getTimeInMillis_0():toString_0() )
            l_values := BasicArrayListD():jinit_BasicArrayListD_0()
            l_values:add_1( Self:f_id )
            l_values:add_1( Self:f_itemOne )
            l_values:add_1( Self:f_itemTwo )
            l_values:add_1( Self:f_itemThree )
            l_values:add_1( Self:f_itemFour )
            l_values:add_1( Self:f_itemFive )
            l_values:add_1( Self:f_itemSix )
            l_values:add_1( Self:f_itemSeven )
            l_values:add_1( Self:f_itemEight )
            l_values:add_1( Self:f_itemNine )
            l_values:add_1( Self:f_itemTen )
            l_values:add_1( l_time )
            l_values:add_1( l_time )
            BasicGroupItemsEntityFactory_jcls():getInstance_0():getBasicGroupItemsEntityInstance_0():insert_1( l_values )
            l_success := ( ( e"Successfully inserted " + Self:f_id ) + e" into items table" )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"insert()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN73533
            IF ValType( jvcN73533 ) != "C"
                jvcN73533 := JR_Caught( jvcN73533 )
                IF JR_InstanceOf( jvcN73533, "Exception" )
                l_e := jvcN73533
            l_error := ( ( e"Failed to insert " + Self:f_id ) + e" into items table" )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"inserts()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN73533 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD delete_0() CLASS BasicGroupItemsRequestHelper
   LOCAL l_success, jvrv, jvx := "", jvcN74613, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            BasicGroupItemsEntityFactory_jcls():getInstance_0():getBasicGroupItemsEntityInstance_0():delete_1( Self:f_id )
            l_success := e"Successfully deleted"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"delete()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN74613
            IF ValType( jvcN74613 ) != "C"
                jvcN74613 := JR_Caught( jvcN74613 )
                IF JR_InstanceOf( jvcN74613, "Exception" )
                l_e := jvcN74613
            l_error := e"Failed to delete"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"delete()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN74613 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD update_0() CLASS BasicGroupItemsRequestHelper
   LOCAL l_success, l_values, jvrv, jvx := "", jvcN75047, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"Update Pricing Successful"
            l_values := ::getHashMap_0()
            BasicGroupItemsEntityFactory_jcls():getInstance_0():getBasicGroupItemsEntityInstance_0():update_1( l_values )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( Self:f_id ):append_1( CommonSeps_jcls():getInstance_0():f_SPACE ):append_1( l_success ):toString_0(), Self, e"update()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN75047
            IF ValType( jvcN75047 ) != "C"
                jvcN75047 := JR_Caught( jvcN75047 )
                IF JR_InstanceOf( jvcN75047, "Exception" )
                l_e := jvcN75047
            l_error := ( e"Failed to update: " + Self:f_id )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"update()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN75047 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



