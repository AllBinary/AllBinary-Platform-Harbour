// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles
#include "hbclass.ch"

CREATE CLASS OpenGLCapabilities INHERIT JObject
   VAR f_logUtil
   VAR f_CUSTOM_GL_SURFACE_VIEW INIT .F.
   VAR f_stringUtil
   VAR f_initialized INIT .F.
   VAR f_glVersionString
   VAR f_glShaderVersionString
   VAR f_shaderVersion INIT 0
   VAR f_glRenderer
   VAR f_glVendor
   VAR f_glExtensions
   VAR f_possiblyAccelerated INIT .F.
   VAR f_acceleratedString
   VAR f_maxTextureSize INIT 0
   VAR f_VERSION_1_0
   VAR f_VERSION_1_1
   VAR f_VERSION_2_0
   VAR f_VERSION_3_0
   VAR f_VERSION_3_1
   VAR f_VERSION_3_2
   VAR f_VERSION_HIGHER_THAN_EXISTS
   VAR f_VERSION_UNK
   VAR f_GL_EXT_GPU_SHADER_100
   VAR f_GL_EXT_GPU_SHADER4
   VAR f_glVersion
   VAR f_glInstanceVersion
   VAR f_glExtensionDrawTexture INIT .F.
   VAR f_glThreedDrawTexture INIT .F.
   VAR f_glExtensionGPUShader4 INIT .F.
   VAR f_glExtensionGPUShader100 INIT .F.
   VAR f_vertexBufferObjectSupport INIT .F.
   METHOD initFields_OpenGLCapabilities()
   METHOD jinit_OpenGLCapabilities_0()
   METHOD isInitialized_0()
   METHOD requireInitialization_0()
   METHOD initCapabilities_1(l_gl)
   METHOD isExtension_1(l_gameFeature)
   METHOD isGlExtensionDrawTexture_0()
   METHOD isGlExtensionGPUShader100_0()
   METHOD isGlExtensionGPUShader4_0()
   METHOD getGlVersion_0()
   METHOD getGlVersionString_0()
   METHOD getGlShaderVersion_0()
   METHOD isGlThreedDrawTexture_0()
   METHOD getGlRenderer_0()
   METHOD isVertexBufferObjectSupport_0()
   METHOD isTextureSizeValid_1(l_widthAndHeight)
   METHOD toString_0()
ENDCLASS

CREATE CLASS OpenGLCapabilities_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION OpenGLCapabilities_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OpenGLCapabilities_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OpenGLCapabilities_jstatics
    ::f_instance := OpenGLCapabilities():jinit_OpenGLCapabilities_0()
   RETURN Self

METHOD initFields_OpenGLCapabilities() CLASS OpenGLCapabilities
   OpenGLCapabilities_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_CUSTOM_GL_SURFACE_VIEW := .T.
    ::f_stringUtil := StringUtil_jcls():getInstance_0()
    ::f_initialized := .F.
    ::f_glVersionString := Self:f_stringUtil:f_EMPTY_STRING
    ::f_glShaderVersionString := Self:f_stringUtil:f_EMPTY_STRING
    ::f_shaderVersion := 0
    ::f_glRenderer := Self:f_stringUtil:f_EMPTY_STRING
    ::f_glVendor := Self:f_stringUtil:f_EMPTY_STRING
    ::f_glExtensions := Self:f_stringUtil:f_EMPTY_STRING
    ::f_acceleratedString := Self:f_stringUtil:f_EMPTY_STRING
    ::f_maxTextureSize := 64
    ::f_VERSION_1_0 := e"1.0"
    ::f_VERSION_1_1 := e"1.1"
    ::f_VERSION_2_0 := e"2.0"
    ::f_VERSION_3_0 := e"3.0"
    ::f_VERSION_3_1 := e"3.1"
    ::f_VERSION_3_2 := e"3.2"
    ::f_VERSION_HIGHER_THAN_EXISTS := e"999.999"
    ::f_VERSION_UNK := e"Unk"
    ::f_GL_EXT_GPU_SHADER_100 := e"GL_ARB_shading_language_100"
    ::f_GL_EXT_GPU_SHADER4 := e"GL_EXT_gpu_shader4"
    ::f_glVersion := Self:f_glVersionString
    ::f_glInstanceVersion := Self:f_VERSION_UNK
   RETURN Self

    
METHOD getInstance_0() CLASS OpenGLCapabilities_jstatics
        RETURN OpenGLCapabilities_jcls():f_instance

    
METHOD jinit_OpenGLCapabilities_0() CLASS OpenGLCapabilities
   ::JObject:jinit_JObject_0()
   ::initFields_OpenGLCapabilities()
   RETURN Self

    
