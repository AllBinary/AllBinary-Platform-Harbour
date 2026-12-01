// Generated Code Do Not Modify
// package org.allbinary.data.tree.dom
#include "hbclass.ch"

CREATE CLASS ContextUriResolver INHERIT JObject
   VAR f_logUtil
   VAR f_uriResolverStrings
   VAR f_basicURIResolver
   METHOD initFields_ContextUriResolver()
   METHOD jifaces()
   METHOD jinit_ContextUriResolver_1(l_basicURIResolver)
   METHOD resolve_2(l_href, l_base)
   METHOD toString_0()
ENDCLASS

CREATE CLASS ContextUriResolver_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ContextUriResolver_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ContextUriResolver_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ContextUriResolver_jstatics
   RETURN Self

METHOD initFields_ContextUriResolver() CLASS ContextUriResolver
   ContextUriResolver_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_uriResolverStrings := URIResolverStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS ContextUriResolver
   RETURN " URIResolver " + ::JObject:jifaces()

    
METHOD jinit_ContextUriResolver_1(l_basicURIResolver) CLASS ContextUriResolver
   ::JObject:jinit_JObject_0()
   ::initFields_ContextUriResolver()
        Self:f_basicURIResolver := l_basicURIResolver
   RETURN Self

    
METHOD resolve_2(l_href, l_base) CLASS ContextUriResolver
   LOCAL l_stringBuffer, l_fileAbPath, jvrv, jvx := "", jvcN69702, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( URLGLOBALS_jcls():getMainPath_0() )
            l_stringBuffer:append_1( FREEBLISKET_PATH_GLOBALS_jcls():getInstance_0():f_XSLPATH )
            l_stringBuffer:append_1( FREEBLISKET_PATH_GLOBALS_jcls():getInstance_0():f_INSTALLPATH )
            l_stringBuffer:append_1( AbPathData_jcls():getInstance_0():f_SEPARATOR )
            l_stringBuffer:append_1( l_href )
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
        RECOVER USING jvcN69702
            IF ValType( jvcN69702 ) != "C"
                jvcN69702 := JR_Caught( jvcN69702 )
                IF JR_InstanceOf( jvcN69702, "TransformerException" )
                l_e := jvcN69702
            Break( JR_Throwable( l_e ) )
                ELSEIF JR_InstanceOf( jvcN69702, "Exception" )
                l_e := jvcN69702
            Break( JR_Throwable( TransformerException():jinit_TransformerException_1( l_e ) ) )
                ELSE
                    Break( jvcN69702 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toString_0() CLASS ContextUriResolver
   LOCAL jvrv, jvx := "", jvcN70924, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := ( ( URLGLOBALS_jcls():getMainPath_0() + FREEBLISKET_PATH_GLOBALS_jcls():getInstance_0():f_INSTALLPATH ) + Self:f_uriResolverStrings:f_IMPORT_URL )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70924
            IF ValType( jvcN70924 ) != "C"
                jvcN70924 := JR_Caught( jvcN70924 )
                IF JR_InstanceOf( jvcN70924, "Exception" )
                l_e := jvcN70924
            RETURN e"ContextUriResolver - Does not work without webapp path should be changed"
                ELSE
                    Break( jvcN70924 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



