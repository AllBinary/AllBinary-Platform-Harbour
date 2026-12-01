// Generated Code Do Not Modify
// package views.admin.workflow
#include "hbclass.ch"

CREATE CLASS NewView INHERIT WorkFlowView
   VAR f_logUtil
   VAR f_abeClientInformation
   METHOD initFields_NewView()
   METHOD jifaces()
   METHOD jinit_NewView_1(l_transformInfoInterface)
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD getTransformInfoInterface_0()
ENDCLASS

CREATE CLASS NewView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION NewView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NewView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NewView_jstatics
   RETURN Self

METHOD initFields_NewView() CLASS NewView
   NewView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_abeClientInformation := ServiceClientInformationInterfaceFactory_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS NewView
   RETURN " ValidationComponentInterface " + ::WorkFlowView:jifaces()

    
METHOD jinit_NewView_1(l_transformInfoInterface) CLASS NewView
   LOCAL l_httpTransformInfoInterface
        ::WorkFlowView:jinit_WorkFlowView_1( l_transformInfoInterface )
        ::initFields_NewView()
        l_httpTransformInfoInterface := ::getTransformInfoInterface_0()
        Self:f_workFlowInterface := NewWorkFlowFactory_jcls():getInstance_0():getInstance_2( Self:f_abeClientInformation, l_httpTransformInfoInterface:getPropertiesHashMap_0():get_1( DynamicObjectData_jcls():f_NAME ) )
   RETURN Self

    
METHOD isValid_0() CLASS NewView
   LOCAL jvrv, jvx := "", jvcN71350, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := .T.
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71350
            IF ValType( jvcN71350 ) != "C"
                jvcN71350 := JR_Caught( jvcN71350 )
                IF JR_InstanceOf( jvcN71350, "Exception" )
                l_e := jvcN71350
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to validate", Self, Self:f_commonStrings:f_IS_VALID, l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN71350 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD validationInfo_0() CLASS NewView
   LOCAL l_stringBuffer, jvrv, jvx := "", jvcN71585, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( e"Please Contact Administrator" )
            jvrv := l_stringBuffer:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71585
            IF ValType( jvcN71585 ) != "C"
                jvcN71585 := JR_Caught( jvcN71585 )
                IF JR_InstanceOf( jvcN71585, "Exception" )
                l_e := jvcN71585
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to generate validation error info", Self, e"validationInfo()", l_e )
            ENDIF
            RETURN e"Error Getting Validation Info"
                ELSE
                    Break( jvcN71585 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toValidationInfoDoc_0() CLASS NewView
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS NewView
        RETURN NIL

    
METHOD getTransformInfoInterface_0() CLASS NewView
        RETURN ::WorkFlowView:getTransformInfoInterface_0()



