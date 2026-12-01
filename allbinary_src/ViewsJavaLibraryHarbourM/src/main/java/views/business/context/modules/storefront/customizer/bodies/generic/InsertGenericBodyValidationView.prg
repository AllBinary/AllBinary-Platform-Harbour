// Generated Code Do Not Modify
// package views.business.context.modules.storefront.customizer.bodies.generic
#include "hbclass.ch"

CREATE CLASS InsertGenericBodyValidationView INHERIT GenericBodyCustomizerView
   VAR f_logUtil
   MESSAGE initFields_InsertGenericBodyValidationView METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_InsertGenericBodyValidationView_1 METHOD jm2(l_transformInfoInterface)
   METHOD toXmlDoc_0()
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD view_0()
   METHOD getTransformInfoInterface_0()
ENDCLASS

CREATE CLASS InsertGenericBodyValidationView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InsertGenericBodyValidationView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InsertGenericBodyValidationView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InsertGenericBodyValidationView_jstatics
   RETURN Self

METHOD jm1() CLASS InsertGenericBodyValidationView
   InsertGenericBodyValidationView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS InsertGenericBodyValidationView
   RETURN " ValidationComponentInterface " + ::GenericBodyCustomizerView:jifaces()

    
METHOD jm2(l_transformInfoInterface) CLASS InsertGenericBodyValidationView
   LOCAL l_requestHashMap
        ::GenericBodyCustomizerView:jinit_GenericBodyCustomizerView_1( l_transformInfoInterface )
        ::initFields_InsertGenericBodyValidationView()
        l_requestHashMap := RequestParams():jinit_RequestParams_1( ::getPageContext_0() ):toHashMap_0()
        Self:f_body := GenericBodyValidation():jinit_GenericBodyValidation_1( l_requestHashMap )
   RETURN Self

    
METHOD toXmlDoc_0() CLASS InsertGenericBodyValidationView
        RETURN NIL

    
METHOD isValid_0() CLASS InsertGenericBodyValidationView
   LOCAL l_isValid, jvrv, jvx := "", jvcN70928, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                Self:f_logUtil:putF_3( e"Started Validation", Self, Self:f_commonStrings:f_IS_VALID )
            ENDIF
            l_isValid := Self:f_body:isValid_0()
            IF ( JR_Eq( l_isValid, .T. ) )
                CustomizerUtil_jcls():getInstance_0():insert_2( ::getTransformInfoInterface_0(), Self:f_body )
            ENDIF
            jvrv := l_isValid
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70928
            IF ValType( jvcN70928 ) != "C"
                jvcN70928 := JR_Caught( jvcN70928 )
                IF JR_InstanceOf( jvcN70928, "Exception" )
                l_e := jvcN70928
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to validate", Self, Self:f_commonStrings:f_IS_VALID, l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN70928 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD validationInfo_0() CLASS InsertGenericBodyValidationView
   LOCAL l_stringBuffer, jvrv, jvx := "", jvcN71424, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( Self:f_body:validationInfo_0() )
            jvrv := l_stringBuffer:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71424
            IF ValType( jvcN71424 ) != "C"
                jvcN71424 := JR_Caught( jvcN71424 )
                IF JR_InstanceOf( jvcN71424, "Exception" )
                l_e := jvcN71424
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to generate validation error info", Self, e"validationInfo()", l_e )
            ENDIF
            RETURN e"Error Getting Validation Info"
                ELSE
                    Break( jvcN71424 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toValidationInfoDoc_0() CLASS InsertGenericBodyValidationView
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS InsertGenericBodyValidationView
        RETURN NIL

    
METHOD view_0() CLASS InsertGenericBodyValidationView
   LOCAL jvrv, jvx := "", jvcN71809, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := StoreCustomizerComponentUtil_jcls():getInstance_0():generate_2( Self:f_abeClientInformation, ::getTransformInfoInterface_0() )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71809
            IF ValType( jvcN71809 ) != "C"
                jvcN71809 := JR_Caught( jvcN71809 )
                IF JR_InstanceOf( jvcN71809, "Exception" )
                l_e := jvcN71809
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"view()", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN71809 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD getTransformInfoInterface_0() CLASS InsertGenericBodyValidationView
        RETURN ::GenericBodyCustomizerView:getTransformInfoInterface_0()



