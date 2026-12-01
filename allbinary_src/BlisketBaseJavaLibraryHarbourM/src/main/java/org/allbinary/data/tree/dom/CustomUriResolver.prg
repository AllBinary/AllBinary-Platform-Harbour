// Generated Code Do Not Modify
// package org.allbinary.data.tree.dom
#include "hbclass.ch"

CREATE CLASS CustomUriResolver INHERIT JObject
   VAR f_logUtil
   VAR f_uriResolverStrings
   VAR f_path
   VAR f_basicURIResolver
   METHOD initFields_CustomUriResolver()
   METHOD jifaces()
   METHOD jinit_CustomUriResolver_2(l_path, l_basicURIResolver)
   METHOD resolve_2(l_href, l_base)
   METHOD toString_0()
ENDCLASS

CREATE CLASS CustomUriResolver_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CustomUriResolver_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CustomUriResolver_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CustomUriResolver_jstatics
   RETURN Self

METHOD initFields_CustomUriResolver() CLASS CustomUriResolver
   CustomUriResolver_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_uriResolverStrings := URIResolverStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS CustomUriResolver
   RETURN " URIResolver " + ::JObject:jifaces()

    
METHOD jinit_CustomUriResolver_2(l_path, l_basicURIResolver) CLASS CustomUriResolver
   ::JObject:jinit_JObject_0()
   ::initFields_CustomUriResolver()
        Self:f_path := l_path
        Self:f_basicURIResolver := l_basicURIResolver
   RETURN Self

    
METHOD resolve_2(l_href, l_base) CLASS CustomUriResolver
   LOCAL l_stringBuffer, l_fileAbPath, jvrv, jvx := "", jvcN69782, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( Self:f_path )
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
            ENDIF
            jvrv := StreamSource():jinit_StreamSource_1( CryptFileReader():jinit_CryptFileReader_2( TransformInfoTemplateData_jcls():getInstance_0():f_UNCRYPTED_EXTENSION, TransformInfoTemplateData_jcls():getInstance_0():f_ENCRYPTED_EXTENSION ):getInputStream_1( l_fileAbPath ) )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69782
            IF ValType( jvcN69782 ) != "C"
                jvcN69782 := JR_Caught( jvcN69782 )
                IF JR_InstanceOf( jvcN69782, "TransformerException" )
                l_e := jvcN69782
            Break( JR_Throwable( l_e ) )
                ELSEIF JR_InstanceOf( jvcN69782, "Exception" )
                l_e := jvcN69782
            Break( JR_Throwable( TransformerException():jinit_TransformerException_1( l_e ) ) )
                ELSE
                    Break( jvcN69782 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toString_0() CLASS CustomUriResolver
        RETURN Self:f_path



