// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS XmlOptionItemsRequestHelper INHERIT ModifyTable
   VAR f_logUtil
   VAR f_basicItemData
   VAR f_request
   VAR f_id
   VAR f_xmlFileStatus
   VAR f_optionXmlFile
   VAR f_timeEntered
   VAR f_lastModified
   MESSAGE initFields_XmlOptionItemsRequestHelper METHOD jm1()
   METHOD jinit_XmlOptionItemsRequestHelper_2(l_hashMap, l_pageContext)
   METHOD getFormData_0()
   METHOD getHashMap_0()
   METHOD insert_0()
   METHOD delete_0()
   METHOD update_0()
ENDCLASS

CREATE CLASS XmlOptionItemsRequestHelper_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION XmlOptionItemsRequestHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := XmlOptionItemsRequestHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS XmlOptionItemsRequestHelper_jstatics
   RETURN Self

METHOD jm1() CLASS XmlOptionItemsRequestHelper
   XmlOptionItemsRequestHelper_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_basicItemData := BasicItemData_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_XmlOptionItemsRequestHelper_2(l_hashMap, l_pageContext) CLASS XmlOptionItemsRequestHelper
   ::ModifyTable:jinit_ModifyTable_0()
   ::initFields_XmlOptionItemsRequestHelper()
        Self:f_request := l_pageContext:getRequest_0()
        ::getFormData_0()
   RETURN Self

    
METHOD getFormData_0() CLASS XmlOptionItemsRequestHelper
        Self:f_id := Self:f_request:getParameter_1( ::f_basicItemData:f_ID )
        Self:f_xmlFileStatus := Self:f_request:getParameter_1( XmlOptionItemData_jcls():f_XML_FILE_STATUS )
        Self:f_optionXmlFile := Self:f_request:getParameter_1( XmlOptionItemData_jcls():f_OPTION_XML_FILE )
        Self:f_timeEntered := Self:f_request:getParameter_1( EntryData_jcls():getInstance_0():f_TIMECREATED )
        Self:f_lastModified := Self:f_request:getParameter_1( EntryData_jcls():getInstance_0():f_LASTMODIFIED )
    RETURN NIL

    
METHOD getHashMap_0() CLASS XmlOptionItemsRequestHelper
   LOCAL l_values, l_calendar, l_time
        l_values := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_values:put_2( ::f_basicItemData:f_ID, Self:f_id )
        l_values:put_2( XmlOptionItemData_jcls():f_XML_FILE_STATUS, Self:f_xmlFileStatus )
        l_values:put_2( XmlOptionItemData_jcls():f_OPTION_XML_FILE, Self:f_optionXmlFile )
        l_calendar := Calendar_jcls():getInstance_0()
        l_time := String_jcls():newString_1( l_calendar:getTimeInMillis_0():toString_0() )
        l_values:put_2( EntryData_jcls():getInstance_0():f_LASTMODIFIED, l_time )
        RETURN l_values

    
METHOD insert_0() CLASS XmlOptionItemsRequestHelper
   LOCAL l_calendar, l_time, l_values, l_success, jvrv, jvx := "", jvcN72352, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_calendar := Calendar_jcls():getInstance_0()
            l_time := String_jcls():newString_1( l_calendar:getTimeInMillis_0():toString_0() )
            l_values := BasicArrayListD():jinit_BasicArrayListD_0()
            l_values:add_1( Self:f_id )
            l_values:add_1( Self:f_xmlFileStatus )
            l_values:add_1( Self:f_optionXmlFile )
            l_values:add_1( l_time )
            l_values:add_1( l_time )
            XmlOptionItemsEntityFactory_jcls():getInstance_0():getXmlOptionItemsEntityInstance_0():insert_1( l_values )
            l_success := ( ( e"Successfully inserted " + Self:f_id ) + e" into items table" )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"insert()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN72352
            IF ValType( jvcN72352 ) != "C"
                jvcN72352 := JR_Caught( jvcN72352 )
                IF JR_InstanceOf( jvcN72352, "Exception" )
                l_e := jvcN72352
            l_error := ( ( e"Failed to insert " + Self:f_id ) + e" into items table" )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"inserts()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN72352 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD delete_0() CLASS XmlOptionItemsRequestHelper
   LOCAL l_success, jvrv, jvx := "", jvcN73160, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            XmlOptionItemsEntityFactory_jcls():getInstance_0():getXmlOptionItemsEntityInstance_0():delete_1( Self:f_id )
            l_success := e"Successfully deleted"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"delete()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN73160
            IF ValType( jvcN73160 ) != "C"
                jvcN73160 := JR_Caught( jvcN73160 )
                IF JR_InstanceOf( jvcN73160, "Exception" )
                l_e := jvcN73160
            l_error := e"Failed to delete"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"delete()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN73160 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD update_0() CLASS XmlOptionItemsRequestHelper
   LOCAL l_success, l_values, jvrv, jvx := "", jvcN73594, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"Update Successful"
            l_values := ::getHashMap_0()
            XmlOptionItemsEntityFactory_jcls():getInstance_0():getXmlOptionItemsEntityInstance_0():update_1( l_values )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( Self:f_id ):append_1( CommonSeps_jcls():getInstance_0():f_SPACE ):append_1( l_success ):toString_0(), Self, e"update()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN73594
            IF ValType( jvcN73594 ) != "C"
                jvcN73594 := JR_Caught( jvcN73594 )
                IF JR_InstanceOf( jvcN73594, "Exception" )
                l_e := jvcN73594
            l_error := ( e"Failed to update: " + Self:f_id )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"update()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN73594 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



