// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS WorkFlowHelper INHERIT BasicTable
   VAR f_logUtil
   VAR f_hashMap
   VAR f_pageContext
   VAR f_portion
   METHOD initFields_WorkFlowHelper()
   METHOD jinit_WorkFlowHelper_2(l_hashMap, l_pageContext)
   METHOD drop_0()
   METHOD create_0()
   METHOD restore_0()
   METHOD backup_0()
ENDCLASS

CREATE CLASS WorkFlowHelper_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION WorkFlowHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := WorkFlowHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS WorkFlowHelper_jstatics
   RETURN Self

METHOD initFields_WorkFlowHelper() CLASS WorkFlowHelper
   WorkFlowHelper_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_WorkFlowHelper_2(l_hashMap, l_pageContext) CLASS WorkFlowHelper
   ::BasicTable:jinit_BasicTable_0()
   ::initFields_WorkFlowHelper()
        Self:f_hashMap := l_hashMap
        Self:f_pageContext := l_pageContext
        Self:f_portion := Portion():jinit_Portion_1( l_hashMap )
   RETURN Self

    
METHOD drop_0() CLASS WorkFlowHelper
   LOCAL jvrv, jvx := "", jvcN70011, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := WorkFlowEntityFactory_jcls():getInstance_0():create2_0():dropTable_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70011
            IF ValType( jvcN70011 ) != "C"
                jvcN70011 := JR_Caught( jvcN70011 )
                IF JR_InstanceOf( jvcN70011, "Exception" )
                l_e := jvcN70011
            l_error := e"Failed to drop view info table"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_DROP, l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN70011 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD create_0() CLASS WorkFlowHelper
   LOCAL jvrv, jvx := "", jvcN70300, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := WorkFlowEntityFactory_jcls():getInstance_0():create2_0():createTable_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70300
            IF ValType( jvcN70300 ) != "C"
                jvcN70300 := JR_Caught( jvcN70300 )
                IF JR_InstanceOf( jvcN70300, "Exception" )
                l_e := jvcN70300
            l_error := e"Failed to create workflow table"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"create()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN70300 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD restore_0() CLASS WorkFlowHelper
   LOCAL l_success, l_result, jvrv, jvx := "", jvcN70574, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"Restore Successful"
            l_result := AbSqlTableUtil_jcls():getInstance_0():restoreTable_2( WorkFlowEntityFactory_jcls():getInstance_0():create2_0(), Self:f_portion )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"restore()" )
            ENDIF
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70574
            IF ValType( jvcN70574 ) != "C"
                jvcN70574 := JR_Caught( jvcN70574 )
                IF JR_InstanceOf( jvcN70574, "Exception" )
                l_e := jvcN70574
            l_error := e"Failed to restore backup"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"restore()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN70574 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD backup_0() CLASS WorkFlowHelper
   LOCAL l_success, l_result, jvrv, jvx := "", jvcN71061, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"Restore Successful"
            l_result := AbSqlTableUtil_jcls():getInstance_0():backupTable_1( WorkFlowEntityFactory_jcls():getInstance_0():create2_0() )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"backup()" )
            ENDIF
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71061
            IF ValType( jvcN71061 ) != "C"
                jvcN71061 := JR_Caught( jvcN71061 )
                IF JR_InstanceOf( jvcN71061, "Exception" )
                l_e := jvcN71061
            l_error := e"Failed to make backup"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"backup()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN71061 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



