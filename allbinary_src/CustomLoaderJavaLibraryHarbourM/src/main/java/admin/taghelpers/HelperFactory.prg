// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS HelperFactory INHERIT JObject
   VAR f_logUtil
   METHOD initFields_HelperFactory()
   METHOD jinit_HelperFactory_0()
ENDCLASS

CREATE CLASS HelperFactory_jstatics
   METHOD jclinit()
   MESSAGE getInstance_5_AbeClientInformati_102f272829 METHOD jm1(l_abeClientInformation, l_factoryName, l_className, l_hashMap, l_httpServletRequest)
   MESSAGE getInstance_5_AbeClientInformati_6d3cf00309 METHOD jm2(l_abeClientInformation, l_factoryName, l_className, l_hashMap, l_pageContext)
   METHOD getInstance_6(l_abeClientInformation, l_factoryName, l_className, l_hashMap, l_specialhashMap, l_pageContext)
   METHOD getInstance_3(l_abeClientInformation, l_factoryName, l_className)
   METHOD getInstance_5(a1, a2, a3, a4, a5)
ENDCLASS

FUNCTION HelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HelperFactory_jstatics
   RETURN Self

METHOD initFields_HelperFactory() CLASS HelperFactory
   HelperFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_HelperFactory_0() CLASS HelperFactory
   ::JObject:jinit_JObject_0()
   ::initFields_HelperFactory()
   RETURN Self

    
