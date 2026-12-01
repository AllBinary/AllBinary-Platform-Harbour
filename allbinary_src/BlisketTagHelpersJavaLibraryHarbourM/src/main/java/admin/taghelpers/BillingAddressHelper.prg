// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS BillingAddressHelper INHERIT Table
   VAR f_logUtil
   VAR f_stringUtil
   VAR f_weblisketSession
   VAR f_request
   VAR f_userName
   VAR f_streetAddress
   VAR f_portion
   METHOD initFields_BillingAddressHelper()
   METHOD jinit_BillingAddressHelper_2(l_hashMap, l_pageContext)
   METHOD getAddressForm_0()
   METHOD drop_0()
   METHOD create_0()
   METHOD restore_0()
   METHOD backup_0()
   METHOD insert_0()
   METHOD update_0()
   METHOD setToShippingAddress_0()
   METHOD delete_0()
   METHOD set_0()
ENDCLASS

CREATE CLASS BillingAddressHelper_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BillingAddressHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BillingAddressHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BillingAddressHelper_jstatics
   RETURN Self

METHOD initFields_BillingAddressHelper() CLASS BillingAddressHelper
   BillingAddressHelper_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_stringUtil := StringUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_BillingAddressHelper_2(l_hashMap, l_pageContext) CLASS BillingAddressHelper
   ::Table:jinit_Table_0()
   ::initFields_BillingAddressHelper()
        Self:f_request := l_pageContext:getRequest_0()
        Self:f_weblisketSession := WeblisketSession():jinit_WeblisketSession_2( l_hashMap, l_pageContext )
        Self:f_portion := Portion():jinit_Portion_1( l_hashMap )
        ::getAddressForm_0()
   RETURN Self

    
METHOD getAddressForm_0() CLASS BillingAddressHelper
        Self:f_userName := Self:f_request:getParameter_1( UserData_jcls():f_USERNAME )
        IF ( Self:f_userName == NIL )
            Self:f_userName := Self:f_request:getParameter_1( WeblisketSessionData_jcls():f_REMOVABLEUSERNAME )
        ENDIF
        Self:f_streetAddress := StreetAddress():jinit_StreetAddress_1( Self:f_request )
    RETURN NIL

    
