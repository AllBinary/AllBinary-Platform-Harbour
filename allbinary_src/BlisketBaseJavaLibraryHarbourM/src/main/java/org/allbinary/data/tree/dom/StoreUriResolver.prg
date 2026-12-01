// Generated Code Do Not Modify
// package org.allbinary.data.tree.dom
#include "hbclass.ch"

CREATE CLASS StoreUriResolver INHERIT JObject
   VAR f_logUtil
   VAR f_uriResolverStrings
   VAR f_basicURIResolver
   VAR f_parentTransformInfoInterface
   METHOD initFields_StoreUriResolver()
   METHOD jifaces()
   METHOD jinit_StoreUriResolver_2(l_parentTransformInfoInterface, l_basicURIResolver)
   METHOD resolve_2(l_href, l_base)
   METHOD toString_0()
ENDCLASS

CREATE CLASS StoreUriResolver_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION StoreUriResolver_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StoreUriResolver_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StoreUriResolver_jstatics
   RETURN Self

METHOD initFields_StoreUriResolver() CLASS StoreUriResolver
   StoreUriResolver_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_uriResolverStrings := URIResolverStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS StoreUriResolver
   RETURN " URIResolver " + ::JObject:jifaces()

    
METHOD jinit_StoreUriResolver_2(l_parentTransformInfoInterface, l_basicURIResolver) CLASS StoreUriResolver
   ::JObject:jinit_JObject_0()
   ::initFields_StoreUriResolver()
        Self:f_parentTransformInfoInterface := l_parentTransformInfoInterface
        Self:f_basicURIResolver := l_basicURIResolver
   RETURN Self

    
METHOD resolve_2(l_href, l_base) CLASS StoreUriResolver
   LOCAL l_stringBuffer, l_transformInfoHttpStoreInterface, l_fileAbPath, jvrv, jvx := "", jvcN70595, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_transformInfoHttpStoreInterface := Self:f_parentTransformInfoInterface
            l_stringBuffer:append_1( URLGLOBALS_jcls():getMainPath_0() ):append_1( FREEBLISKET_PATH_GLOBALS_jcls():getInstance_0():f_XSLPATH ):append_1( l_transformInfoHttpStoreInterface:getStoreName_0() ):append_1( AbPathData_jcls():getInstance_0():f_SEPARATOR ):append_1( l_href )
            l_fileAbPath := AbFilePath():jinit_AbFilePath_1( l_stringBuffer:toString_0() )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_XMLLOGGING )
                l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
                l_stringBuffer:append_1( Self:f_uriResolverStrings:f_ATTEMPT )
                l_stringBuffer:append_1( l_href )
                l_stringBuffer:append_1( Self:f_uriResolverStrings:f_BASE )
                l_stringBuffer:append_1( l_base )
                l_stringBuffer:append_1( Self:f_uriResolverStrings:f_NEW_PATH )
                l_stringBuffer:append_1( l_fileAbPath:toString_0() )
                l_stringBuffer:append_1( Self:f_uriResolverStrings:f_NOTE )
                l_stringBuffer:append_1( FREEBLISKET_PATH_GLOBALS_jcls():getInstance_0():f_XSLPATH )
                l_stringBuffer:append_1( Self:f_uriResolverStrings:f_URL_GLOBAL )
                l_stringBuffer:append_1( Self:f_uriResolverStrings:f_REQUIRED_EXTENSION )
                l_stringBuffer:append_1( Self:f_basicURIResolver:getExtension_0() )
                Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, Self:f_uriResolverStrings:f_RESOLVE )
            ENDIF
            jvrv := StreamSource():jinit_StreamSource_1( CryptFileReader():jinit_CryptFileReader_2( TransformInfoTemplateData_jcls():getInstance_0():f_UNCRYPTED_EXTENSION, TransformInfoTemplateData_jcls():getInstance_0():f_ENCRYPTED_EXTENSION ):getInputStream_1( l_fileAbPath ) )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70595
            IF ValType( jvcN70595 ) != "C"
                jvcN70595 := JR_Caught( jvcN70595 )
                IF JR_InstanceOf( jvcN70595, "TransformerException" )
                l_e := jvcN70595
            Break( JR_Throwable( l_e ) )
                ELSEIF JR_InstanceOf( jvcN70595, "Exception" )
                l_e := jvcN70595
            Break( JR_Throwable( TransformerException():jinit_TransformerException_1( l_e ) ) )
                ELSE
                    Break( jvcN70595 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toString_0() CLASS StoreUriResolver
   LOCAL jvrv, jvx := "", jvcN71830, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := ( ( URLGLOBALS_jcls():getMainPath_0() + FREEBLISKET_PATH_GLOBALS_jcls():getInstance_0():f_XSLPATH ) + e"{Store Name if Any}/{import url}" )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71830
            IF ValType( jvcN71830 ) != "C"
                jvcN71830 := JR_Caught( jvcN71830 )
                IF JR_InstanceOf( jvcN71830, "Exception" )
                l_e := jvcN71830
            RETURN e"StoreUriResolver - Does not work without webapp path should be changed"
                ELSE
                    Break( jvcN71830 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



