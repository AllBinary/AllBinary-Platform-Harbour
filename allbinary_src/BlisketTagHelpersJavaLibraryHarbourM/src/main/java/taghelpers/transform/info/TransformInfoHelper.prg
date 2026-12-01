// Generated Code Do Not Modify
// package taghelpers.transform.info
#include "hbclass.ch"

CREATE CLASS TransformInfoHelper INHERIT BasicTable
   VAR f_logUtil
   VAR f_portion
   METHOD initFields_TransformInfoHelper()
   METHOD jinit_TransformInfoHelper_2(l_hashMap, l_pageContext)
   METHOD drop_0()
   METHOD create_0()
   METHOD restore_0()
   METHOD backup_0()
ENDCLASS

CREATE CLASS TransformInfoHelper_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TransformInfoHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TransformInfoHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TransformInfoHelper_jstatics
   RETURN Self

METHOD initFields_TransformInfoHelper() CLASS TransformInfoHelper
   TransformInfoHelper_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_TransformInfoHelper_2(l_hashMap, l_pageContext) CLASS TransformInfoHelper
   ::BasicTable:jinit_BasicTable_0()
   ::initFields_TransformInfoHelper()
        Self:f_portion := Portion():jinit_Portion_1( l_hashMap )
   RETURN Self

    
METHOD drop_0() CLASS TransformInfoHelper
   LOCAL jvrv, jvx := "", jvcN69894, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := TransformInfoEntityBuilder_jcls():getInstance_0():dropTable_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69894
            IF ValType( jvcN69894 ) != "C"
                jvcN69894 := JR_Caught( jvcN69894 )
                IF JR_InstanceOf( jvcN69894, "Exception" )
                l_e := jvcN69894
            l_error := e"Failed to drop view info table"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_DROP, l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN69894 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD create_0() CLASS TransformInfoHelper
   LOCAL jvrv, jvx := "", jvcN70175, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := TransformInfoEntityBuilder_jcls():getInstance_0():createTable_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70175
            IF ValType( jvcN70175 ) != "C"
                jvcN70175 := JR_Caught( jvcN70175 )
                IF JR_InstanceOf( jvcN70175, "Exception" )
                l_e := jvcN70175
            l_error := e"Failed to create view info table"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"create()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN70175 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD restore_0() CLASS TransformInfoHelper
   LOCAL l_success, l_result, jvrv, jvx := "", jvcN70441, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"Restore Successful"
            l_result := AbSqlTableUtil_jcls():getInstance_0():restoreTable_2( TransformInfoEntityBuilder_jcls():getInstance_0(), Self:f_portion )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"restore()" )
            ENDIF
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70441
            IF ValType( jvcN70441 ) != "C"
                jvcN70441 := JR_Caught( jvcN70441 )
                IF JR_InstanceOf( jvcN70441, "Exception" )
                l_e := jvcN70441
            l_error := e"Failed to restore backup"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"restore()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN70441 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD backup_0() CLASS TransformInfoHelper
   LOCAL l_success, l_result, jvrv, jvx := "", jvcN70920, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"Backup Successful"
            l_result := AbSqlTableUtil_jcls():getInstance_0():backupTable_1( TransformInfoEntityBuilder_jcls():getInstance_0() )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"backup()" )
            ENDIF
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70920
            IF ValType( jvcN70920 ) != "C"
                jvcN70920 := JR_Caught( jvcN70920 )
                IF JR_InstanceOf( jvcN70920, "Exception" )
                l_e := jvcN70920
            l_error := e"Failed to make backup"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"backup()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN70920 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



