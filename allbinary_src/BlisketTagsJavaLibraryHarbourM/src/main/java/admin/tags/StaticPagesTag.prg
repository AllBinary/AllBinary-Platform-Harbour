// Generated Code Do Not Modify
// package admin.tags
#include "hbclass.ch"

CREATE CLASS StaticPagesTag INHERIT TableTag
   VAR f_logUtil
   VAR f_xslFile
   METHOD initFields_StaticPagesTag()
   METHOD jinit_StaticPagesTag_0()
   METHOD setXsl_1(l_value)
   METHOD generateStaticPages_0()
   METHOD makePublic_0()
   METHOD doStartTag_0()
ENDCLASS

CREATE CLASS StaticPagesTag_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION StaticPagesTag_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StaticPagesTag_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StaticPagesTag_jstatics
   RETURN Self

METHOD initFields_StaticPagesTag() CLASS StaticPagesTag
   StaticPagesTag_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_StaticPagesTag_0() CLASS StaticPagesTag
   ::TableTag:jinit_TableTag_0()
   ::initFields_StaticPagesTag()
        ::setTagHelperFactory_1( StaticPagesHelperFactory():jinit_StaticPagesHelperFactory_0() )
        ::setTagRequestHelperFactory_1( StaticPagesRequestHelperFactory():jinit_StaticPagesRequestHelperFactory_0() )
   RETURN Self

    
METHOD setXsl_1(l_value) CLASS StaticPagesTag
        Self:f_xslFile := l_value
    RETURN NIL

    
METHOD generateStaticPages_0() CLASS StaticPagesTag
   LOCAL l_anyType, l_helperClass, l_method, l_result, jvrv, jvx := "", jvcN70259, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_anyType := StaticPagesRequestHelperFactory():jinit_StaticPagesRequestHelperFactory_0():getInstance_2( ::getPropertiesHashMap_0(), Self:f_pageContext )
            l_helperClass := JR_GetClass( l_anyType )
            l_method := l_helperClass:getMethod_2( e"generateStaticPages", NIL )
            l_result := l_method:invoke_2( l_anyType, NIL )
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70259
            IF ValType( jvcN70259 ) != "C"
                jvcN70259 := JR_Caught( jvcN70259 )
                IF JR_InstanceOf( jvcN70259, "LicensingException" )
                l_e := jvcN70259
            Break( JR_Throwable( l_e ) )
                ELSEIF JR_InstanceOf( jvcN70259, "Exception" )
                l_e := jvcN70259
            l_error := e"Failed to generate staticpages table"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"generateStaticPages()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN70259 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD makePublic_0() CLASS StaticPagesTag
   LOCAL l_anyType, l_helperClass, l_method, l_result, jvrv, jvx := "", jvcN70801, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_anyType := StaticPagesRequestHelperFactory():jinit_StaticPagesRequestHelperFactory_0():getInstance_2( ::getPropertiesHashMap_0(), Self:f_pageContext )
            l_helperClass := JR_GetClass( l_anyType )
            l_method := l_helperClass:getMethod_2( e"makePublic", NIL )
            l_result := l_method:invoke_2( l_anyType, NIL )
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70801
            IF ValType( jvcN70801 ) != "C"
                jvcN70801 := JR_Caught( jvcN70801 )
                IF JR_InstanceOf( jvcN70801, "LicensingException" )
                l_e := jvcN70801
            Break( JR_Throwable( l_e ) )
                ELSEIF JR_InstanceOf( jvcN70801, "Exception" )
                l_e := jvcN70801
            l_error := e"Failed to makePublic"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"makePublic()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN70801 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD doStartTag_0() CLASS StaticPagesTag
   LOCAL l_output, jvrv, jvx := "", jvcN71339, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ::isEnabled_0()
                IF ( ::getCommand_0() != NIL )
                    IF ( ::getCommand_0():compareTo_1( SearchData_jcls():f_GENERATESTATICPAGES ) == 0 )
                        ::getPropertiesHashMap_0():put_2( TransformInfoData_jcls():getInstance_0():f_TEMPLATEFILENAME, Self:f_xslFile )
                        l_output := ::generateStaticPages_0()
                        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAGEXTRAOUTPUT )
                            Self:f_pageContext:getOut_0():print_1( l_output )
                        ENDIF
                    ELSEIF ( ::getCommand_0():compareTo_1( SearchData_jcls():f_MAKEPUBLIC ) == 0 )
                        l_output := ::makePublic_0()
                        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAGEXTRAOUTPUT )
                            Self:f_pageContext:getOut_0():print_1( l_output )
                        ENDIF
                    ELSE
                        jvrv := ::TableTag:doStartTag_0()
                        jvx := "r"
                        Break( JR_Esc() )
                    ENDIF
                ENDIF
            ENDIF
            jvrv := JR_GetStatic( "StaticPagesTag", "f_SKIP_BODY" )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71339
            IF ValType( jvcN71339 ) != "C"
                jvcN71339 := JR_Caught( jvcN71339 )
                IF JR_InstanceOf( jvcN71339, "LicensingException" )
                l_e := jvcN71339
            AbResponseHandler_jcls():sendJspTagLicensingRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "StaticPagesTag", "f_SKIP_BODY" )
                ELSEIF JR_InstanceOf( jvcN71339, "Exception" )
                l_e := jvcN71339
            AbResponseHandler_jcls():sendJspTagRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "StaticPagesTag", "f_SKIP_BODY" )
                ELSE
                    Break( jvcN71339 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



