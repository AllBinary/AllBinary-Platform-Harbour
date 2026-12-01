// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform
#include "hbclass.ch"

CREATE CLASS BasicTransformer INHERIT AbTransformer
   VAR f_logUtil
   VAR f_streamUtil
   VAR f_abeClientInformation
   METHOD initFields_BasicTransformer()
   METHOD jinit_BasicTransformer_2(l_abeClientInformation, l_transformInfoInterface)
   METHOD setEncryptedTemplateFileAsInputStream_1(l_file)
   METHOD setEncryptedTemplateAsInputStream_0()
   METHOD setTemplateAsInputStream_0()
ENDCLASS

CREATE CLASS BasicTransformer_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicTransformer_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicTransformer_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicTransformer_jstatics
   RETURN Self

METHOD initFields_BasicTransformer() CLASS BasicTransformer
   BasicTransformer_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_streamUtil := StreamUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_BasicTransformer_2(l_abeClientInformation, l_transformInfoInterface) CLASS BasicTransformer
        ::AbTransformer:jinit_AbTransformer_1( l_transformInfoInterface )
        ::initFields_BasicTransformer()
        Self:f_abeClientInformation := l_abeClientInformation
        ::setTemplateAsInputStream_0()
   RETURN Self

    
METHOD setEncryptedTemplateFileAsInputStream_1(l_file) CLASS BasicTransformer
   LOCAL l_outputStream, l_inputStream, l_abCrypt, l_decrypted, jvcN73433, l_e, l_stringBuffer
        l_outputStream := NIL
        l_inputStream := NIL
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_outputStream := ByteArrayOutputStream():jinit_ByteArrayOutputStream_0()
            l_inputStream := AbFileInputStream_jcls():createFromAbFile_1( l_file )
            l_outputStream := Self:f_streamUtil:get_3( l_inputStream, l_outputStream, JR_NewArray( 16384, 0 ) )
            l_abCrypt := AbCrypt():jinit_AbCrypt_2( KeySpecFactory_jcls():f_DESEDE, AbKeys_jcls():getInstance_0():getKey_2( Self:f_abeClientInformation, l_file:getAbsolutePath_0() ) )
            l_decrypted := l_abCrypt:decrypt_1( l_outputStream:toByteArray_0() )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORY )
                Self:f_logUtil:putF_3( ( e"Decrypted Template: \n" + JR_Str( String_jcls():newString_1( l_decrypted ) ) ), Self, e"setEncryptedTemplateFileAsInputStream(file)" )
            ENDIF
            ::setInputStream_1( ByteArrayInputStream():jinit_ByteArrayInputStream_1( l_decrypted ) )
            ::setURIResolver_1( BasicUriResolver():jinit_BasicUriResolver_1( TransformInfoTemplateData_jcls():getInstance_0():f_ENCRYPTED_EXTENSION ) )
        RECOVER USING jvcN73433
            IF ValType( jvcN73433 ) != "C"
                jvcN73433 := JR_Caught( jvcN73433 )
                IF JR_InstanceOf( jvcN73433, "Exception" )
                l_e := jvcN73433
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORYERROR )
                l_stringBuffer := StringMaker():jinit_StringMaker_0()
                l_stringBuffer:append_1( e"Failed to get Encrypted File: " )
                l_stringBuffer:append_1( l_file:getPath_0() )
                l_stringBuffer:append_1( e" \nName:" )
                l_stringBuffer:append_1( l_file:getName_0() )
                Self:f_logUtil:put_4( l_stringBuffer:toString_0(), Self, e"setEncryptedTemplateFileAsInputStream()", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN73433 )
                ENDIF
            ENDIF
        ALWAYS
            Self:f_streamUtil:close_1( l_outputStream )
            Self:f_streamUtil:close_1( l_inputStream )
        END SEQUENCE
    RETURN NIL

    
