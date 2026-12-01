// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS OrderItemsHelper INHERIT BasicTable
   VAR f_logUtil
   VAR f_portion
   METHOD initFields_OrderItemsHelper()
   METHOD jinit_OrderItemsHelper_2(l_hashMap, l_pageContext)
   METHOD drop_0()
   METHOD create_0()
   METHOD restore_0()
   METHOD backup_0()
ENDCLASS

CREATE CLASS OrderItemsHelper_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION OrderItemsHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OrderItemsHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OrderItemsHelper_jstatics
   RETURN Self

METHOD initFields_OrderItemsHelper() CLASS OrderItemsHelper
   OrderItemsHelper_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_OrderItemsHelper_2(l_hashMap, l_pageContext) CLASS OrderItemsHelper
   ::BasicTable:jinit_BasicTable_0()
   ::initFields_OrderItemsHelper()
        Self:f_portion := Portion():jinit_Portion_1( l_hashMap )
   RETURN Self

    
METHOD drop_0() CLASS OrderItemsHelper
   LOCAL l_success, jvrv, jvx := "", jvcN69855, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := OrderItemsEntityFactory_jcls():getInstance_0():dropTable_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, Self:f_commonStrings:f_DROP )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69855
            IF ValType( jvcN69855 ) != "C"
                jvcN69855 := JR_Caught( jvcN69855 )
                IF JR_InstanceOf( jvcN69855, "Exception" )
                l_e := jvcN69855
            l_error := e"Failed to drop order history table"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_DROP, l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN69855 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD create_0() CLASS OrderItemsHelper
   LOCAL l_success, jvrv, jvx := "", jvcN70289, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := OrderItemsEntityFactory_jcls():getInstance_0():createTable_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"create()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70289
            IF ValType( jvcN70289 ) != "C"
                jvcN70289 := JR_Caught( jvcN70289 )
                IF JR_InstanceOf( jvcN70289, "Exception" )
                l_e := jvcN70289
            l_error := e"Failed to create new order history table"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"create()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN70289 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD restore_0() CLASS OrderItemsHelper
   LOCAL l_success, l_result, jvrv, jvx := "", jvcN70693, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"Restore Successful"
            l_result := AbSqlTableUtil_jcls():getInstance_0():restoreTable_2( OrderItemsEntityFactory_jcls():getInstance_0(), Self:f_portion )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"restore()" )
            ENDIF
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70693
            IF ValType( jvcN70693 ) != "C"
                jvcN70693 := JR_Caught( jvcN70693 )
                IF JR_InstanceOf( jvcN70693, "Exception" )
                l_e := jvcN70693
            l_error := e"Failed to restore backup"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"restore()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN70693 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD backup_0() CLASS OrderItemsHelper
   LOCAL l_success, l_result, jvrv, jvx := "", jvcN71172, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"Restore Successful"
            l_result := AbSqlTableUtil_jcls():getInstance_0():backupTable_1( OrderItemsEntityFactory_jcls():getInstance_0() )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"backup()" )
            ENDIF
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71172
            IF ValType( jvcN71172 ) != "C"
                jvcN71172 := JR_Caught( jvcN71172 )
                IF JR_InstanceOf( jvcN71172, "Exception" )
                l_e := jvcN71172
            l_error := e"Failed to make backup"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"backup()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN71172 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



