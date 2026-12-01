// Generated Code Do Not Modify
// package views.business.context.modules.storefront.customizer.hedges.header
#include "hbclass.ch"

CREATE CLASS InsertHeaderValidationView INHERIT TopBarView
   VAR f_logUtil
   VAR f_LOGOPATH
   MESSAGE initFields_InsertHeaderValidationView METHOD jm1()
   METHOD jifaces()
   METHOD jinit_InsertHeaderValidationView_1(l_transformInfoInterface)
   METHOD toXmlDoc_0()
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD getTransformInfoInterface_0()
ENDCLASS

CREATE CLASS InsertHeaderValidationView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InsertHeaderValidationView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InsertHeaderValidationView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InsertHeaderValidationView_jstatics
   RETURN Self

METHOD jm1() CLASS InsertHeaderValidationView
   InsertHeaderValidationView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_LOGOPATH := e"logo/"
   RETURN Self

METHOD jifaces() CLASS InsertHeaderValidationView
   RETURN " ValidationComponentInterface " + ::TopBarView:jifaces()

    
METHOD jinit_InsertHeaderValidationView_1(l_transformInfoInterface) CLASS InsertHeaderValidationView
   LOCAL l_multipartRequestHashMap, l_storeFrontInterface, l_fullPath
        ::TopBarView:jinit_TopBarView_1( l_transformInfoInterface )
        ::initFields_InsertHeaderValidationView()
        l_multipartRequestHashMap := MultipartRequestParams():jinit_MultipartRequestParams_1( ::getPageContext_0() ):toHashMap_0()
        l_storeFrontInterface := StoreFrontFactory_jcls():getInstance_1( ::getWeblisketSession_0():getStoreName_0() )
        l_fullPath := ( ( URLGLOBALS_jcls():getWebappPath_0() + l_storeFrontInterface:getCurrentHostNamePath_0() ) + Self:f_LOGOPATH )
        l_multipartRequestHashMap:put_2( LogoData_jcls():getInstance_0():f_IMAGEPATH, l_fullPath )
        Self:f_heading := HeadingValidation():jinit_HeadingValidation_1( l_multipartRequestHashMap )
   RETURN Self

    
METHOD toXmlDoc_0() CLASS InsertHeaderValidationView
        RETURN NIL

    
METHOD isValid_0() CLASS InsertHeaderValidationView
   LOCAL l_isValid, jvrv, jvx := "", jvcN72720, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                Self:f_logUtil:putF_3( e"topbarValidation", Self, Self:f_commonStrings:f_IS_VALID )
            ENDIF
            l_isValid := Self:f_heading:isValid_0()
            IF ( JR_Eq( l_isValid, .T. ) )
                CustomizerUtil_jcls():getInstance_0():insert_2( ::getTransformInfoInterface_0(), Self )
            ENDIF
            jvrv := l_isValid
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN72720
            IF ValType( jvcN72720 ) != "C"
                jvcN72720 := JR_Caught( jvcN72720 )
                IF JR_InstanceOf( jvcN72720, "Exception" )
                l_e := jvcN72720
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to validate", Self, Self:f_commonStrings:f_IS_VALID, l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN72720 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD validationInfo_0() CLASS InsertHeaderValidationView
   LOCAL l_stringBuffer, jvrv, jvx := "", jvcN73208, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( Self:f_heading:validationInfo_0() )
            jvrv := l_stringBuffer:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN73208
            IF ValType( jvcN73208 ) != "C"
                jvcN73208 := JR_Caught( jvcN73208 )
                IF JR_InstanceOf( jvcN73208, "Exception" )
                l_e := jvcN73208
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to generate validation error info", Self, e"validationInfo()", l_e )
            ENDIF
            RETURN e"Error Getting Validation Info"
                ELSE
                    Break( jvcN73208 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toValidationInfoDoc_0() CLASS InsertHeaderValidationView
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS InsertHeaderValidationView
        RETURN NIL

    
METHOD getTransformInfoInterface_0() CLASS InsertHeaderValidationView
        RETURN ::TopBarView:getTransformInfoInterface_0()



