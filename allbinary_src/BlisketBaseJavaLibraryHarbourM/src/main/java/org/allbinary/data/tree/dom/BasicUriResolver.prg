// Generated Code Do Not Modify
// package org.allbinary.data.tree.dom
#include "hbclass.ch"

CREATE CLASS BasicUriResolver INHERIT JObject
   VAR f_logUtil
   VAR f_uriResolverStrings
   VAR f_extension
   METHOD initFields_BasicUriResolver()
   METHOD jifaces()
   METHOD jinit_BasicUriResolver_1(l_extension)
   METHOD getExtension_0()
   METHOD resolve_2(l_href, l_base)
   METHOD toString_0()
ENDCLASS

CREATE CLASS BasicUriResolver_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicUriResolver_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicUriResolver_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicUriResolver_jstatics
   RETURN Self

METHOD initFields_BasicUriResolver() CLASS BasicUriResolver
   BasicUriResolver_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_uriResolverStrings := URIResolverStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS BasicUriResolver
   RETURN " URIResolver " + ::JObject:jifaces()

    
METHOD jinit_BasicUriResolver_1(l_extension) CLASS BasicUriResolver
   ::JObject:jinit_JObject_0()
   ::initFields_BasicUriResolver()
        Self:f_extension := l_extension
   RETURN Self

    
METHOD getExtension_0() CLASS BasicUriResolver
        RETURN Self:f_extension

    
METHOD resolve_2(l_href, l_base) CLASS BasicUriResolver
   LOCAL l_stringBuffer, l_abPath, jvrv, jvx := "", jvcN69683, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( URLGLOBALS_jcls():getMainPath_0() )
            l_stringBuffer:append_1( FREEBLISKET_PATH_GLOBALS_jcls():getInstance_0():f_XSLPATH )
            l_stringBuffer:append_1( l_href )
            l_abPath := AbFilePath():jinit_AbFilePath_1( l_stringBuffer:toString_0() )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_XMLLOGGING )
                l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
                l_stringBuffer:append_1( Self:f_uriResolverStrings:f_ATTEMPT )
                l_stringBuffer:append_1( l_href )
                l_stringBuffer:append_1( Self:f_uriResolverStrings:f_BASE )
                l_stringBuffer:append_1( l_base )
                l_stringBuffer:append_1( Self:f_uriResolverStrings:f_NEW_PATH )
                l_stringBuffer:append_1( l_abPath:toString_0() )
                l_stringBuffer:append_1( Self:f_uriResolverStrings:f_NOTE )
                l_stringBuffer:append_1( FREEBLISKET_PATH_GLOBALS_jcls():getInstance_0():f_XSLPATH )
                l_stringBuffer:append_1( Self:f_uriResolverStrings:f_URL_GLOBAL )
                l_stringBuffer:append_1( Self:f_uriResolverStrings:f_REQUIRED_EXTENSION )
                l_stringBuffer:append_1( Self:f_extension )
                Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, Self:f_uriResolverStrings:f_RESOLVE )
            ENDIF
            jvrv := StreamSource():jinit_StreamSource_1( CryptFileReader():jinit_CryptFileReader_2( TransformInfoTemplateData_jcls():getInstance_0():f_UNCRYPTED_EXTENSION, TransformInfoTemplateData_jcls():getInstance_0():f_ENCRYPTED_EXTENSION ):getInputStream_1( l_abPath ) )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69683
            IF ValType( jvcN69683 ) != "C"
                jvcN69683 := JR_Caught( jvcN69683 )
                IF JR_InstanceOf( jvcN69683, "TransformerException" )
                l_e := jvcN69683
            Break( JR_Throwable( l_e ) )
                ELSEIF JR_InstanceOf( jvcN69683, "Exception" )
                l_e := jvcN69683
            Break( JR_Throwable( TransformerException():jinit_TransformerException_1( l_e ) ) )
                ELSE
                    Break( jvcN69683 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toString_0() CLASS BasicUriResolver
   LOCAL l_stringBuffer, jvrv, jvx := "", jvcN70815, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( URLGLOBALS_jcls():getMainPath_0() )
            l_stringBuffer:append_1( FREEBLISKET_PATH_GLOBALS_jcls():getInstance_0():f_XSLPATH )
            l_stringBuffer:append_1( Self:f_uriResolverStrings:f_IMPORT_URL )
            jvrv := l_stringBuffer:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70815
            IF ValType( jvcN70815 ) != "C"
                jvcN70815 := JR_Caught( jvcN70815 )
                IF JR_InstanceOf( jvcN70815, "Exception" )
                l_e := jvcN70815
            RETURN e"BasicUriResolver - Does not work without webapp path should be changed"
                ELSE
                    Break( jvcN70815 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



