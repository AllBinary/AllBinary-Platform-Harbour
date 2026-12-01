// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS AdminConfigurationRequestHelper INHERIT ModifyTable
   VAR f_logUtil
   VAR f_request
   MESSAGE initFields_AdminConfigurationRequestHelper METHOD jm1()
   MESSAGE jinit_AdminConfigurationRequestHelper_2 METHOD jm2(l_hashMap, l_pageContext)
   METHOD insert_0()
   METHOD delete_0()
   METHOD update_0()
ENDCLASS

CREATE CLASS AdminConfigurationRequestHelper_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AdminConfigurationRequestHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AdminConfigurationRequestHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AdminConfigurationRequestHelper_jstatics
   RETURN Self

METHOD jm1() CLASS AdminConfigurationRequestHelper
   AdminConfigurationRequestHelper_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2(l_hashMap, l_pageContext) CLASS AdminConfigurationRequestHelper
   ::ModifyTable:jinit_ModifyTable_0()
   ::initFields_AdminConfigurationRequestHelper()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_CONSTRUCTOR, Self, Self:f_commonStrings:f_CONSTRUCTOR )
        ENDIF
        Self:f_request := l_pageContext:getRequest_0()
   RETURN Self

    
METHOD insert_0() CLASS AdminConfigurationRequestHelper
   LOCAL l_success, l_adminConfigurationInterface, jvrv, jvx := "", jvcN68738, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, e"insert()" )
            ENDIF
            l_success := e"Successfully inserted AdminConfiguration"
            l_adminConfigurationInterface := AdminConfiguration():jinit_AdminConfiguration_1( Self:f_request )
            l_adminConfigurationInterface:write_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"insert()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN68738
            IF ValType( jvcN68738 ) != "C"
                jvcN68738 := JR_Caught( jvcN68738 )
                IF JR_InstanceOf( jvcN68738, "Exception" )
                l_e := jvcN68738
            l_error := e"Failed to created AdminConfiguration"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"insert()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN68738 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD delete_0() CLASS AdminConfigurationRequestHelper
   LOCAL l_success, jvrv, jvx := "", jvcN69321, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"Successfully deleted AdminConfiguration"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"delete()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69321
            IF ValType( jvcN69321 ) != "C"
                jvcN69321 := JR_Caught( jvcN69321 )
                IF JR_InstanceOf( jvcN69321, "Exception" )
                l_e := jvcN69321
            l_error := e"Failed to delete"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"delete()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN69321 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD update_0() CLASS AdminConfigurationRequestHelper
   LOCAL l_success, l_adminConfigurationInterface, jvrv, jvx := "", jvcN69705, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"Updated AdminConfiguration Successful"
            l_adminConfigurationInterface := AdminConfiguration():jinit_AdminConfiguration_1( Self:f_request )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"update()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69705
            IF ValType( jvcN69705 ) != "C"
                jvcN69705 := JR_Caught( jvcN69705 )
                IF JR_InstanceOf( jvcN69705, "Exception" )
                l_e := jvcN69705
            l_error := e"Failed to update"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"update()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN69705 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



