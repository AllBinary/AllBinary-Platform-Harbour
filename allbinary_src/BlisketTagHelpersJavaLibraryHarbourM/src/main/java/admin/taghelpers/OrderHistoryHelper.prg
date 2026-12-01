// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS OrderHistoryHelper INHERIT BasicTable
   VAR f_logUtil
   VAR f_portion
   METHOD initFields_OrderHistoryHelper()
   METHOD jinit_OrderHistoryHelper_2(l_hashMap, l_pageContext)
   METHOD drop_0()
   METHOD create_0()
   METHOD restore_0()
   METHOD backup_0()
ENDCLASS

CREATE CLASS OrderHistoryHelper_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION OrderHistoryHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OrderHistoryHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OrderHistoryHelper_jstatics
   RETURN Self

METHOD initFields_OrderHistoryHelper() CLASS OrderHistoryHelper
   OrderHistoryHelper_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_OrderHistoryHelper_2(l_hashMap, l_pageContext) CLASS OrderHistoryHelper
   ::BasicTable:jinit_BasicTable_0()
   ::initFields_OrderHistoryHelper()
        Self:f_portion := Portion():jinit_Portion_1( l_hashMap )
   RETURN Self

    
METHOD drop_0() CLASS OrderHistoryHelper
   LOCAL l_success, jvrv, jvx := "", jvcN70834, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := OrderHistoryEntityFactory_jcls():getInstance_0():dropTable_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, Self:f_commonStrings:f_DROP )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70834
            IF ValType( jvcN70834 ) != "C"
                jvcN70834 := JR_Caught( jvcN70834 )
                IF JR_InstanceOf( jvcN70834, "Exception" )
                l_e := jvcN70834
            l_error := e"Failed to drop order history table"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_DROP, l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN70834 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD create_0() CLASS OrderHistoryHelper
   LOCAL l_success, jvrv, jvx := "", jvcN71268, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := OrderHistoryEntityFactory_jcls():getInstance_0():createTable_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"create()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71268
            IF ValType( jvcN71268 ) != "C"
                jvcN71268 := JR_Caught( jvcN71268 )
                IF JR_InstanceOf( jvcN71268, "Exception" )
                l_e := jvcN71268
            l_error := e"Failed to create new order history table"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"create()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN71268 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD restore_0() CLASS OrderHistoryHelper
   LOCAL l_success, l_result, jvrv, jvx := "", jvcN71672, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"Restore Successful"
            l_result := AbSqlTableUtil_jcls():getInstance_0():restoreTable_2( OrderHistoryEntityFactory_jcls():getInstance_0(), Self:f_portion )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"restore()" )
            ENDIF
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71672
            IF ValType( jvcN71672 ) != "C"
                jvcN71672 := JR_Caught( jvcN71672 )
                IF JR_InstanceOf( jvcN71672, "Exception" )
                l_e := jvcN71672
            l_error := e"Failed to restore backup"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"restore()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN71672 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD backup_0() CLASS OrderHistoryHelper
   LOCAL l_success, l_result, jvrv, jvx := "", jvcN72151, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"Restore Successful"
            l_result := AbSqlTableUtil_jcls():getInstance_0():backupTable_1( OrderHistoryEntityFactory_jcls():getInstance_0() )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"backup()" )
            ENDIF
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN72151
            IF ValType( jvcN72151 ) != "C"
                jvcN72151 := JR_Caught( jvcN72151 )
                IF JR_InstanceOf( jvcN72151, "Exception" )
                l_e := jvcN72151
            l_error := e"Failed to make backup"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"backup()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN72151 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



