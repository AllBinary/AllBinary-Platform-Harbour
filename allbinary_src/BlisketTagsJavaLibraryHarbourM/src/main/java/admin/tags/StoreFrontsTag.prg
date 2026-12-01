// Generated Code Do Not Modify
// package admin.tags
#include "hbclass.ch"

CREATE CLASS StoreFrontsTag INHERIT TableTag
   VAR f_logUtil
   METHOD initFields_StoreFrontsTag()
   METHOD jinit_StoreFrontsTag_0()
   METHOD generateSelect_0()
   METHOD install_0()
   METHOD sendStoreCreatedEmails_0()
   METHOD doStartTag_0()
ENDCLASS

CREATE CLASS StoreFrontsTag_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION StoreFrontsTag_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StoreFrontsTag_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StoreFrontsTag_jstatics
   RETURN Self

METHOD initFields_StoreFrontsTag() CLASS StoreFrontsTag
   StoreFrontsTag_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_StoreFrontsTag_0() CLASS StoreFrontsTag
   ::TableTag:jinit_TableTag_0()
   ::initFields_StoreFrontsTag()
        ::setTagHelperFactory_1( StoreFrontsHelperFactory():jinit_StoreFrontsHelperFactory_0() )
        ::setTagRequestHelperFactory_1( StoreFrontsRequestHelperFactory():jinit_StoreFrontsRequestHelperFactory_0() )
   RETURN Self

    
METHOD generateSelect_0() CLASS StoreFrontsTag
   LOCAL l_anyType, l_method, l_result, jvrv, jvx := "", jvcN69808, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_anyType := ::getTagHelperFactoryInterface_0():getInstance_2( ::getPropertiesHashMap_0(), ::f_pageContext )
            l_method := JR_GetClass( l_anyType ):getMethod_2( e"generateSelect", NIL )
            l_result := l_method:invoke_2( l_anyType, NIL )
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69808
            IF ValType( jvcN69808 ) != "C"
                jvcN69808 := JR_Caught( jvcN69808 )
                IF JR_InstanceOf( jvcN69808, "LicensingException" )
                l_e := jvcN69808
            Break( JR_Throwable( l_e ) )
                ELSEIF JR_InstanceOf( jvcN69808, "Exception" )
                l_e := jvcN69808
            l_error := e"Failed to generate storefronts select"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"generateSelect()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN69808 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD install_0() CLASS StoreFrontsTag
   LOCAL l_anyType, l_method, l_result, jvrv, jvx := "", jvcN70307, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_anyType := ::getTagRequestHelperFactoryInterface_0():getInstance_2( ::getPropertiesHashMap_0(), ::f_pageContext )
            l_method := JR_GetClass( l_anyType ):getMethod_2( e"install", NIL )
            l_result := l_method:invoke_2( l_anyType, NIL )
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70307
            IF ValType( jvcN70307 ) != "C"
                jvcN70307 := JR_Caught( jvcN70307 )
                IF JR_InstanceOf( jvcN70307, "LicensingException" )
                l_e := jvcN70307
            Break( JR_Throwable( l_e ) )
                ELSEIF JR_InstanceOf( jvcN70307, "Exception" )
                l_e := jvcN70307
            l_error := e"Failed to generate storefronts select"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"generateSelect()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN70307 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD sendStoreCreatedEmails_0() CLASS StoreFrontsTag
   LOCAL l_anyType, l_method, l_result, jvrv, jvx := "", jvcN70806, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_anyType := ::getTagRequestHelperFactoryInterface_0():getInstance_2( ::getPropertiesHashMap_0(), ::f_pageContext )
            l_method := JR_GetClass( l_anyType ):getMethod_2( e"sendStoreCreatedEmails", NIL )
            l_result := l_method:invoke_2( l_anyType, NIL )
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70806
            IF ValType( jvcN70806 ) != "C"
                jvcN70806 := JR_Caught( jvcN70806 )
                IF JR_InstanceOf( jvcN70806, "LicensingException" )
                l_e := jvcN70806
            Break( JR_Throwable( l_e ) )
                ELSEIF JR_InstanceOf( jvcN70806, "Exception" )
                l_e := jvcN70806
            l_error := e"Failed to send email"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"sendStoreCreatedEmails()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN70806 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD doStartTag_0() CLASS StoreFrontsTag
   LOCAL l_storeFrontData, jvrv, jvx := "", jvcN71305, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ::isEnabled_0()
                IF ( ::getCommand_0() != NIL )
                    l_storeFrontData := StoreFrontData_jcls():getInstance_0()
                    IF ( ::getCommand_0():compareTo_1( l_storeFrontData:f_SELECT ) == 0 )
                        Self:f_pageContext:getOut_0():print_1( ::generateSelect_0() )
                    ELSEIF ( ::getCommand_0():compareTo_1( l_storeFrontData:f_INSTALL ) == 0 )
                        ::getPropertiesHashMap_0():put_2( e"current", ::getCurrent_0() )
                        ::getPropertiesHashMap_0():put_2( e"total", ::getTotal_0() )
                        IF ( ::getCurrent_0():intValue_0() == ::getTotal_0():intValue_0() )
                            jvrv := TagSupport_jcls():f_EVAL_BODY_INCLUDE
                            jvx := "r"
                            Break( JR_Esc() )
                        ENDIF
                        ::install_0()
                    ELSEIF ( ::getCommand_0():compareTo_1( l_storeFrontData:f_INSTALL_COMPLETE ) == 0 )
                        ::sendStoreCreatedEmails_0()
                    ELSE
                        jvrv := ::TableTag:doStartTag_0()
                        jvx := "r"
                        Break( JR_Esc() )
                    ENDIF
                ENDIF
            ENDIF
            jvrv := JR_GetStatic( "StoreFrontsTag", "f_SKIP_BODY" )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71305
            IF ValType( jvcN71305 ) != "C"
                jvcN71305 := JR_Caught( jvcN71305 )
                IF JR_InstanceOf( jvcN71305, "LicensingException" )
                l_e := jvcN71305
            AbResponseHandler_jcls():sendJspTagLicensingRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "StoreFrontsTag", "f_SKIP_BODY" )
                ELSEIF JR_InstanceOf( jvcN71305, "Exception" )
                l_e := jvcN71305
            AbResponseHandler_jcls():sendJspTagRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "StoreFrontsTag", "f_SKIP_BODY" )
                ELSE
                    Break( jvcN71305 )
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



