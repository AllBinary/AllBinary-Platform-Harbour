// Generated Code Do Not Modify
// package views.business.context.modules.storefront.customizer.hedges.header
#include "hbclass.ch"

CREATE CLASS EditHeaderValidationView INHERIT TopBarView
   VAR f_logUtil
   METHOD initFields_EditHeaderValidationView()
   METHOD jifaces()
   METHOD jinit_EditHeaderValidationView_1(l_transformInfoInterface)
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD getTransformInfoInterface_0()
ENDCLASS

CREATE CLASS EditHeaderValidationView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION EditHeaderValidationView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := EditHeaderValidationView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS EditHeaderValidationView_jstatics
   RETURN Self

METHOD initFields_EditHeaderValidationView() CLASS EditHeaderValidationView
   EditHeaderValidationView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS EditHeaderValidationView
   RETURN " ValidationComponentInterface " + ::TopBarView:jifaces()

    
METHOD jinit_EditHeaderValidationView_1(l_transformInfoInterface) CLASS EditHeaderValidationView
        ::TopBarView:jinit_TopBarView_1( l_transformInfoInterface )
        ::initFields_EditHeaderValidationView()
   RETURN Self

    
METHOD isValid_0() CLASS EditHeaderValidationView
   LOCAL l_isValid, jvrv, jvx := "", jvcN70633, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_heading := HeadingValidation():jinit_HeadingValidation_1( CustomizerUtil_jcls():getInstance_0():getViewDataForComponentsInObjectConfig_1( ::getTransformInfoInterface_0() ) )
            l_isValid := Self:f_heading:isValid_0()
            jvrv := l_isValid
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70633
            IF ValType( jvcN70633 ) != "C"
                jvcN70633 := JR_Caught( jvcN70633 )
                IF JR_InstanceOf( jvcN70633, "Exception" )
                l_e := jvcN70633
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to validate", Self, Self:f_commonStrings:f_IS_VALID, l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN70633 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD validationInfo_0() CLASS EditHeaderValidationView
   LOCAL l_stringBuffer, jvrv, jvx := "", jvcN70979, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( Self:f_heading:validationInfo_0() )
            jvrv := l_stringBuffer:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70979
            IF ValType( jvcN70979 ) != "C"
                jvcN70979 := JR_Caught( jvcN70979 )
                IF JR_InstanceOf( jvcN70979, "Exception" )
                l_e := jvcN70979
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to generate validation error info", Self, e"validationInfo()", l_e )
            ENDIF
            RETURN e"Error Getting Validation Info"
                ELSE
                    Break( jvcN70979 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toValidationInfoDoc_0() CLASS EditHeaderValidationView
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS EditHeaderValidationView
        RETURN NIL

    
METHOD getTransformInfoInterface_0() CLASS EditHeaderValidationView
        RETURN ::TopBarView:getTransformInfoInterface_0()



