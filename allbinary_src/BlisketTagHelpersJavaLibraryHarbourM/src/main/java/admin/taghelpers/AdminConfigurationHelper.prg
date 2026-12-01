// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS AdminConfigurationHelper INHERIT BasicTable
   VAR f_logUtil
   METHOD initFields_AdminConfigurationHelper()
   METHOD jinit_AdminConfigurationHelper_2(l_hashMap, l_pageContext)
   METHOD create_0()
   METHOD drop_0()
   METHOD restore_0()
   METHOD backup_0()
ENDCLASS

CREATE CLASS AdminConfigurationHelper_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AdminConfigurationHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AdminConfigurationHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AdminConfigurationHelper_jstatics
   RETURN Self

METHOD initFields_AdminConfigurationHelper() CLASS AdminConfigurationHelper
   AdminConfigurationHelper_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_AdminConfigurationHelper_2(l_hashMap, l_pageContext) CLASS AdminConfigurationHelper
   ::BasicTable:jinit_BasicTable_0()
   ::initFields_AdminConfigurationHelper()
   RETURN Self

    
METHOD create_0() CLASS AdminConfigurationHelper
   LOCAL l_success, jvrv, jvx := "", jvcN68294, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"No Imp"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"create()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN68294
            IF ValType( jvcN68294 ) != "C"
                jvcN68294 := JR_Caught( jvcN68294 )
                IF JR_InstanceOf( jvcN68294, "Exception" )
                l_e := jvcN68294
            l_error := e"Failed to create table"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"create()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN68294 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD drop_0() CLASS AdminConfigurationHelper
   LOCAL l_success, jvrv, jvx := "", jvcN68678, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"No Imp"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, Self:f_commonStrings:f_DROP )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN68678
            IF ValType( jvcN68678 ) != "C"
                jvcN68678 := JR_Caught( jvcN68678 )
                IF JR_InstanceOf( jvcN68678, "Exception" )
                l_e := jvcN68678
            l_error := e"Failed to drop table"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_DROP, l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN68678 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD restore_0() CLASS AdminConfigurationHelper
   LOCAL l_success, jvrv, jvx := "", jvcN69092, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"No Imp"
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69092
            IF ValType( jvcN69092 ) != "C"
                jvcN69092 := JR_Caught( jvcN69092 )
                IF JR_InstanceOf( jvcN69092, "Exception" )
                l_e := jvcN69092
            l_error := e"Failed to restore backup"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"restore()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN69092 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD backup_0() CLASS AdminConfigurationHelper
   LOCAL l_success, jvrv, jvx := "", jvcN69373, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"Backup Successful"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"backup()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69373
            IF ValType( jvcN69373 ) != "C"
                jvcN69373 := JR_Caught( jvcN69373 )
                IF JR_InstanceOf( jvcN69373, "Exception" )
                l_e := jvcN69373
            l_error := e"Failed to make backup"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"backup()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN69373 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



