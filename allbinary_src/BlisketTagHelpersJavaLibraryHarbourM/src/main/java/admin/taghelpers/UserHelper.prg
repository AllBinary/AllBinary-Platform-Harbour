// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS UserHelper INHERIT Table
   VAR f_logUtil
   VAR f_hashMap
   VAR f_pageContext
   VAR f_request
   VAR f_path
   VAR f_portion
   METHOD initFields_UserHelper()
   METHOD jinit_UserHelper_2(l_hashMap, l_pageContext)
   METHOD delete_0()
   METHOD insert_0()
   METHOD update_0()
   METHOD drop_0()
   METHOD create_0()
   METHOD restore_0()
   METHOD backup_0()
ENDCLASS

CREATE CLASS UserHelper_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION UserHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UserHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UserHelper_jstatics
   RETURN Self

METHOD initFields_UserHelper() CLASS UserHelper
   UserHelper_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_UserHelper_2(l_hashMap, l_pageContext) CLASS UserHelper
   ::Table:jinit_Table_0()
   ::initFields_UserHelper()
        Self:f_hashMap := l_hashMap
        Self:f_pageContext := l_pageContext
        Self:f_request := l_pageContext:getRequest_0()
        Self:f_path := ( URLGLOBALS_jcls():getMainPath_0() + FREEBLISKET_PATH_GLOBALS_jcls():getInstance_0():f_XSLPATH )
        Self:f_portion := Portion():jinit_Portion_1( l_hashMap )
   RETURN Self

    
METHOD delete_0() CLASS UserHelper
   LOCAL l_requestHashMap, l_userName, l_stringBuffer, l_success, jvrv, jvx := "", jvcN88985, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_requestHashMap := RequestParams():jinit_RequestParams_1( Self:f_request ):toHashMap_0()
            l_userName := UserName():jinit_UserName_1( l_requestHashMap )
            UserEntityFactory_jcls():getInstance_0():deleteWhere_2( UserData_jcls():f_USERNAME, l_userName:get_0() )
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( e"Successfully Removed the user with " )
            l_stringBuffer:append_1( UserData_jcls():f_USERNAME )
            l_stringBuffer:append_1( e"=" )
            l_stringBuffer:append_1( l_userName:get_0() )
            l_stringBuffer:append_1( e" from to the user table" )
            l_success := l_stringBuffer:toString_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"delete()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN88985
            IF ValType( jvcN88985 ) != "C"
                jvcN88985 := JR_Caught( jvcN88985 )
                IF JR_InstanceOf( jvcN88985, "Exception" )
                l_e := jvcN88985
            l_error := ( ( e"Failed to remove user with " + UserData_jcls():f_USERNAME ) + e" from User table" )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"delete()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN88985 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD insert_0() CLASS UserHelper
   LOCAL l_userInterface, l_enable, l_values, l_success, jvrv, jvx := "", jvcN89783, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_userInterface := NewUserFactory_jcls():getInstance_2( Self:f_request, ::f_hashMap )
            l_enable := Self:f_hashMap:get_1( EntryData_jcls():getInstance_0():f_ENABLE )
            IF ( ! StringValidationUtil_jcls():getInstance_0():isEmpty_1( l_enable ) )
                l_userInterface:setEnable_1( l_enable )
            ENDIF
            l_values := l_userInterface:toVector_0()
            UserEntityFactory_jcls():getInstance_0():insert_1( l_values )
            l_success := e"New User Successfully added to the Users Table"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"add()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN89783
            IF ValType( jvcN89783 ) != "C"
                jvcN89783 := JR_Caught( jvcN89783 )
                IF JR_InstanceOf( jvcN89783, "Exception" )
                l_e := jvcN89783
            l_error := e"Failed to add User"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"add()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN89783 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD update_0() CLASS UserHelper
   LOCAL l_user, l_values, l_success, jvrv, jvx := "", jvcN90496, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_user := NewUserFactory_jcls():getInstance_2( Self:f_request, ::f_hashMap )
            l_values := l_user:toHashMap_0()
            UserEntityFactory_jcls():getInstance_0():update_2( l_user:getUserName_0(), l_values )
            l_success := e"New User Successfully added to the Users Table"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"update()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN90496
            IF ValType( jvcN90496 ) != "C"
                jvcN90496 := JR_Caught( jvcN90496 )
                IF JR_InstanceOf( jvcN90496, "Exception" )
                l_e := jvcN90496
            l_error := e"Failed to add User"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"update()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN90496 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD drop_0() CLASS UserHelper
   LOCAL l_success, jvrv, jvx := "", jvcN91043, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := UserEntityFactory_jcls():getInstance_0():dropTable_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPER )
                Self:f_logUtil:putF_3( l_success, Self, Self:f_commonStrings:f_DROP )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN91043
            IF ValType( jvcN91043 ) != "C"
                jvcN91043 := JR_Caught( jvcN91043 )
                IF JR_InstanceOf( jvcN91043, "Exception" )
                l_e := jvcN91043
            l_error := e"Failed to drop user table"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_DROP, l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN91043 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD create_0() CLASS UserHelper
   LOCAL l_success, jvrv, jvx := "", jvcN91477, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := UserEntityFactory_jcls():getInstance_0():createTable_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPER )
                Self:f_logUtil:putF_3( l_success, Self, e"create()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN91477
            IF ValType( jvcN91477 ) != "C"
                jvcN91477 := JR_Caught( jvcN91477 )
                IF JR_InstanceOf( jvcN91477, "Exception" )
                l_e := jvcN91477
            l_error := e"Failed to create user table"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"create()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN91477 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD restore_0() CLASS UserHelper
   LOCAL l_success, l_result, jvrv, jvx := "", jvcN91881, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"Restore Successful"
            l_result := AbSqlTableUtil_jcls():getInstance_0():restoreTable_2( UserEntityFactory_jcls():getInstance_0(), Self:f_portion )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"restore()" )
            ENDIF
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN91881
            IF ValType( jvcN91881 ) != "C"
                jvcN91881 := JR_Caught( jvcN91881 )
                IF JR_InstanceOf( jvcN91881, "Exception" )
                l_e := jvcN91881
            l_error := e"Failed to restore backup"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"restore()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN91881 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD backup_0() CLASS UserHelper
   LOCAL l_success, l_result, jvrv, jvx := "", jvcN92360, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"Restore Successful"
            l_result := AbSqlTableUtil_jcls():getInstance_0():backupTable_1( UserEntityFactory_jcls():getInstance_0() )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPER )
                Self:f_logUtil:putF_3( l_success, Self, e"backup()" )
            ENDIF
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN92360
            IF ValType( jvcN92360 ) != "C"
                jvcN92360 := JR_Caught( jvcN92360 )
                IF JR_InstanceOf( jvcN92360, "Exception" )
                l_e := jvcN92360
            l_error := e"Failed to make backup"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"backup()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN92360 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



