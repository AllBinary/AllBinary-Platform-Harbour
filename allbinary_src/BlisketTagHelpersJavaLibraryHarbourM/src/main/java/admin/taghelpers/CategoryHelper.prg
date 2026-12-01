// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS CategoryHelper INHERIT BasicTable
   VAR f_logUtil
   VAR f_portion
   METHOD initFields_CategoryHelper()
   METHOD jinit_CategoryHelper_2(l_hashMap, l_pageContext)
   METHOD drop_0()
   METHOD create_0()
   METHOD restore_0()
   METHOD backup_0()
ENDCLASS

CREATE CLASS CategoryHelper_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CategoryHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CategoryHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CategoryHelper_jstatics
   RETURN Self

METHOD initFields_CategoryHelper() CLASS CategoryHelper
   CategoryHelper_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_CategoryHelper_2(l_hashMap, l_pageContext) CLASS CategoryHelper
   ::BasicTable:jinit_BasicTable_0()
   ::initFields_CategoryHelper()
        Self:f_portion := Portion():jinit_Portion_1( l_hashMap )
   RETURN Self

    
METHOD drop_0() CLASS CategoryHelper
   LOCAL l_success, jvrv, jvx := "", jvcN69836, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := CategoryEntityFactory_jcls():getInstance_0():getCategoryEntityInstance_0():dropTable_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, Self:f_commonStrings:f_DROP )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69836
            IF ValType( jvcN69836 ) != "C"
                jvcN69836 := JR_Caught( jvcN69836 )
                IF JR_InstanceOf( jvcN69836, "Exception" )
                l_e := jvcN69836
            l_error := e"Failed to drop Category table"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_DROP, l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN69836 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD create_0() CLASS CategoryHelper
   LOCAL l_success, jvrv, jvx := "", jvcN70278, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := CategoryEntityFactory_jcls():getInstance_0():getCategoryEntityInstance_0():createTable_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"create()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70278
            IF ValType( jvcN70278 ) != "C"
                jvcN70278 := JR_Caught( jvcN70278 )
                IF JR_InstanceOf( jvcN70278, "Exception" )
                l_e := jvcN70278
            l_error := e"Failed to create new Category table"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"create()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN70278 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD restore_0() CLASS CategoryHelper
   LOCAL l_success, l_result, jvrv, jvx := "", jvcN70690, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"Restore Successful"
            l_result := AbSqlTableUtil_jcls():getInstance_0():restoreTable_2( CategoryEntityFactory_jcls():getInstance_0():getCategoryEntityInstance_0(), Self:f_portion )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"restore()" )
            ENDIF
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70690
            IF ValType( jvcN70690 ) != "C"
                jvcN70690 := JR_Caught( jvcN70690 )
                IF JR_InstanceOf( jvcN70690, "Exception" )
                l_e := jvcN70690
            l_error := e"Failed to restore backup"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"restore()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN70690 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD backup_0() CLASS CategoryHelper
   LOCAL l_success, l_result, jvrv, jvx := "", jvcN71177, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"Restore Successful"
            l_result := AbSqlTableUtil_jcls():getInstance_0():backupTable_1( CategoryEntityFactory_jcls():getInstance_0():getCategoryEntityInstance_0() )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"backup()" )
            ENDIF
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71177
            IF ValType( jvcN71177 ) != "C"
                jvcN71177 := JR_Caught( jvcN71177 )
                IF JR_InstanceOf( jvcN71177, "Exception" )
                l_e := jvcN71177
            l_error := e"Failed to make backup"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"backup()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN71177 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