METHOD setEncryptedTemplateAsInputStream_0() CLASS BasicTransformer
   LOCAL l_outputStream, l_inputStream, l_abCrypt, l_decrypted, jvcN74577, l_e
        l_outputStream := NIL
        l_inputStream := NIL
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_outputStream := ByteArrayOutputStream():jinit_ByteArrayOutputStream_0()
            l_inputStream := ByteArrayInputStream():jinit_ByteArrayInputStream_1( ::getTransformInfoInterface_0():getTemplate_0():getBytes_0() )
            l_outputStream := Self:f_streamUtil:get_3( l_inputStream, l_outputStream, JR_NewArray( 16384, 0 ) )
            l_abCrypt := AbCrypt():jinit_AbCrypt_2( KeySpecFactory_jcls():f_DESEDE, AbKeys_jcls():getInstance_0():getKey_2( Self:f_abeClientInformation, ::getTransformInfoInterface_0():getName_0() ) )
            l_decrypted := l_abCrypt:decrypt_1( l_outputStream:toByteArray_0() )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORY )
                Self:f_logUtil:putF_3( ( e"Decrypted Template: \n" + l_decrypted:toString_0() ), Self, e"setEncryptedTemplateAsInputStream()" )
            ENDIF
            ::setInputStream_1( ByteArrayInputStream():jinit_ByteArrayInputStream_1( l_decrypted ) )
            ::setURIResolver_1( BasicUriResolver():jinit_BasicUriResolver_1( TransformInfoTemplateData_jcls():getInstance_0():f_ENCRYPTED_EXTENSION ) )
        RECOVER USING jvcN74577
            IF ValType( jvcN74577 ) != "C"
                jvcN74577 := JR_Caught( jvcN74577 )
                IF JR_InstanceOf( jvcN74577, "Exception" )
                l_e := jvcN74577
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORYERROR )
                Self:f_logUtil:put_4( ( e"Failed to set with template: " + JR_Str( ::getTransformInfoInterface_0():getTemplateFilePath_0() ) ), Self, e"setEncryptedTemplateFileAsInputStream()", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN74577 )
                ENDIF
            ENDIF
        ALWAYS
            Self:f_streamUtil:close_1( l_outputStream )
            Self:f_streamUtil:close_1( l_inputStream )
        END SEQUENCE
    RETURN NIL

    
