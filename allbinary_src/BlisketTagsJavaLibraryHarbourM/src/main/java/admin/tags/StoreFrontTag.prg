// Generated Code Do Not Modify
// package admin.tags
#include "hbclass.ch"

CREATE CLASS StoreFrontTag INHERIT CustomTagSupport
   VAR f_logUtil
   VAR f_command
   VAR f_storeName
   VAR f_propertiesHashMap
   METHOD initFields_StoreFrontTag()
   METHOD jinit_StoreFrontTag_0()
   METHOD setCommand_1(l_command)
   METHOD setStoreName_1(l_value)
   METHOD getCurrentLocation_0()
   METHOD getCurrentHomeLocation_0()
   METHOD doStartTag_0()
ENDCLASS

CREATE CLASS StoreFrontTag_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION StoreFrontTag_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StoreFrontTag_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StoreFrontTag_jstatics
   RETURN Self

METHOD initFields_StoreFrontTag() CLASS StoreFrontTag
   StoreFrontTag_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_StoreFrontTag_0() CLASS StoreFrontTag
   ::CustomTagSupport:jinit_CustomTagSupport_0()
   ::initFields_StoreFrontTag()
   RETURN Self

    
METHOD setCommand_1(l_command) CLASS StoreFrontTag
        Self:f_command := l_command
    RETURN NIL

    
METHOD setStoreName_1(l_value) CLASS StoreFrontTag
        Self:f_storeName := l_value
    RETURN NIL

    
METHOD getCurrentLocation_0() CLASS StoreFrontTag
   LOCAL l_anyType, l_method, l_result, jvrv, jvx := "", jvcN70919, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_anyType := StoreFrontHelperFactory():jinit_StoreFrontHelperFactory_0():getInstance_2( Self:f_propertiesHashMap, Self:f_pageContext )
            l_method := JR_GetClass( l_anyType ):getMethod_2( e"getCurrentLocation", NIL )
            l_result := l_method:invoke_2( l_anyType, NIL )
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70919
            IF ValType( jvcN70919 ) != "C"
                jvcN70919 := JR_Caught( jvcN70919 )
                IF JR_InstanceOf( jvcN70919, "LicensingException" )
                l_e := jvcN70919
            Break( JR_Throwable( l_e ) )
                ELSEIF JR_InstanceOf( jvcN70919, "Exception" )
                l_e := jvcN70919
            l_error := e"Failed to retrieve current location"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"getCurrentLocation()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN70919 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD getCurrentHomeLocation_0() CLASS StoreFrontTag
   LOCAL l_anyType, l_method, l_result, jvrv, jvx := "", jvcN71422, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_anyType := StoreFrontHelperFactory():jinit_StoreFrontHelperFactory_0():getInstance_2( Self:f_propertiesHashMap, Self:f_pageContext )
            l_method := JR_GetClass( l_anyType ):getMethod_2( e"getCurrentHomeLocation", NIL )
            l_result := l_method:invoke_2( l_anyType, NIL )
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71422
            IF ValType( jvcN71422 ) != "C"
                jvcN71422 := JR_Caught( jvcN71422 )
                IF JR_InstanceOf( jvcN71422, "LicensingException" )
                l_e := jvcN71422
            Break( JR_Throwable( l_e ) )
                ELSEIF JR_InstanceOf( jvcN71422, "Exception" )
                l_e := jvcN71422
            l_error := e"Failed to retrieve current home location"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"getCurrentHomeLocation()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN71422 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD doStartTag_0() CLASS StoreFrontTag
   LOCAL jvrv, jvx := "", jvcN71925, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ( Self:f_command != NIL )
                Self:f_propertiesHashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
                Self:f_propertiesHashMap:put_2( StoreFrontData_jcls():getInstance_0():f_NAME, Self:f_storeName )
                IF ( Self:f_command:compareTo_1( GLOBALS2_jcls():f_GETCURRENTLOCATION ) == 0 )
                    ::f_pageContext:getOut_0():print_1( ::getCurrentLocation_0() )
                ELSEIF ( Self:f_command:compareTo_1( GLOBALS2_jcls():f_GETCURRENTHOMELOCATION ) == 0 )
                    ::f_pageContext:getOut_0():print_1( ::getCurrentHomeLocation_0() )
                ENDIF
            ENDIF
            jvrv := JR_GetStatic( "StoreFrontTag", "f_SKIP_BODY" )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71925
            IF ValType( jvcN71925 ) != "C"
                jvcN71925 := JR_Caught( jvcN71925 )
                IF JR_InstanceOf( jvcN71925, "LicensingException" )
                l_e := jvcN71925
            AbResponseHandler_jcls():sendJspTagLicensingRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "StoreFrontTag", "f_SKIP_BODY" )
                ELSEIF JR_InstanceOf( jvcN71925, "Exception" )
                l_e := jvcN71925
            AbResponseHandler_jcls():sendJspTagRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "StoreFrontTag", "f_SKIP_BODY" )
                ELSE
                    Break( jvcN71925 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