METHOD jm1(l_abeClientInformation, l_factoryName, l_className, l_hashMap, l_httpServletRequest) CLASS HelperFactory_jstatics
   LOCAL l_logUtil, l_params, l_classes, l_abeFactory, l_anyType, jvrv, jvx := "", jvcN69422, l_e, l_error
        l_logUtil := LogUtil_jcls():getInstance_0()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_params := JR_NewArray( 2, NIL )
            l_classes := JR_NewArray( 2, NIL )
            l_abeFactory := AbeFactory_jcls():getInstance_0()
            l_classes[ 1 ] := JR_GetClass( l_hashMap )
            l_classes[ 2 ] := l_abeFactory:getClass_2( l_abeClientInformation, e"javax.servlet.http.HttpServletRequest" )
            l_params[ 1 ] := l_hashMap
            l_params[ 2 ] := l_httpServletRequest
            l_anyType := l_abeFactory:getInstance_4( l_abeClientInformation, l_className, l_classes, l_params )
            jvrv := l_anyType
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69422
            IF ValType( jvcN69422 ) != "C"
                jvcN69422 := JR_Caught( jvcN69422 )
                IF JR_InstanceOf( jvcN69422, "LicensingException" )
                l_e := jvcN69422
            l_error := ( ( ( e"Failed To Get Instance Args: HashMap=" + l_hashMap:toString_0() ) + e" HttpServletRequest=" ) + JR_Str( l_httpServletRequest ) )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORYERROR )
                l_logUtil:put_4( l_error, ( l_factoryName + e"->HelperFactory" ), e"getInstance(String, String, HashMap, PageContext)", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSEIF JR_InstanceOf( jvcN69422, "Exception" )
                l_e := jvcN69422
            l_error := e"Failed To Get Instance"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORYERROR )
                l_logUtil:put_4( l_error, ( l_factoryName + e"->HelperFactory" ), e"getInstance(String, String, HashMap, PageContext)", l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN69422 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD jm2(l_abeClientInformation, l_factoryName, l_className, l_hashMap, l_pageContext) CLASS HelperFactory_jstatics
   LOCAL l_logUtil, l_params, l_classes, l_abeFactory, l_anyType, jvrv, jvx := "", jvcN70524, l_e, l_error, l_commonStrings
        l_logUtil := LogUtil_jcls():getInstance_0()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_params := JR_NewArray( 2, NIL )
            l_classes := JR_NewArray( 2, NIL )
            l_abeFactory := AbeFactory_jcls():getInstance_0()
            l_classes[ 1 ] := JR_GetClass( l_hashMap )
            l_classes[ 2 ] := l_abeFactory:getClass_2( l_abeClientInformation, e"javax.servlet.jsp.PageContext" )
            l_params[ 1 ] := l_hashMap
            l_params[ 2 ] := l_pageContext
            l_anyType := l_abeFactory:getInstance_4( l_abeClientInformation, l_className, l_classes, l_params )
            jvrv := l_anyType
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70524
            IF ValType( jvcN70524 ) != "C"
                jvcN70524 := JR_Caught( jvcN70524 )
                IF JR_InstanceOf( jvcN70524, "LicensingException" )
                l_e := jvcN70524
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORYERROR )
                l_error := ( ( ( e"Failed To Get Instance Args: HashMap=" + l_hashMap:toString_0() ) + e" PageContext=" ) + JR_Str( l_pageContext ) )
                l_logUtil:put_4( l_error, ( l_factoryName + e"->HelperFactory" ), e"getInstance(String, String, HashMap, PageContext)", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSEIF JR_InstanceOf( jvcN70524, "Exception" )
                l_e := jvcN70524
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORYERROR )
                l_commonStrings := CommonStrings_jcls():getInstance_0()
                l_logUtil:put_4( l_commonStrings:f_EXCEPTION, ( l_factoryName + e"->HelperFactory" ), e"getInstance(String, String, HashMap, PageContext)", l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN70524 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD getInstance_6(l_abeClientInformation, l_factoryName, l_className, l_hashMap, l_specialhashMap, l_pageContext) CLASS HelperFactory_jstatics
   LOCAL l_logUtil, l_params, l_classes, l_abeFactory, l_anyType, jvrv, jvx := "", jvcN71653, l_e, l_error, l_commonStrings
        l_logUtil := LogUtil_jcls():getInstance_0()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_params := JR_NewArray( 3, NIL )
            l_classes := JR_NewArray( 3, NIL )
            l_abeFactory := AbeFactory_jcls():getInstance_0()
            l_classes[ 1 ] := JR_GetClass( l_hashMap )
            l_classes[ 2 ] := JR_GetClass( l_specialhashMap )
            l_classes[ 3 ] := l_abeFactory:getClass_2( l_abeClientInformation, e"javax.servlet.jsp.PageContext" )
            l_params[ 1 ] := l_hashMap
            l_params[ 2 ] := l_specialhashMap
            l_params[ 3 ] := l_pageContext
            l_anyType := l_abeFactory:getInstance_4( l_abeClientInformation, l_className, l_classes, l_params )
            jvrv := l_anyType
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71653
            IF ValType( jvcN71653 ) != "C"
                jvcN71653 := JR_Caught( jvcN71653 )
                IF JR_InstanceOf( jvcN71653, "LicensingException" )
                l_e := jvcN71653
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORYERROR )
                l_error := ( ( ( e"Failed To Get Instance Args: HashMap=" + l_hashMap:toString_0() ) + e" PageContext=" ) + JR_Str( l_pageContext ) )
                l_logUtil:put_4( l_error, ( l_factoryName + e"->HelperFactory" ), e"getInstance(String, String, HashMap, PageContext)", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSEIF JR_InstanceOf( jvcN71653, "Exception" )
                l_e := jvcN71653
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORYERROR )
                l_commonStrings := CommonStrings_jcls():getInstance_0()
                l_logUtil:put_4( l_commonStrings:f_EXCEPTION, ( l_factoryName + e"->HelperFactory" ), e"getInstance(String, String, HashMap, PageContext)", l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN71653 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD getInstance_3(l_abeClientInformation, l_factoryName, l_className) CLASS HelperFactory_jstatics
   LOCAL l_logUtil, l_anyType, jvrv, jvx := "", jvcN72892, l_e, l_commonStrings
        l_logUtil := LogUtil_jcls():getInstance_0()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_anyType := AbeFactory_jcls():getInstance_0():getInstance_2( l_abeClientInformation, l_className )
            jvrv := l_anyType
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN72892
            IF ValType( jvcN72892 ) != "C"
                jvcN72892 := JR_Caught( jvcN72892 )
                IF JR_InstanceOf( jvcN72892, "LicensingException" )
                l_e := jvcN72892
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORYERROR )
                l_commonStrings := CommonStrings_jcls():getInstance_0()
                l_logUtil:put_4( l_commonStrings:f_EXCEPTION, ( l_factoryName + e"->HelperFactory" ), e"getInstance(String, String, HashMap, PageContext)", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSEIF JR_InstanceOf( jvcN72892, "Exception" )
                l_e := jvcN72892
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORYERROR )
                l_commonStrings := CommonStrings_jcls():getInstance_0()
                l_logUtil:put_4( l_commonStrings:f_EXCEPTION, ( l_factoryName + e"->HelperFactory" ), e"getInstance(String, String, HashMap, PageContext)", l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN72892 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL


METHOD getInstance_5(a1, a2, a3, a4, a5) CLASS HelperFactory_jstatics
    IF JR_IsA(a1, "AbeClientInformationInterface") .AND. JR_IsStr(a2) .AND. JR_IsStr(a3) .AND. JR_IsA(a4, "HashMap") .AND. JR_IsA(a5, "HttpServletRequest")
        RETURN ::getInstance_5_AbeClientInformati_102f272829(a1, a2, a3, a4, a5)
    ENDIF
    IF JR_IsA(a1, "AbeClientInformationInterface") .AND. JR_IsStr(a2) .AND. JR_IsStr(a3) .AND. JR_IsA(a4, "HashMap") .AND. JR_IsA(a5, "PageContext")
        RETURN ::getInstance_5_AbeClientInformati_6d3cf00309(a1, a2, a3, a4, a5)
    ENDIF
    RETURN ::getInstance_5_AbeClientInformati_102f272829(a1, a2, a3, a4, a5)