METHOD isInitialized_0() CLASS OpenGLCapabilities
        RETURN Self:f_initialized

    
METHOD requireInitialization_0() CLASS OpenGLCapabilities
    RETURN NIL

    
METHOD initCapabilities_1(l_gl) CLASS OpenGLCapabilities
   LOCAL l_METHOD_NAME, l_features, l_openGLFeatureFactory, l_openGLImageSpecificFactory, l_stringBuffer, l_GL_SHADING_LANGUAGE_VERSION, l_startIndex, jvcN74507, l_e, l_commonStrings, l_stringUtil, l_maxTextureSizeArray, jvcN74094
        l_METHOD_NAME := e"initGLCapabilities"
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_features := Features_jcls():getInstance_0()
            l_openGLFeatureFactory := OpenGLFeatureFactory_jcls():getInstance_0()
            l_openGLImageSpecificFactory := OpenGLImageSpecificFactory_jcls():getInstance_0()
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            Self:f_glVersionString := l_gl:glGetString_1( GL10_jcls():f_GL_VERSION )
            l_GL_SHADING_LANGUAGE_VERSION := 0x8b8c
            Self:f_glShaderVersionString := l_gl:glGetString_1( l_GL_SHADING_LANGUAGE_VERSION )
            IF ( Self:f_glShaderVersionString == NIL )
                Self:f_glShaderVersionString := Self:f_stringUtil:f_EMPTY_STRING
            ENDIF
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                IF ( ( Self:f_glShaderVersionString != NIL ) .AND. ( Self:f_glShaderVersionString:indexOf_1( JR_CharString( 46 ) ) >= 0 ) )
                    l_startIndex := Self:f_glShaderVersionString:lastIndexOf_1( JR_CharString( 32 ) )
                    IF ( l_startIndex >= 0 )
                        Self:f_glShaderVersionString := Self:f_glShaderVersionString:substring_1( JR_I32( l_startIndex + 1 ) )
                    ENDIF
                    Self:f_shaderVersion := Integer_jcls():parseInt_1( Self:f_glShaderVersionString:replace_2( CommonSeps_jcls():getInstance_0():f_PERIOD, StringUtil_jcls():getInstance_0():f_EMPTY_STRING ) )
                ENDIF
            RECOVER USING jvcN74507
                IF ValType( jvcN74507 ) != "C"
                    jvcN74507 := JR_Caught( jvcN74507 )
                    IF JR_InstanceOf( jvcN74507, "Exception" )
                    l_e := jvcN74507
                l_commonStrings := CommonStrings_jcls():getInstance_0()
                Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_METHOD_NAME, l_e )
                    ELSE
                        Break( jvcN74507 )
                    ENDIF
                ENDIF
            END SEQUENCE
            Self:f_glRenderer := l_gl:glGetString_1( GL10_jcls():f_GL_RENDERER )
            Self:f_glVendor := l_gl:glGetString_1( GL10_jcls():f_GL_VENDOR )
            Self:f_glExtensions := l_gl:glGetString_1( GL10_jcls():f_GL_EXTENSIONS )
            IF ( Self:f_glExtensions:indexOf_1( Self:f_GL_EXT_GPU_SHADER_100 ) >= 0 )
                Self:f_glExtensionGPUShader100 := .T.
            ELSE
                Self:f_glExtensionGPUShader100 := .F.
            ENDIF
            IF ( Self:f_glExtensions:indexOf_1( Self:f_GL_EXT_GPU_SHADER4 ) >= 0 )
                Self:f_glExtensionGPUShader4 := .T.
            ELSE
                Self:f_glExtensionGPUShader4 := .F.
            ENDIF
            IF ( Self:f_glRenderer == NIL )
                Self:f_glRenderer := Self:f_stringUtil:f_EMPTY_STRING
            ENDIF
            IF ( Self:f_glRenderer:toLowerCase_0():indexOf_1( e"pixelflinger" ) >= 0 )
                Self:f_acceleratedString := ( e"Probably Not for " + Self:f_glRenderer )
                Self:f_possiblyAccelerated := .F.
            ELSE
                Self:f_acceleratedString := ( e"Probably for " + Self:f_glRenderer )
                Self:f_possiblyAccelerated := .T.
            ENDIF
            Self:f_glExtensionDrawTexture := .F.
            IF ( Self:f_glVersionString == NIL )
                Self:f_glVersionString := Self:f_stringUtil:f_EMPTY_STRING
                Self:f_glVersion := Self:f_VERSION_UNK
            ELSEIF ( Self:f_glVersionString:indexOf_1( e" 1.0" ) >= 0 )
                Self:f_glVersion := Self:f_VERSION_1_0
            ELSEIF ( Self:f_glVersionString:indexOf_1( e" 1.1" ) >= 0 )
                Self:f_glVersion := Self:f_VERSION_1_1
            ELSE
                Self:f_glVersion := Self:f_VERSION_UNK
            ENDIF
            IF JR_InstanceOf( l_gl, "GL11" )
                Self:f_glInstanceVersion := Self:f_VERSION_1_1
            ELSEIF JR_InstanceOf( l_gl, "GL10" )
                Self:f_glInstanceVersion := Self:f_VERSION_1_0
            ENDIF
            IF ( Self:f_glVendor == NIL )
                Self:f_glVendor := Self:f_stringUtil:f_EMPTY_STRING
            ENDIF
            IF ( Self:f_glExtensions == NIL )
                Self:f_glExtensions := Self:f_stringUtil:f_EMPTY_STRING
            ENDIF
            IF Self:f_possiblyAccelerated
                PreLogUtil_jcls():put_3( StringMaker():jinit_StringMaker_0():append_1( e"VBO:?" ):appendboolean_1( (( JR_Eq( Self:f_glInstanceVersion, Self:f_VERSION_1_1 ) )) ):append_1( e"||" ):appendboolean_1( ::isExtension_1( l_openGLFeatureFactory:f_OPENGL_VERTEX_BUFFER_OBJECT ) ):toString_0(), Self, l_METHOD_NAME )
                IF (( ( JR_Eq( Self:f_glInstanceVersion, Self:f_VERSION_1_1 ) ) .OR. ::isExtension_1( l_openGLFeatureFactory:f_OPENGL_VERTEX_BUFFER_OBJECT ) ))
                    IF AndroidUtil_jcls():isAndroid_0()
                        PreLogUtil_jcls():put_3( e"VBO implementation was detected, but disabled by default for Android", Self, l_METHOD_NAME )
                    ELSE
                        PreLogUtil_jcls():put_3( e"VBO implementation was detected, but disabled for now", Self, l_METHOD_NAME )
                    ENDIF
                ENDIF
            ENDIF
            l_stringUtil := StringUtil_jcls():getInstance_0()
            IF l_features:isDefault_1( l_openGLFeatureFactory:f_OPENGL_AUTO_SELECT )
                IF Self:f_vertexBufferObjectSupport
                    l_openGLImageSpecificFactory:setImageFactory_1( OpenGLESGL11VBOImageFactory():jinit_OpenGLESGL11VBOImageFactory_0() )
                ELSE
                    l_stringBuffer:append_1( e"OpenGL is on but " )
                    l_stringBuffer:append_1( l_stringUtil:toString_1( l_openGLFeatureFactory:f_OPENGL_DRAW_TEXTURE ) )
                    l_stringBuffer:append_1( e" was not available" )
                    PreLogUtil_jcls():put_3( l_stringBuffer:toString_0(), Self, l_METHOD_NAME )
                    l_openGLImageSpecificFactory:setImageFactory_1( OpenGLESGL10ImageFactory():jinit_OpenGLESGL10ImageFactory_0() )
                ENDIF
            ELSE
                l_stringBuffer:append_1( l_stringUtil:toString_1( l_openGLFeatureFactory:f_OPENGL_AUTO_SELECT ) )
                l_stringBuffer:append_1( e" is not on" )
                PreLogUtil_jcls():put_3( l_stringBuffer:toString_0(), Self, l_METHOD_NAME )
                l_openGLImageSpecificFactory:setImageFactory_1( OpenGLESGL10ImageFactory():jinit_OpenGLESGL10ImageFactory_0() )
            ENDIF
            l_maxTextureSizeArray := JR_NewArray( 1, 0 )
            l_gl:glGetIntegerv_3( GL10_jcls():f_GL_MAX_TEXTURE_SIZE, l_maxTextureSizeArray, 0 )
            Self:f_maxTextureSize := l_maxTextureSizeArray[ 1 ]
            Self:f_initialized := .T.
        RECOVER USING jvcN74094
            IF ValType( jvcN74094 ) != "C"
                jvcN74094 := JR_Caught( jvcN74094 )
                IF JR_InstanceOf( jvcN74094, "Exception" )
                l_e := jvcN74094
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_METHOD_NAME, l_e )
                ELSE
                    Break( jvcN74094 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD isExtension_1(l_gameFeature) CLASS OpenGLCapabilities
   LOCAL l_index
        l_index := Self:f_glExtensions:indexOf_1( l_gameFeature:getName_0() )
        IF ( l_index >= 0 )
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL

    
METHOD isGlExtensionDrawTexture_0() CLASS OpenGLCapabilities
        ::requireInitialization_0()
        RETURN Self:f_glExtensionDrawTexture

    
METHOD isGlExtensionGPUShader100_0() CLASS OpenGLCapabilities
        RETURN Self:f_glExtensionGPUShader100

    
METHOD isGlExtensionGPUShader4_0() CLASS OpenGLCapabilities
        ::requireInitialization_0()
        RETURN Self:f_glExtensionGPUShader4

    
METHOD getGlVersion_0() CLASS OpenGLCapabilities
        ::requireInitialization_0()
        RETURN Self:f_glVersion

    
METHOD getGlVersionString_0() CLASS OpenGLCapabilities
        ::requireInitialization_0()
        RETURN Self:f_glVersionString

    
METHOD getGlShaderVersion_0() CLASS OpenGLCapabilities
        ::requireInitialization_0()
        RETURN Self:f_glShaderVersionString

    
METHOD isGlThreedDrawTexture_0() CLASS OpenGLCapabilities
        ::requireInitialization_0()
        RETURN Self:f_glThreedDrawTexture

    
METHOD getGlRenderer_0() CLASS OpenGLCapabilities
        ::requireInitialization_0()
        RETURN Self:f_glRenderer

    
METHOD isVertexBufferObjectSupport_0() CLASS OpenGLCapabilities
        ::requireInitialization_0()
        RETURN Self:f_vertexBufferObjectSupport

    
METHOD isTextureSizeValid_1(l_widthAndHeight) CLASS OpenGLCapabilities
        ::requireInitialization_0()
        IF ( Self:f_maxTextureSize >= l_widthAndHeight )
            RETURN .T.
        ENDIF
        RETURN .F.

    
METHOD toString_0() CLASS OpenGLCapabilities
   LOCAL l_commonSeps, l_stringBuffer, l_tokenizer, l_list, l_size, l_index, jvforN79164, jvcN78983, l_e, l_commonStrings
        l_commonSeps := CommonSeps_jcls():getInstance_0()
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( e"GL_VERSION: " )
        l_stringBuffer:append_1( Self:f_glVersionString )
        l_stringBuffer:append_1( e" GL_SHADING_LANGUAGE_VERSION: " )
        l_stringBuffer:append_1( Self:f_glShaderVersionString )
        l_stringBuffer:append_1( e" GL_RENDERER: " )
        l_stringBuffer:append_1( Self:f_glRenderer )
        l_stringBuffer:append_1( e" GL_VENDOR: " )
        l_stringBuffer:append_1( Self:f_glVendor )
        l_stringBuffer:append_1( l_commonSeps:f_NEW_LINE )
        l_stringBuffer:append_1( e" Is Accelerated: " )
        l_stringBuffer:append_1( Self:f_acceleratedString )
        l_stringBuffer:append_1( l_commonSeps:f_NEW_LINE )
        l_stringBuffer:append_1( e" VBO Support: " )
        l_stringBuffer:appendboolean_1( ::isVertexBufferObjectSupport_0() )
        l_stringBuffer:append_1( l_commonSeps:f_NEW_LINE )
        l_stringBuffer:append_1( e" Max Texture Size: " )
        l_stringBuffer:appendint_1( Self:f_maxTextureSize )
        l_stringBuffer:append_1( l_commonSeps:f_NEW_LINE )
        l_stringBuffer:append_1( e" GL_EXTENSIONS: " )
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_tokenizer := Tokenizer():jinit_Tokenizer_1( l_commonSeps:f_SPACE )
            l_list := l_tokenizer:getTokensFromString_2( Self:f_glExtensions, BasicArrayListD():jinit_BasicArrayListD_0() )
            l_size := l_list:size_0()
            l_index := 0
            jvforN79164 := .T.
            DO WHILE IIF( jvforN79164, ( jvforN79164 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_stringBuffer:append_1( l_commonSeps:f_NEW_LINE )
                l_stringBuffer:append_1( Self:f_stringUtil:toString_1( l_list:f_objectArray[ l_index + 1 ] ) )
            ENDDO
        RECOVER USING jvcN78983
            IF ValType( jvcN78983 ) != "C"
                jvcN78983 := JR_Caught( jvcN78983 )
                IF JR_InstanceOf( jvcN78983, "Exception" )
                l_e := jvcN78983
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            PreLogUtil_jcls():putOE_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_TOSTRING, l_e )
                ELSE
                    Break( jvcN78983 )
                ENDIF
            ENDIF
        END SEQUENCE
        RETURN l_stringBuffer:toString_0()



