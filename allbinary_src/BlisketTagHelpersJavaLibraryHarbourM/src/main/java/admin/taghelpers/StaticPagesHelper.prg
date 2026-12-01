// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS StaticPagesHelper INHERIT BasicTable
   VAR f_logUtil
   VAR f_portion
   METHOD initFields_StaticPagesHelper()
   METHOD jinit_StaticPagesHelper_2(l_hashMap, l_pageContext)
   METHOD drop_0()
   METHOD create_0()
   METHOD restore_0()
   METHOD backup_0()
ENDCLASS

CREATE CLASS StaticPagesHelper_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION StaticPagesHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StaticPagesHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StaticPagesHelper_jstatics
   RETURN Self

METHOD initFields_StaticPagesHelper() CLASS StaticPagesHelper
   StaticPagesHelper_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_StaticPagesHelper_2(l_hashMap, l_pageContext) CLASS StaticPagesHelper
   ::BasicTable:jinit_BasicTable_0()
   ::initFields_StaticPagesHelper()
        Self:f_portion := Portion():jinit_Portion_1( l_hashMap )
   RETURN Self

    
METHOD drop_0() CLASS StaticPagesHelper
   LOCAL l_success, jvrv, jvx := "", jvcN69844, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := StaticPagesEntityFactory_jcls():getInstance_0():getStaticPagesEntityInstance_0():dropTable_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, Self:f_commonStrings:f_DROP )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69844
            IF ValType( jvcN69844 ) != "C"
                jvcN69844 := JR_Caught( jvcN69844 )
                IF JR_InstanceOf( jvcN69844, "Exception" )
                l_e := jvcN69844
            l_error := e"Failed to drop staticpages table"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_DROP, l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN69844 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD create_0() CLASS StaticPagesHelper
   LOCAL l_success, jvrv, jvx := "", jvcN70286, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := StaticPagesEntityFactory_jcls():getInstance_0():getStaticPagesEntityInstance_0():createTable_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"create()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70286
            IF ValType( jvcN70286 ) != "C"
                jvcN70286 := JR_Caught( jvcN70286 )
                IF JR_InstanceOf( jvcN70286, "Exception" )
                l_e := jvcN70286
            l_error := e"Failed to create new staticpage table"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"create()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN70286 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD restore_0() CLASS StaticPagesHelper
   LOCAL l_success, l_result, jvrv, jvx := "", jvcN70698, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"Restore Successful"
            l_result := AbSqlTableUtil_jcls():getInstance_0():restoreTable_2( StaticPagesEntityFactory_jcls():getInstance_0():getStaticPagesEntityInstance_0(), ::f_portion )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"restore()" )
            ENDIF
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70698
            IF ValType( jvcN70698 ) != "C"
                jvcN70698 := JR_Caught( jvcN70698 )
                IF JR_InstanceOf( jvcN70698, "Exception" )
                l_e := jvcN70698
            l_error := e"Failed to restore backup"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"restore()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN70698 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD backup_0() CLASS StaticPagesHelper
   LOCAL l_success, l_result, jvrv, jvx := "", jvcN71175, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"Restore Successful"
            l_result := AbSqlTableUtil_jcls():getInstance_0():backupTable_1( StaticPagesEntityFactory_jcls():getInstance_0():getStaticPagesEntityInstance_0() )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"backup()" )
            ENDIF
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71175
            IF ValType( jvcN71175 ) != "C"
                jvcN71175 := JR_Caught( jvcN71175 )
                IF JR_InstanceOf( jvcN71175, "Exception" )
                l_e := jvcN71175
            l_error := e"Failed to make backup"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"backup()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN71175 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



