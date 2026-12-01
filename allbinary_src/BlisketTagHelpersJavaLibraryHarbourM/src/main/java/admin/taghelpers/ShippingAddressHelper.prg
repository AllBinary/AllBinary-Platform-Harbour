// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS ShippingAddressHelper INHERIT BasicTable
   VAR f_logUtil
   VAR f_stringUtil
   VAR f_weblisketSession
   VAR f_request
   VAR f_userName
   VAR f_streetAddress
   VAR f_portion
   METHOD initFields_ShippingAddressHelper()
   METHOD jinit_ShippingAddressHelper_2(l_hashMap, l_pageContext)
   METHOD getAddressForm_0()
   METHOD drop_0()
   METHOD create_0()
   METHOD restore_0()
   METHOD backup_0()
   METHOD insert_0()
   METHOD update_0()
   METHOD setToBillingAddress_0()
   METHOD delete_0()
   METHOD set_0()
ENDCLASS

CREATE CLASS ShippingAddressHelper_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ShippingAddressHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ShippingAddressHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ShippingAddressHelper_jstatics
   RETURN Self

METHOD initFields_ShippingAddressHelper() CLASS ShippingAddressHelper
   ShippingAddressHelper_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_stringUtil := StringUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_ShippingAddressHelper_2(l_hashMap, l_pageContext) CLASS ShippingAddressHelper
   ::BasicTable:jinit_BasicTable_0()
   ::initFields_ShippingAddressHelper()
        Self:f_request := l_pageContext:getRequest_0()
        Self:f_weblisketSession := WeblisketSession():jinit_WeblisketSession_2( l_hashMap, l_pageContext )
        Self:f_portion := Portion():jinit_Portion_1( l_hashMap )
        ::getAddressForm_0()
   RETURN Self

    
METHOD getAddressForm_0() CLASS ShippingAddressHelper
        Self:f_userName := Self:f_request:getParameter_1( UserData_jcls():f_USERNAME )
        IF ( Self:f_userName == NIL )
            Self:f_userName := Self:f_request:getParameter_1( WeblisketSessionData_jcls():f_REMOVABLEUSERNAME )
        ENDIF
        Self:f_streetAddress := StreetAddress():jinit_StreetAddress_1( Self:f_request )
    RETURN NIL

    
