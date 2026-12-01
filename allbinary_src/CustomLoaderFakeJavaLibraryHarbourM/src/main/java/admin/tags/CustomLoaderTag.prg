// Generated Code Do Not Modify
// package admin.tags
#include "hbclass.ch"

CREATE CLASS CustomLoaderTag INHERIT CustomTagSupport
   VAR f_logUtil
   VAR f_command
   VAR f_webappPath
   METHOD initFields_CustomLoaderTag()
   METHOD jinit_CustomLoaderTag_0()
   METHOD setCommand_1(l_command)
   METHOD setWebappPath_1(l_value)
   METHOD setCustomLoaderWebappPath_0()
   METHOD doStartTag_0()
ENDCLASS

CREATE CLASS CustomLoaderTag_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CustomLoaderTag_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CustomLoaderTag_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CustomLoaderTag_jstatics
   RETURN Self

METHOD initFields_CustomLoaderTag() CLASS CustomLoaderTag
   CustomLoaderTag_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_CustomLoaderTag_0() CLASS CustomLoaderTag
   ::CustomTagSupport:jinit_CustomTagSupport_0()
   ::initFields_CustomLoaderTag()
   RETURN Self

    
METHOD setCommand_1(l_command) CLASS CustomLoaderTag
        Self:f_command := l_command
    RETURN NIL

    
METHOD setWebappPath_1(l_value) CLASS CustomLoaderTag
        Self:f_webappPath := l_value
    RETURN NIL

    
METHOD setCustomLoaderWebappPath_0() CLASS CustomLoaderTag
   LOCAL l_urlGlobals, jvcN69128, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_urlGlobals := AppUrlGlobals():jinit_AppUrlGlobals_0()
            l_urlGlobals:setWebappPath_1( Self:f_webappPath )
            URLGLOBALS_jcls():init_1( l_urlGlobals )
        RECOVER USING jvcN69128
            IF ValType( jvcN69128 ) != "C"
                jvcN69128 := JR_Caught( jvcN69128 )
                IF JR_InstanceOf( jvcN69128, "Exception" )
                l_e := jvcN69128
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAGERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"setCustomLoaderWebappPath()", l_e )
            ENDIF
                ELSE
                    Break( jvcN69128 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD doStartTag_0() CLASS CustomLoaderTag
   LOCAL jvrv, jvx := "", jvcN69433, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAG )
                Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, ::f_tagStrings:f_DO_START_TAG )
            ENDIF
            IF ( Self:f_command != NIL )
                IF ( Self:f_command:compareTo_1( GLOBALS2_jcls():f_SET ) == 0 )
                    ::setCustomLoaderWebappPath_0()
                ENDIF
            ENDIF
            jvrv := JR_GetStatic( "CustomLoaderTag", "f_SKIP_BODY" )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69433
            IF ValType( jvcN69433 ) != "C"
                jvcN69433 := JR_Caught( jvcN69433 )
                IF JR_InstanceOf( jvcN69433, "LicensingException" )
                l_e := jvcN69433
            AbResponseHandler_jcls():sendJspTagLicensingRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "CustomLoaderTag", "f_SKIP_BODY" )
                ELSEIF JR_InstanceOf( jvcN69433, "Exception" )
                l_e := jvcN69433
            AbResponseHandler_jcls():sendJspTagRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "CustomLoaderTag", "f_SKIP_BODY" )
                ELSE
                    Break( jvcN69433 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



