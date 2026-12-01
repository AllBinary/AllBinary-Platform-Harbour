// Generated Code Do Not Modify
// package views.admin.storefront
#include "hbclass.ch"

CREATE CLASS AddValidationStoreFrontView INHERIT HttpContextView
   VAR f_logUtil
   VAR f_newStoreFrontInterface
   MESSAGE initFields_AddValidationStoreFrontView METHOD jm1()
   METHOD jifaces()
   METHOD jinit_AddValidationStoreFrontView_1(l_transformInfoInterface)
   METHOD isValid_0()
   METHOD getStoreViewsPath_0()
   METHOD validationInfo_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD view_0()
   METHOD getTransformInfoInterface_0()
ENDCLASS

CREATE CLASS AddValidationStoreFrontView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AddValidationStoreFrontView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AddValidationStoreFrontView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AddValidationStoreFrontView_jstatics
   RETURN Self

METHOD jm1() CLASS AddValidationStoreFrontView
   AddValidationStoreFrontView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS AddValidationStoreFrontView
   RETURN " ValidationComponentInterface " + ::HttpContextView:jifaces()

    
METHOD jinit_AddValidationStoreFrontView_1(l_transformInfoInterface) CLASS AddValidationStoreFrontView
        ::HttpContextView:jinit_HttpContextView_1( l_transformInfoInterface )
        ::initFields_AddValidationStoreFrontView()
        Self:f_newStoreFrontInterface := StoreFront():jinit_StoreFront_1( ::getPageContext_0():getRequest_0() )
        IF ( Self:f_newStoreFrontInterface:getName_0() == NIL )
            Self:f_newStoreFrontInterface:setName_1( ::getWeblisketSession_0():getStoreName_0() )
        ENDIF
   RETURN Self

    
METHOD isValid_0() CLASS AddValidationStoreFrontView
   LOCAL l_valid, jvrv, jvx := "", jvcN73178, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_valid := .T.
            IF ( JR_Eq( Self:f_newStoreFrontInterface:isValid_0(), .F. ) )
                l_valid := .F.
            ENDIF
            IF ( StoreFrontFactory_jcls():getInstance_1( Self:f_newStoreFrontInterface:getName_0() ) != NIL )
                l_valid := .F.
            ENDIF
            IF AbFile_jcls():createAbFileFromAbPath_1( AbPath():jinit_AbPath_2( ::getStoreViewsPath_0(), StringUtil_jcls():getInstance_0():f_EMPTY_STRING ) ):isFile_0()
                l_valid := .F.
            ENDIF
            jvrv := l_valid
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN73178
            IF ValType( jvcN73178 ) != "C"
                jvcN73178 := JR_Caught( jvcN73178 )
                IF JR_InstanceOf( jvcN73178, "Exception" )
                l_e := jvcN73178
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to validate form", Self, Self:f_commonStrings:f_IS_VALID, l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN73178 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD getStoreViewsPath_0() CLASS AddValidationStoreFrontView
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( URLGLOBALS_jcls():getMainPath_0() )
        l_stringBuffer:append_1( FREEBLISKET_PATH_GLOBALS_jcls():getInstance_0():f_XSLPATH )
        l_stringBuffer:append_1( Self:f_newStoreFrontInterface:getName_0() )
        RETURN l_stringBuffer:toString_0()

    
METHOD validationInfo_0() CLASS AddValidationStoreFrontView
   LOCAL l_stringBuffer, jvrv, jvx := "", jvcN73972, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            IF ( JR_Eq( Self:f_newStoreFrontInterface:isValid_0(), .F. ) )
                l_stringBuffer:append_1( Self:f_newStoreFrontInterface:validationInfo_0() )
            ENDIF
            IF ( StoreFrontFactory_jcls():getInstance_1( Self:f_newStoreFrontInterface:getName_0() ) != NIL )
                l_stringBuffer:append_1( e"Store name already used<br/>" )
            ENDIF
            IF AbFile_jcls():createAbFileFromAbPath_1( AbPath():jinit_AbPath_2( ::getStoreViewsPath_0(), StringUtil_jcls():getInstance_0():f_EMPTY_STRING ) ):isFile_0()
                l_stringBuffer:append_1( e"Store name clashes with template name<br/>" )
            ENDIF
            jvrv := l_stringBuffer:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN73972
            IF ValType( jvcN73972 ) != "C"
                jvcN73972 := JR_Caught( jvcN73972 )
                IF JR_InstanceOf( jvcN73972, "Exception" )
                l_e := jvcN73972
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to generate validation error info", Self, e"validationInfo()", l_e )
            ENDIF
            RETURN e"Error Validating Form"
                ELSE
                    Break( jvcN73972 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toValidationInfoDoc_0() CLASS AddValidationStoreFrontView
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS AddValidationStoreFrontView
        RETURN NIL

    
METHOD view_0() CLASS AddValidationStoreFrontView
        RETURN ValidationOnlyTempUtil_jcls():getInstance_0():view_1( Self )

    
METHOD getTransformInfoInterface_0() CLASS AddValidationStoreFrontView
        RETURN ::HttpContextView:getTransformInfoInterface_0()