METHOD drop_0() CLASS ShippingAddressHelper
   LOCAL l_success, jvrv, jvx := "", jvcN73905, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := ShippingAddressesEntity():jinit_ShippingAddressesEntity_1( Self:f_stringUtil:f_EMPTY_STRING ):drop_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, Self:f_commonStrings:f_DROP )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN73905
            IF ValType( jvcN73905 ) != "C"
                jvcN73905 := JR_Caught( jvcN73905 )
                IF JR_InstanceOf( jvcN73905, "Exception" )
                l_e := jvcN73905
            l_error := e"Failed to drop Admin table"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_DROP, l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN73905 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD create_0() CLASS ShippingAddressHelper
   LOCAL l_success, jvrv, jvx := "", jvcN74357, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := ShippingAddressesEntity():jinit_ShippingAddressesEntity_1( Self:f_stringUtil:f_EMPTY_STRING ):createTable_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"create()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN74357
            IF ValType( jvcN74357 ) != "C"
                jvcN74357 := JR_Caught( jvcN74357 )
                IF JR_InstanceOf( jvcN74357, "Exception" )
                l_e := jvcN74357
            l_error := e"Failed to create user table"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"create()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN74357 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD restore_0() CLASS ShippingAddressHelper
   LOCAL l_success, l_result, jvrv, jvx := "", jvcN74779, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"Restore Successful"
            l_result := AbSqlTableUtil_jcls():getInstance_0():restoreTable_2( ShippingAddressesEntity():jinit_ShippingAddressesEntity_1( StringUtil_jcls():getInstance_0():f_EMPTY_STRING ), ::f_portion )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"restore()" )
            ENDIF
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN74779
            IF ValType( jvcN74779 ) != "C"
                jvcN74779 := JR_Caught( jvcN74779 )
                IF JR_InstanceOf( jvcN74779, "Exception" )
                l_e := jvcN74779
            l_error := e"Failed to restore backup"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"restore()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN74779 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD backup_0() CLASS ShippingAddressHelper
   LOCAL l_success, l_result, jvrv, jvx := "", jvcN75278, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"Backup Successful"
            l_result := AbSqlTableUtil_jcls():getInstance_0():backupTable_1( ShippingAddressesEntity():jinit_ShippingAddressesEntity_1( StringUtil_jcls():getInstance_0():f_EMPTY_STRING ) )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"backup()" )
            ENDIF
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN75278
            IF ValType( jvcN75278 ) != "C"
                jvcN75278 := JR_Caught( jvcN75278 )
                IF JR_InstanceOf( jvcN75278, "Exception" )
                l_e := jvcN75278
            l_error := e"Failed to make backup"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"backup()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN75278 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD insert_0() CLASS ShippingAddressHelper
   LOCAL l_success, jvrv, jvx := "", jvcN75769, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"Successfully Added Shipping Address"
            ShippingAddressesEntityFactory_jcls():getInstance_0():getInstance_1( Self:f_weblisketSession:getUserName_0() ):add_1( Self:f_streetAddress )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"insert" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN75769
            IF ValType( jvcN75769 ) != "C"
                jvcN75769 := JR_Caught( jvcN75769 )
                IF JR_InstanceOf( jvcN75769, "Exception" )
                l_e := jvcN75769
            l_error := e"Failed to add Shipping streetAddress"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"insert", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN75769 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD update_0() CLASS ShippingAddressHelper
   LOCAL l_success, jvrv, jvx := "", jvcN76225, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"Successfully Updated Shipping Address"
            ShippingAddressesEntityFactory_jcls():getInstance_0():getInstance_1( Self:f_weblisketSession:getUserName_0() ):update_1( Self:f_streetAddress )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( e"Successfull update of a Users Shipping Address table", Self, e"update()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN76225
            IF ValType( jvcN76225 ) != "C"
                jvcN76225 := JR_Caught( jvcN76225 )
                IF JR_InstanceOf( jvcN76225, "Exception" )
                l_e := jvcN76225
            l_error := e"Failed update of a Users Shipping Address Table"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"update", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN76225 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD setToBillingAddress_0() CLASS ShippingAddressHelper
   LOCAL l_streetAddress, jvrv, jvx := "", jvcN76677, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_streetAddress := BillingAddressesEntityFactory_jcls():getInstance_0():getInstance_1( Self:f_weblisketSession:getUserName_0() ):getDefault_0()
            IF ( l_streetAddress != NIL )
                ShippingAddressesEntityFactory_jcls():getInstance_0():getInstance_1( Self:f_weblisketSession:getUserName_0() ):add_1( l_streetAddress )
            ELSE
                jvrv := e"No Billing Address"
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            jvrv := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN76677
            IF ValType( jvcN76677 ) != "C"
                jvcN76677 := JR_Caught( jvcN76677 )
                IF JR_InstanceOf( jvcN76677, "Exception" )
                l_e := jvcN76677
            l_error := e"Failed Setting Shipping address to Billing Address"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"setToBillingAddress()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN76677 )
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

    
METHOD delete_0() CLASS ShippingAddressHelper
   LOCAL l_success, jvrv, jvx := "", jvcN77135, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"Successfully Removed Shipping Address"
            ShippingAddressesEntityFactory_jcls():getInstance_0():getInstance_1( Self:f_weblisketSession:getUserName_0() ):remove_1( Self:f_streetAddress:getId_0() )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"remove()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN77135
            IF ValType( jvcN77135 ) != "C"
                jvcN77135 := JR_Caught( jvcN77135 )
                IF JR_InstanceOf( jvcN77135, "Exception" )
                l_e := jvcN77135
            l_error := e"Failed to remove Shipping Address"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"remove()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN77135 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD set_0() CLASS ShippingAddressHelper
   LOCAL l_success, jvrv, jvx := "", jvcN77614, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"Successfully Set Shipping Address"
            ShippingAddressesEntityFactory_jcls():getInstance_0():getInstance_1( Self:f_weblisketSession:getUserName_0() ):setDefault_1( Self:f_streetAddress:getId_0() )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"set()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN77614
            IF ValType( jvcN77614 ) != "C"
                jvcN77614 := JR_Caught( jvcN77614 )
                IF JR_InstanceOf( jvcN77614, "Exception" )
                l_e := jvcN77614
            l_error := e"Failed to set Shipping Address"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"set()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN77614 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



