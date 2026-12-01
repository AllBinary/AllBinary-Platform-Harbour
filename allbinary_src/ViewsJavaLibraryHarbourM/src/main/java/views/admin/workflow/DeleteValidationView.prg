// Generated Code Do Not Modify
// package views.admin.workflow
#include "hbclass.ch"

CREATE CLASS DeleteValidationView INHERIT WorkFlowView
   VAR f_logUtil
   VAR f_workFlowName
   METHOD initFields_DeleteValidationView()
   METHOD jifaces()
   METHOD jinit_DeleteValidationView_1(l_transformInfoInterface)
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD getTransformInfoInterface_0()
ENDCLASS

CREATE CLASS DeleteValidationView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION DeleteValidationView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DeleteValidationView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DeleteValidationView_jstatics
   RETURN Self

METHOD initFields_DeleteValidationView() CLASS DeleteValidationView
   DeleteValidationView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS DeleteValidationView
   RETURN " ValidationComponentInterface " + ::WorkFlowView:jifaces()

    
METHOD jinit_DeleteValidationView_1(l_transformInfoInterface) CLASS DeleteValidationView
        ::WorkFlowView:jinit_WorkFlowView_1( l_transformInfoInterface )
        ::initFields_DeleteValidationView()
        Self:f_workFlowName := ::getPageContext_0():getRequest_0():getParameter_1( WorkFlowData_jcls():getInstance_0():f_NAME )
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            Self:f_logUtil:putF_3( ( e"Name: " + Self:f_workFlowName ), Self, Self:f_commonStrings:f_CONSTRUCTOR )
        ENDIF
   RETURN Self

    
METHOD isValid_0() CLASS DeleteValidationView
   LOCAL jvrv, jvx := "", jvcN71186, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ( Self:f_workFlowName == NIL )
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            IF ( WorkFlowEntityFactory_jcls():getInstance_0():create2_0():get_2( Self:f_workFlowName, ::getWeblisketSession_0():getStoreName_0() ) == NIL )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                    Self:f_logUtil:putF_3( e"WorkFlow does not exist.", Self, Self:f_commonStrings:f_IS_VALID )
                ENDIF
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            jvrv := .T.
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71186
            IF ValType( jvcN71186 ) != "C"
                jvcN71186 := JR_Caught( jvcN71186 )
                IF JR_InstanceOf( jvcN71186, "Exception" )
                l_e := jvcN71186
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to validate form", Self, Self:f_commonStrings:f_IS_VALID, l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN71186 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD validationInfo_0() CLASS DeleteValidationView
   LOCAL l_stringBuffer, jvrv, jvx := "", jvcN71689, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            IF ( Self:f_workFlowName == NIL )
                l_stringBuffer:append_1( e"WorkFlow name is invalid<br />" )
            ENDIF
            IF ( WorkFlowEntityFactory_jcls():getInstance_0():create2_0():get_2( Self:f_workFlowName, ::getWeblisketSession_0():getStoreName_0() ) == NIL )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                    Self:f_logUtil:putF_3( e"WorkFlow does not exist.", Self, e"validationInfo()" )
                ENDIF
                l_stringBuffer:append_1( e"WorkFlow does not exist<br />" )
            ENDIF
            jvrv := l_stringBuffer:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71689
            IF ValType( jvcN71689 ) != "C"
                jvcN71689 := JR_Caught( jvcN71689 )
                IF JR_InstanceOf( jvcN71689, "Exception" )
                l_e := jvcN71689
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to generate validation error info", Self, e"validationInfo()", l_e )
            ENDIF
            RETURN e"Error Validating Form"
                ELSE
                    Break( jvcN71689 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toValidationInfoDoc_0() CLASS DeleteValidationView
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS DeleteValidationView
        RETURN NIL

    
METHOD getTransformInfoInterface_0() CLASS DeleteValidationView
        RETURN ::WorkFlowView:getTransformInfoInterface_0()



