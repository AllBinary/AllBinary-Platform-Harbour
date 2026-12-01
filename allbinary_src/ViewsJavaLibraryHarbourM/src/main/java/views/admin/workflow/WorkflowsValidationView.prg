// Generated Code Do Not Modify
// package views.admin.workflow
#include "hbclass.ch"

CREATE CLASS WorkflowsValidationView INHERIT WorkFlowsView
   VAR f_logUtil
   METHOD initFields_WorkflowsValidationView()
   METHOD jifaces()
   METHOD jinit_WorkflowsValidationView_1(l_transformInfoInterface)
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD getTransformInfoInterface_0()
ENDCLASS

CREATE CLASS WorkflowsValidationView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION WorkflowsValidationView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := WorkflowsValidationView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS WorkflowsValidationView_jstatics
   RETURN Self

METHOD initFields_WorkflowsValidationView() CLASS WorkflowsValidationView
   WorkflowsValidationView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS WorkflowsValidationView
   RETURN " ValidationComponentInterface " + ::WorkFlowsView:jifaces()

    
METHOD jinit_WorkflowsValidationView_1(l_transformInfoInterface) CLASS WorkflowsValidationView
        ::WorkFlowsView:jinit_WorkFlowsView_1( l_transformInfoInterface )
        ::initFields_WorkflowsValidationView()
   RETURN Self

    
METHOD isValid_0() CLASS WorkflowsValidationView
   LOCAL jvrv, jvx := "", jvcN70142, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := .T.
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70142
            IF ValType( jvcN70142 ) != "C"
                jvcN70142 := JR_Caught( jvcN70142 )
                IF JR_InstanceOf( jvcN70142, "Exception" )
                l_e := jvcN70142
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to validate", Self, Self:f_commonStrings:f_IS_VALID, l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN70142 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD validationInfo_0() CLASS WorkflowsValidationView
   LOCAL l_stringBuffer, jvrv, jvx := "", jvcN70377, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( e"Please Contact Administrator" )
            jvrv := l_stringBuffer:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70377
            IF ValType( jvcN70377 ) != "C"
                jvcN70377 := JR_Caught( jvcN70377 )
                IF JR_InstanceOf( jvcN70377, "Exception" )
                l_e := jvcN70377
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to generate validation error info", Self, e"validationInfo()", l_e )
            ENDIF
            RETURN e"Error Getting Validation Info"
                ELSE
                    Break( jvcN70377 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toValidationInfoDoc_0() CLASS WorkflowsValidationView
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS WorkflowsValidationView
        RETURN NIL

    
METHOD getTransformInfoInterface_0() CLASS WorkflowsValidationView
        RETURN ::WorkFlowsView:getTransformInfoInterface_0()



