// Generated Code Do Not Modify
// package admin.tags
#include "hbclass.ch"

CREATE CLASS QuoteRequestTag INHERIT TableTag
   VAR f_logUtil
   VAR f_storeName
   METHOD initFields_QuoteRequestTag()
   METHOD jinit_QuoteRequestTag_0()
   METHOD setStoreName_1(l_storeName)
   METHOD email_0()
   METHOD doStartTag_0()
ENDCLASS

CREATE CLASS QuoteRequestTag_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION QuoteRequestTag_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := QuoteRequestTag_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS QuoteRequestTag_jstatics
   RETURN Self

METHOD initFields_QuoteRequestTag() CLASS QuoteRequestTag
   QuoteRequestTag_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_QuoteRequestTag_0() CLASS QuoteRequestTag
   ::TableTag:jinit_TableTag_0()
   ::initFields_QuoteRequestTag()
        ::setTagHelperFactory_1( QuoteHelperFactory():jinit_QuoteHelperFactory_0() )
        ::setTagRequestHelperFactory_1( QuoteRequestHelperFactory():jinit_QuoteRequestHelperFactory_0() )
   RETURN Self

    
METHOD setStoreName_1(l_storeName) CLASS QuoteRequestTag
        Self:f_storeName := l_storeName
    RETURN NIL

    
METHOD email_0() CLASS QuoteRequestTag
   LOCAL l_anyType, l_helperClass, l_method, l_result, jvrv, jvx := "", jvcN70179, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_anyType := QuoteHelperFactory():jinit_QuoteHelperFactory_0():getInstance_2( ::getPropertiesHashMap_0(), ::f_pageContext )
            l_helperClass := JR_GetClass( l_anyType )
            l_method := l_helperClass:getMethod_2( e"email", NIL )
            l_result := l_method:invoke_2( l_anyType, NIL )
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70179
            IF ValType( jvcN70179 ) != "C"
                jvcN70179 := JR_Caught( jvcN70179 )
                IF JR_InstanceOf( jvcN70179, "LicensingException" )
                l_e := jvcN70179
            Break( JR_Throwable( l_e ) )
                ELSEIF JR_InstanceOf( jvcN70179, "Exception" )
                l_e := jvcN70179
            l_error := e"Failed to send QuoteRequest emails"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"sendEmail()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN70179 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD doStartTag_0() CLASS QuoteRequestTag
   LOCAL jvrv, jvx := "", jvcN70714, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ( ::getCommand_0() != NIL )
                ::getPropertiesHashMap_0():put_2( StoreFrontData_jcls():getInstance_0():f_NAME, Self:f_storeName )
                IF ( ::getCommand_0():compareTo_1( e"EMAIL" ) == 0 )
                    ::email_0()
                    jvrv := Self:f_EVAL_BODY_INCLUDE
                    jvx := "r"
                    Break( JR_Esc() )
                ELSE
                    jvrv := ::TableTag:doStartTag_0()
                    jvx := "r"
                    Break( JR_Esc() )
                ENDIF
            ENDIF
            jvrv := JR_GetStatic( "QuoteRequestTag", "f_SKIP_BODY" )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70714
            IF ValType( jvcN70714 ) != "C"
                jvcN70714 := JR_Caught( jvcN70714 )
                IF JR_InstanceOf( jvcN70714, "LicensingException" )
                l_e := jvcN70714
            AbResponseHandler_jcls():sendJspTagLicensingRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "QuoteRequestTag", "f_SKIP_BODY" )
                ELSEIF JR_InstanceOf( jvcN70714, "Exception" )
                l_e := jvcN70714
            AbResponseHandler_jcls():sendJspTagRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "QuoteRequestTag", "f_SKIP_BODY" )
                ELSE
                    Break( jvcN70714 )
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



