// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS WorkFlowRequestHelper INHERIT ModifyTable
   VAR f_logUtil
   VAR f_abeClientInformation
   VAR f_workFlowInterface
   METHOD initFields_WorkFlowRequestHelper()
   METHOD jinit_WorkFlowRequestHelper_2(l_hashMap, l_pageContext)
   METHOD delete_0()
   METHOD insert_0()
   METHOD update_0()
ENDCLASS

CREATE CLASS WorkFlowRequestHelper_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION WorkFlowRequestHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := WorkFlowRequestHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS WorkFlowRequestHelper_jstatics
   RETURN Self

METHOD initFields_WorkFlowRequestHelper() CLASS WorkFlowRequestHelper
   WorkFlowRequestHelper_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_abeClientInformation := ServiceClientInformationInterfaceFactory_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_WorkFlowRequestHelper_2(l_hashMap, l_pageContext) CLASS WorkFlowRequestHelper
   ::ModifyTable:jinit_ModifyTable_0()
   ::initFields_WorkFlowRequestHelper()
        Self:f_workFlowInterface := NewWorkFlowFactory_jcls():getInstance_0():getInstance_3( Self:f_abeClientInformation, l_hashMap, l_pageContext )
   RETURN Self

    
METHOD delete_0() CLASS WorkFlowRequestHelper
   LOCAL l_stringUtil, l_success, jvrv, jvx := "", jvcN70459, l_e, l_error, jvcN70828, l_e2
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringUtil := StringUtil_jcls():getInstance_0()
            WorkFlowEntityFactory_jcls():getInstance_0():create2_0():delete_2( Self:f_workFlowInterface:getName_0(), l_stringUtil:f_EMPTY_STRING )
            l_success := ( ( ( ( e"Successfully Removed the workflow with " + WorkFlowData_jcls():getInstance_0():f_NAME ) + e"= " ) + Self:f_workFlowInterface:getName_0() ) + e" from " )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"delete()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70459
            IF ValType( jvcN70459 ) != "C"
                jvcN70459 := JR_Caught( jvcN70459 )
                IF JR_InstanceOf( jvcN70459, "Exception" )
                l_e := jvcN70459
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                l_error := ( ( ( ( e"Failed to remove workflow with " + WorkFlowData_jcls():getInstance_0():f_NAME ) + e"= " ) + Self:f_workFlowInterface:getName_0() ) + e" from " )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                    Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"delete()", l_e )
                ENDIF
                Break( JR_Throwable( Exception():jinit_Exception_1( l_e ) ) )
            RECOVER USING jvcN70828
                IF ValType( jvcN70828 ) != "C"
                    jvcN70828 := JR_Caught( jvcN70828 )
                    IF JR_InstanceOf( jvcN70828, "Exception" )
                    l_e2 := jvcN70828
                l_error := e"Failed to get data from workflowinterface to set error string"
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                    Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"delete()", l_e2 )
                ENDIF
                RETURN l_error
                    ELSE
                        Break( jvcN70828 )
                    ENDIF
                ENDIF
            END SEQUENCE
                ELSE
                    Break( jvcN70459 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD insert_0() CLASS WorkFlowRequestHelper
   LOCAL l_success, jvrv, jvx := "", jvcN71354, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"New User Successfully added to the Users Table"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"add()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71354
            IF ValType( jvcN71354 ) != "C"
                jvcN71354 := JR_Caught( jvcN71354 )
                IF JR_InstanceOf( jvcN71354, "Exception" )
                l_e := jvcN71354
            l_error := e"Failed to add User"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"add()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN71354 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD update_0() CLASS WorkFlowRequestHelper
   LOCAL l_success, jvrv, jvx := "", jvcN71742, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"Updated WorkFlow Successfully"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"update()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71742
            IF ValType( jvcN71742 ) != "C"
                jvcN71742 := JR_Caught( jvcN71742 )
                IF JR_InstanceOf( jvcN71742, "Exception" )
                l_e := jvcN71742
            l_error := e"Failed to update WorkFlow"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"update()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN71742 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



