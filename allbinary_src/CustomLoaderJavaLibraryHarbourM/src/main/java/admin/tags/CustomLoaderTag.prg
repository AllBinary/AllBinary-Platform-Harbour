// Generated Code Do Not Modify
// package admin.tags
#include "hbclass.ch"

CREATE CLASS CustomLoaderTag INHERIT CustomTagSupport
   VAR f_logUtil
   VAR f_command
   VAR f_webappPath
   VAR f_propertiesHashMap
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
   LOCAL l_anyType, l_helperClass, l_methodParams, l_methodArgs, l_setMethod, jvcN70964, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_anyType := CustomLoaderHelperFactory():jinit_CustomLoaderHelperFactory_0():getInstance_2( Self:f_propertiesHashMap, ::f_pageContext )
            l_helperClass := JR_GetClass( l_anyType )
            l_methodParams := { JR_GetClass( Self:f_webappPath ) }
            l_methodArgs := { Self:f_webappPath }
            l_setMethod := l_helperClass:getMethod_2( e"setWebappPath", l_methodParams )
            l_setMethod:invoke_2( l_anyType, l_methodArgs )
        RECOVER USING jvcN70964
            IF ValType( jvcN70964 ) != "C"
                jvcN70964 := JR_Caught( jvcN70964 )
                IF JR_InstanceOf( jvcN70964, "LicensingException" )
                l_e := jvcN70964
            Break( JR_Throwable( l_e ) )
                ELSEIF JR_InstanceOf( jvcN70964, "Exception" )
                l_e := jvcN70964
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAGERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"setCustomLoaderWebappPath()", l_e )
            ENDIF
                ELSE
                    Break( jvcN70964 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD doStartTag_0() CLASS CustomLoaderTag
   LOCAL jvrv, jvx := "", jvcN71522, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAG )
                Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, ::f_tagStrings:f_DO_START_TAG )
            ENDIF
            IF ( Self:f_command != NIL )
                Self:f_propertiesHashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
                IF ( Self:f_command:compareTo_1( GLOBALS2_jcls():f_SET ) == 0 )
                    ::setCustomLoaderWebappPath_0()
                ENDIF
            ENDIF
            jvrv := JR_GetStatic( "CustomLoaderTag", "f_SKIP_BODY" )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71522
            IF ValType( jvcN71522 ) != "C"
                jvcN71522 := JR_Caught( jvcN71522 )
                IF JR_InstanceOf( jvcN71522, "LicensingException" )
                l_e := jvcN71522
            AbResponseHandler_jcls():sendJspTagLicensingRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "CustomLoaderTag", "f_SKIP_BODY" )
                ELSEIF JR_InstanceOf( jvcN71522, "Exception" )
                l_e := jvcN71522
            AbResponseHandler_jcls():sendJspTagRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "CustomLoaderTag", "f_SKIP_BODY" )
                ELSE
                    Break( jvcN71522 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