METHOD drop_0() CLASS BillingAddressHelper
   LOCAL l_success, jvrv, jvx := "", jvcN90577, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := BillingAddressesEntity():jinit_BillingAddressesEntity_1( Self:f_stringUtil:f_EMPTY_STRING ):drop_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, Self:f_commonStrings:f_DROP )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN90577
            IF ValType( jvcN90577 ) != "C"
                jvcN90577 := JR_Caught( jvcN90577 )
                IF JR_InstanceOf( jvcN90577, "Exception" )
                l_e := jvcN90577
            l_error := e"Failed to drop Admin table"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_DROP, l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN90577 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD create_0() CLASS BillingAddressHelper
   LOCAL l_success, jvrv, jvx := "", jvcN91029, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := BillingAddressesEntity():jinit_BillingAddressesEntity_1( Self:f_stringUtil:f_EMPTY_STRING ):createTable_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"create()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN91029
            IF ValType( jvcN91029 ) != "C"
                jvcN91029 := JR_Caught( jvcN91029 )
                IF JR_InstanceOf( jvcN91029, "Exception" )
                l_e := jvcN91029
            l_error := e"Failed to create user table"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"create()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN91029 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD restore_0() CLASS BillingAddressHelper
   LOCAL l_success, l_billingAddressesEntity, l_result, jvrv, jvx := "", jvcN91451, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"Restore Successful"
            l_billingAddressesEntity := BillingAddressesEntity():jinit_BillingAddressesEntity_1( StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
            l_result := AbSqlTableUtil_jcls():getInstance_0():restoreTable_2( l_billingAddressesEntity, Self:f_portion )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"restore()" )
            ENDIF
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN91451
            IF ValType( jvcN91451 ) != "C"
                jvcN91451 := JR_Caught( jvcN91451 )
                IF JR_InstanceOf( jvcN91451, "Exception" )
                l_e := jvcN91451
            l_error := e"Failed to restore backup"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"restore()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN91451 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD backup_0() CLASS BillingAddressHelper
   LOCAL l_success, l_result, jvrv, jvx := "", jvcN91995, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"Backup Successful"
            l_result := AbSqlTableUtil_jcls():getInstance_0():backupTable_1( BillingAddressesEntity():jinit_BillingAddressesEntity_1( StringUtil_jcls():getInstance_0():f_EMPTY_STRING ) )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"backup()" )
            ENDIF
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN91995
            IF ValType( jvcN91995 ) != "C"
                jvcN91995 := JR_Caught( jvcN91995 )
                IF JR_InstanceOf( jvcN91995, "Exception" )
                l_e := jvcN91995
            l_error := e"Failed to make backup"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"backup()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN91995 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD insert_0() CLASS BillingAddressHelper
   LOCAL l_success, jvrv, jvx := "", jvcN92486, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"Successfully Added Billing Address"
            BillingAddressesEntityFactory_jcls():getInstance_0():getInstance_1( Self:f_weblisketSession:getUserName_0() ):add_1( Self:f_streetAddress )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"add()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN92486
            IF ValType( jvcN92486 ) != "C"
                jvcN92486 := JR_Caught( jvcN92486 )
                IF JR_InstanceOf( jvcN92486, "Exception" )
                l_e := jvcN92486
            l_error := e"Failed to add Billing Address"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"add()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN92486 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD update_0() CLASS BillingAddressHelper
   LOCAL l_success, jvrv, jvx := "", jvcN92942, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"Successfully Updated Billing Address"
            BillingAddressesEntityFactory_jcls():getInstance_0():getInstance_1( Self:f_weblisketSession:getUserName_0() ):update_1( Self:f_streetAddress )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( e"Successfull update of a user Billing Address table", Self, e"update()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN92942
            IF ValType( jvcN92942 ) != "C"
                jvcN92942 := JR_Caught( jvcN92942 )
                IF JR_InstanceOf( jvcN92942, "Exception" )
                l_e := jvcN92942
            l_error := e"Failed update of a User Billing Address Table"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"update()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN92942 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD setToShippingAddress_0() CLASS BillingAddressHelper
   LOCAL l_shippingAddressesEntityFactory, l_streetAddress, jvrv, jvx := "", jvcN93394, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_shippingAddressesEntityFactory := ShippingAddressesEntityFactory_jcls():getInstance_0()
            l_streetAddress := l_shippingAddressesEntityFactory:getInstance_1( Self:f_weblisketSession:getUserName_0() ):getDefault_0()
            IF ( l_streetAddress != NIL )
                l_shippingAddressesEntityFactory:getInstance_1( Self:f_weblisketSession:getUserName_0() ):add_1( l_streetAddress )
            ELSE
                jvrv := e"No Shipping Address"
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            jvrv := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN93394
            IF ValType( jvcN93394 ) != "C"
                jvcN93394 := JR_Caught( jvcN93394 )
                IF JR_InstanceOf( jvcN93394, "Exception" )
                l_e := jvcN93394
            l_error := e"Failed to Set Billing address to Shipping Address"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"setToShippingAddress()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN93394 )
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

    
METHOD delete_0() CLASS BillingAddressHelper
   LOCAL l_success, jvrv, jvx := "", jvcN93879, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"Successfully Removed Billing Address"
            BillingAddressesEntityFactory_jcls():getInstance_0():getInstance_1( Self:f_weblisketSession:getUserName_0() ):remove_1( Self:f_streetAddress:getId_0() )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"delete()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN93879
            IF ValType( jvcN93879 ) != "C"
                jvcN93879 := JR_Caught( jvcN93879 )
                IF JR_InstanceOf( jvcN93879, "Exception" )
                l_e := jvcN93879
            l_error := e"Failed to remove Billing Address"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"delete()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN93879 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD set_0() CLASS BillingAddressHelper
   LOCAL l_success, jvrv, jvx := "", jvcN94358, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"Successfully Set Billing Address"
            BillingAddressesEntityFactory_jcls():getInstance_0():getInstance_1( Self:f_weblisketSession:getUserName_0() ):setDefault_1( Self:f_streetAddress:getId_0() )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"set()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN94358
            IF ValType( jvcN94358 ) != "C"
                jvcN94358 := JR_Caught( jvcN94358 )
                IF JR_InstanceOf( jvcN94358, "Exception" )
                l_e := jvcN94358
            l_error := e"Failed to set billing Address"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"set()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN94358 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



