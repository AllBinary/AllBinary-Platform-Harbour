// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS LogHelper INHERIT BasicTable
   VAR f_logUtil
   VAR f_portion
   METHOD initFields_LogHelper()
   METHOD jinit_LogHelper_2(l_hashMap, l_pageContext)
   METHOD drop_0()
   METHOD create_0()
   METHOD restore_0()
   METHOD backup_0()
ENDCLASS

CREATE CLASS LogHelper_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION LogHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LogHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LogHelper_jstatics
   RETURN Self

METHOD initFields_LogHelper() CLASS LogHelper
   LogHelper_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_LogHelper_2(l_hashMap, l_pageContext) CLASS LogHelper
   ::BasicTable:jinit_BasicTable_0()
   ::initFields_LogHelper()
        Self:f_portion := Portion():jinit_Portion_1( l_hashMap )
   RETURN Self

    
METHOD drop_0() CLASS LogHelper
   LOCAL jvrv, jvx := "", jvcN71801, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := LogTableEntityFactory_jcls():getInstance_0():getLogTableEntityInstance_0():dropTable_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71801
            IF ValType( jvcN71801 ) != "C"
                jvcN71801 := JR_Caught( jvcN71801 )
                IF JR_InstanceOf( jvcN71801, "Exception" )
                l_e := jvcN71801
            l_error := e"Failed to drop log table"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_DROP, l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN71801 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD create_0() CLASS LogHelper
   LOCAL jvrv, jvx := "", jvcN72090, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := LogTableEntityFactory_jcls():getInstance_0():getLogTableEntityInstance_0():createTable_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN72090
            IF ValType( jvcN72090 ) != "C"
                jvcN72090 := JR_Caught( jvcN72090 )
                IF JR_InstanceOf( jvcN72090, "Exception" )
                l_e := jvcN72090
            l_error := e"Failed to create new log table"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"create()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN72090 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD restore_0() CLASS LogHelper
   LOCAL l_success, l_logTableEntity, l_result, jvrv, jvx := "", jvcN72364, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"Restore Successful"
            l_logTableEntity := LogTableEntityFactory_jcls():getInstance_0():getLogTableEntityInstance_0()
            l_result := AbSqlTableUtil_jcls():getInstance_0():restoreTable_2( l_logTableEntity, Self:f_portion )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"restore()" )
            ENDIF
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN72364
            IF ValType( jvcN72364 ) != "C"
                jvcN72364 := JR_Caught( jvcN72364 )
                IF JR_InstanceOf( jvcN72364, "Exception" )
                l_e := jvcN72364
            l_error := e"Failed to restore backup"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"restore()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN72364 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD backup_0() CLASS LogHelper
   LOCAL l_success, l_result, jvrv, jvx := "", jvcN72893, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"Backup Successful"
            l_result := AbSqlTableUtil_jcls():getInstance_0():backupTable_1( LogTableEntityFactory_jcls():getInstance_0():getLogTableEntityInstance_0() )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"backup()" )
            ENDIF
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN72893
            IF ValType( jvcN72893 ) != "C"
                jvcN72893 := JR_Caught( jvcN72893 )
                IF JR_InstanceOf( jvcN72893, "Exception" )
                l_e := jvcN72893
            l_error := e"Failed to make backup"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"backup()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN72893 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



