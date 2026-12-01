// Generated Code Do Not Modify
// package views.admin.workflow
#include "hbclass.ch"

CREATE CLASS AddValidationView INHERIT WorkFlowView
   VAR f_logUtil
   VAR f_abeClientInformation
   METHOD initFields_AddValidationView()
   METHOD jifaces()
   METHOD jinit_AddValidationView_1(l_transformInfoInterface)
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD getTransformInfoInterface_0()
ENDCLASS

CREATE CLASS AddValidationView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AddValidationView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AddValidationView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AddValidationView_jstatics
   RETURN Self

METHOD initFields_AddValidationView() CLASS AddValidationView
   AddValidationView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_abeClientInformation := ServiceClientInformationInterfaceFactory_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS AddValidationView
   RETURN " ValidationComponentInterface " + ::WorkFlowView:jifaces()

    
METHOD jinit_AddValidationView_1(l_transformInfoInterface) CLASS AddValidationView
        ::WorkFlowView:jinit_WorkFlowView_1( l_transformInfoInterface )
        ::initFields_AddValidationView()
        Self:f_workFlowInterface := NewWorkFlowFactory_jcls():getInstance_0():getInstance_3( Self:f_abeClientInformation, ::getPropertiesHashMap_0(), ::getPageContext_0() )
   RETURN Self

    
METHOD isValid_0() CLASS AddValidationView
   LOCAL jvrv, jvx := "", jvcN71887, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := .T.
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71887
            IF ValType( jvcN71887 ) != "C"
                jvcN71887 := JR_Caught( jvcN71887 )
                IF JR_InstanceOf( jvcN71887, "Exception" )
                l_e := jvcN71887
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to validate", Self, Self:f_commonStrings:f_IS_VALID, l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN71887 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD validationInfo_0() CLASS AddValidationView
   LOCAL l_stringBuffer, jvrv, jvx := "", jvcN72126, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            IF ( WorkFlowEntityFactory_jcls():getInstance_0():create2_0():get_2( Self:f_workFlowInterface:getName_0(), ::getTransformInfoInterface_0():getStoreName_0() ) != NIL )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                    Self:f_logUtil:putF_3( e"Workflow already exist", Self, e"validationInfo()" )
                ENDIF
                l_stringBuffer:append_1( e"The WorkFlow name you selected is already in use.<br/>  Please select another Name.<br />" )
            ENDIF
            jvrv := l_stringBuffer:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN72126
            IF ValType( jvcN72126 ) != "C"
                jvcN72126 := JR_Caught( jvcN72126 )
                IF JR_InstanceOf( jvcN72126, "Exception" )
                l_e := jvcN72126
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to generate validation error info", Self, e"validationInfo()", l_e )
            ENDIF
            RETURN e"Error Getting Validation Info"
                ELSE
                    Break( jvcN72126 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toValidationInfoDoc_0() CLASS AddValidationView
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS AddValidationView
        RETURN NIL

    
METHOD getTransformInfoInterface_0() CLASS AddValidationView
        RETURN ::WorkFlowView:getTransformInfoInterface_0()



