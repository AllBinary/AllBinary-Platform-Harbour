// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS InventoryHelper INHERIT BasicTable
   VAR f_logUtil
   VAR f_portion
   METHOD initFields_InventoryHelper()
   METHOD jinit_InventoryHelper_2(l_hashMap, l_pageContext)
   METHOD drop_0()
   METHOD create_0()
   METHOD restore_0()
   METHOD backup_0()
ENDCLASS

CREATE CLASS InventoryHelper_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InventoryHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InventoryHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InventoryHelper_jstatics
   RETURN Self

METHOD initFields_InventoryHelper() CLASS InventoryHelper
   InventoryHelper_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_InventoryHelper_2(l_hashMap, l_pageContext) CLASS InventoryHelper
   ::BasicTable:jinit_BasicTable_0()
   ::initFields_InventoryHelper()
        Self:f_portion := Portion():jinit_Portion_1( l_hashMap )
   RETURN Self

    
METHOD drop_0() CLASS InventoryHelper
   LOCAL l_success, jvrv, jvx := "", jvcN70728, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := InventoryEntityFactory_jcls():getInstance_0():getInventoryEntityInstance_0():dropTable_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, Self:f_commonStrings:f_DROP )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70728
            IF ValType( jvcN70728 ) != "C"
                jvcN70728 := JR_Caught( jvcN70728 )
                IF JR_InstanceOf( jvcN70728, "Exception" )
                l_e := jvcN70728
            l_error := e"Failed to drop inventory table"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_DROP, l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN70728 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD create_0() CLASS InventoryHelper
   LOCAL l_success, jvrv, jvx := "", jvcN71170, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := InventoryEntityFactory_jcls():getInstance_0():getInventoryEntityInstance_0():createTable_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"create()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71170
            IF ValType( jvcN71170 ) != "C"
                jvcN71170 := JR_Caught( jvcN71170 )
                IF JR_InstanceOf( jvcN71170, "Exception" )
                l_e := jvcN71170
            l_error := e"Failed to create new inventory table"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"create()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN71170 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD restore_0() CLASS InventoryHelper
   LOCAL l_success, l_result, jvrv, jvx := "", jvcN71582, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"Restore Successful"
            l_result := AbSqlTableUtil_jcls():getInstance_0():restoreTable_2( InventoryEntityFactory_jcls():getInstance_0():getInventoryEntityInstance_0(), Self:f_portion )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"restore()" )
            ENDIF
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71582
            IF ValType( jvcN71582 ) != "C"
                jvcN71582 := JR_Caught( jvcN71582 )
                IF JR_InstanceOf( jvcN71582, "Exception" )
                l_e := jvcN71582
            l_error := e"Failed to restore backup"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"restore()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN71582 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD backup_0() CLASS InventoryHelper
   LOCAL l_success, l_result, jvrv, jvx := "", jvcN72069, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"Backup Successful"
            l_result := AbSqlTableUtil_jcls():getInstance_0():backupTable_1( InventoryEntityFactory_jcls():getInstance_0():getInventoryEntityInstance_0() )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"backup()" )
            ENDIF
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN72069
            IF ValType( jvcN72069 ) != "C"
                jvcN72069 := JR_Caught( jvcN72069 )
                IF JR_InstanceOf( jvcN72069, "Exception" )
                l_e := jvcN72069
            l_error := e"Failed to make backup"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"backup()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN72069 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