METHOD setTemplateAsInputStream_0() CLASS BasicTransformer
   LOCAL l_inputStream, l_outputStream, l_transformInfoTemplateData, l_pathUtil, l_extension, l_filePath, l_stringBuffer, l_encFile, jvrv, jvx := "", l_file, jvcN75542, l_e
        l_inputStream := NIL
        l_outputStream := NIL
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORY )
                Self:f_logUtil:putF_3( ::getTransformInfoInterface_0():log_0(), Self, e"setTemplateAsInputStream()" )
            ENDIF
            l_transformInfoTemplateData := TransformInfoTemplateData_jcls():getInstance_0()
            l_pathUtil := PathUtil_jcls():getInstance_0()
            IF ( ::getTransformInfoInterface_0():getTemplateFilePath_0() != NIL )
                l_extension := l_pathUtil:getExtensionWithAbPath_1( ::getTransformInfoInterface_0():getTemplateFilePath_0() )
                l_filePath := l_pathUtil:getWithoutExtensionWithAbPath_1( ::getTransformInfoInterface_0():getTemplateFilePath_0() )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORY )
                    Self:f_logUtil:putF_3( ::getTransformInfoInterface_0():log_0(), Self, e"setTemplateAsInputStream()" )
                ENDIF
                IF ( l_extension:compareTo_1( l_transformInfoTemplateData:f_UNCRYPTED_EXTENSION ) == 0 )
                    l_stringBuffer := StringMaker():jinit_StringMaker_0()
                    l_stringBuffer:append_1( l_filePath )
                    l_stringBuffer:append_1( AbPathData_jcls():getInstance_0():f_EXTENSION_SEP )
                    l_stringBuffer:append_1( l_transformInfoTemplateData:f_ENCRYPTED_EXTENSION )
                    l_encFile := AbFile_jcls():createAbFile_1( l_stringBuffer:toString_0() )
                    IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORY )
                        Self:f_logUtil:putF_3( ::getTransformInfoInterface_0():log_0(), Self, e"setTemplateAsInputStream()" )
                    ENDIF
                    IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORY )
                        l_stringBuffer := StringMaker():jinit_StringMaker_0()
                        l_stringBuffer:append_1( e"Encrypted Template File isFile=" )
                        l_stringBuffer:appendboolean_1( l_encFile:isFile_0() )
                        l_stringBuffer:append_1( e"\nEncTemplateFilePath: " )
                        l_stringBuffer:append_1( l_encFile:getPath_0() )
                        Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"setTemplateAsInputStream()" )
                    ENDIF
                    IF l_encFile:isFile_0()
                        ::setEncryptedTemplateFileAsInputStream_1( l_encFile )
                        jvrv := NIL
                        jvx := "r"
                        Break( JR_Esc() )
                    ELSE
                        l_file := AbFile_jcls():createAbFileFromAbPath_1( ::getTransformInfoInterface_0():getTemplateFilePath_0() )
                        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORY )
                            Self:f_logUtil:putF_3( ::getTransformInfoInterface_0():log_0(), Self, e"setTemplateAsInputStream()" )
                        ENDIF
                        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORY )
                            Self:f_logUtil:putF_3( ( e"Template File isFile=" + JR_BoolString( l_file:isFile_0() ) ), Self, e"setTemplateAsInputStream()" )
                        ENDIF
                        IF l_file:isFile_0()
                            l_inputStream := AbFileInputStream_jcls():createFromAbFile_1( l_file )
                            l_outputStream := ByteArrayOutputStream():jinit_ByteArrayOutputStream_0()
                            l_outputStream := Self:f_streamUtil:get_3( l_inputStream, l_outputStream, JR_NewArray( 16384, 0 ) )
                            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORY )
                                Self:f_logUtil:putF_3( ( e"Template: " + l_outputStream:toString_0() ), Self, e"getTemplateAsInputStream()" )
                            ENDIF
                            ::setInputStream_1( ByteArrayInputStream():jinit_ByteArrayInputStream_1( l_outputStream:toByteArray_0() ) )
                            ::setURIResolver_1( BasicUriResolver():jinit_BasicUriResolver_1( l_transformInfoTemplateData:f_UNCRYPTED_EXTENSION ) )
                            jvrv := NIL
                            jvx := "r"
                            Break( JR_Esc() )
                        ENDIF
                    ENDIF
                ELSEIF ( l_extension:compareTo_1( l_transformInfoTemplateData:f_ENCRYPTED_EXTENSION ) == 0 )
                    l_stringBuffer := StringMaker():jinit_StringMaker_0()
                    l_stringBuffer:append_1( l_filePath )
                    l_stringBuffer:append_1( AbPathData_jcls():getInstance_0():f_EXTENSION_SEP )
                    l_stringBuffer:append_1( l_transformInfoTemplateData:f_ENCRYPTED_EXTENSION )
                    l_file := AbFile_jcls():createAbFile_1( l_stringBuffer:toString_0() )
                    IF l_file:isFile_0()
                        ::setEncryptedTemplateFileAsInputStream_1( l_file )
                    ENDIF
                ELSE
                    Break( JR_Throwable( Exception():jinit_Exception_1( ( e"View Template File Type Is Not Recognized: " + JR_Str( ::getTransformInfoInterface_0():getTemplateFilePath_0() ) ) ) ) )
                ENDIF
            ELSE
                ::setEncryptedTemplateAsInputStream_0()
            ENDIF
        RECOVER USING jvcN75542
            IF ValType( jvcN75542 ) != "C"
                jvcN75542 := JR_Caught( jvcN75542 )
                IF JR_InstanceOf( jvcN75542, "Exception" )
                l_e := jvcN75542
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORYERROR )
                Self:f_logUtil:put_4( e"Failed to get Template Data", Self, e"setTemplateAsInputStream()", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN75542 )
                ENDIF
            ENDIF
        ALWAYS
            Self:f_streamUtil:close_1( l_outputStream )
            Self:f_streamUtil:close_1( l_inputStream )
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        Break( JR_Throwable( Exception():jinit_Exception_1( e"Error setTemplateAsInputStream()" ) ) )



