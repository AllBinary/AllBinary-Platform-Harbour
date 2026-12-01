// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS InitHelper INHERIT BasicTable
   VAR f_logUtil
   METHOD initFields_InitHelper()
   METHOD jinit_InitHelper_2(l_hashMap, l_pageContext)
   METHOD drop_0()
   METHOD create_0()
   METHOD view_0()
   METHOD restore_0()
   METHOD backup_0()
ENDCLASS

CREATE CLASS InitHelper_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InitHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InitHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InitHelper_jstatics
   RETURN Self

METHOD initFields_InitHelper() CLASS InitHelper
   InitHelper_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_InitHelper_2(l_hashMap, l_pageContext) CLASS InitHelper
   ::BasicTable:jinit_BasicTable_0()
   ::initFields_InitHelper()
   RETURN Self

    
METHOD drop_0() CLASS InitHelper
   LOCAL jvrv, jvx := "", jvcN70746, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF InitInfoEntity():jinit_InitInfoEntity_0():dropTable_0()
                jvrv := e"Table Dropped Successfully"
            jvx := "r"
            Break( JR_Esc() )
            ELSE
                jvrv := e"Failed To Drop Table"
            jvx := "r"
            Break( JR_Esc() )
            ENDIF
        RECOVER USING jvcN70746
            IF ValType( jvcN70746 ) != "C"
                jvcN70746 := JR_Caught( jvcN70746 )
                IF JR_InstanceOf( jvcN70746, "Exception" )
                l_e := jvcN70746
            l_error := e"Failed to drop log table"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_DROP, l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN70746 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD create_0() CLASS InitHelper
   LOCAL jvrv, jvx := "", jvcN71039, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := InitInfoEntity():jinit_InitInfoEntity_0():createTable_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71039
            IF ValType( jvcN71039 ) != "C"
                jvcN71039 := JR_Caught( jvcN71039 )
                IF JR_InstanceOf( jvcN71039, "Exception" )
                l_e := jvcN71039
            l_error := e"Failed to create new log table"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"create()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN71039 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD view_0() CLASS InitHelper
   LOCAL l_success, jvrv, jvx := "", jvcN71301, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"Fix Me"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"view()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71301
            IF ValType( jvcN71301 ) != "C"
                jvcN71301 := JR_Caught( jvcN71301 )
                IF JR_InstanceOf( jvcN71301, "Exception" )
                l_e := jvcN71301
            l_error := e"Failed to view Log table"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"view()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN71301 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD restore_0() CLASS InitHelper
   LOCAL l_success, l_result, jvrv, jvx := "", jvcN71689, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"Restore Successful"
            l_result := e"Fix Me"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"restore()" )
            ENDIF
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71689
            IF ValType( jvcN71689 ) != "C"
                jvcN71689 := JR_Caught( jvcN71689 )
                IF JR_InstanceOf( jvcN71689, "Exception" )
                l_e := jvcN71689
            l_error := e"Failed to restore backup"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"restore()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN71689 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD backup_0() CLASS InitHelper
   LOCAL l_success, l_result, jvrv, jvx := "", jvcN72108, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"Restore Successful"
            l_result := e"Fix Me"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"backup()" )
            ENDIF
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN72108
            IF ValType( jvcN72108 ) != "C"
                jvcN72108 := JR_Caught( jvcN72108 )
                IF JR_InstanceOf( jvcN72108, "Exception" )
                l_e := jvcN72108
            l_error := e"Failed to make backup"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"backup()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN72108 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



