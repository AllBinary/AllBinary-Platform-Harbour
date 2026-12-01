// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles
#include "hbclass.ch"

CREATE CLASS OpenGLConfiguration INHERIT JObject
   VAR f_logUtil
   VAR f_FILE
   VAR f_commonStrings
   VAR f_tsUtil
   VAR f_opengl INIT .F.
   VAR f_type
   VAR f_imageColor
   VAR f_color
   VAR f_versionSelector
   METHOD initFields_OpenGLConfiguration()
   METHOD jinit_OpenGLConfiguration_0()
   METHOD read_0()
   METHOD write_0()
   METHOD init_0()
   METHOD update_2(l_gameFeature, l_colorLocked)
   METHOD setOpenGL_1(l_opengl)
   METHOD isOpenGL_0()
   METHOD setImageColor_1(l_imageColor)
   METHOD getImageColor_0()
   METHOD setColor_1(l_color)
   METHOD getColor_0()
   METHOD setVersionSelector_1(l_versionSelector)
   METHOD getVersionSelector_0()
   METHOD setType_1(l_type)
   METHOD getType_0()
   METHOD toString_0()
ENDCLASS

CREATE CLASS OpenGLConfiguration_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION OpenGLConfiguration_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OpenGLConfiguration_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OpenGLConfiguration_jstatics
    ::f_instance := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
   RETURN Self

METHOD initFields_OpenGLConfiguration() CLASS OpenGLConfiguration
   OpenGLConfiguration_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_FILE := e"OpenGLConfiguration.dat"
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_tsUtil := TsUtil_jcls():getInstance_0()
    ::f_opengl := .F.
    ::f_type := OpenGLFeatureFactory_jcls():getInstance_0():f_OPENGL_AS_GAME_THREAD
    ::f_imageColor := OpenGLFeatureFactory_jcls():getInstance_0():f_IMAGE_COLOR_DEPTH_4444
    ::f_color := OpenGLFeatureFactory_jcls():getInstance_0():f_IMAGE_COLOR_DEPTH_4444
    ::f_versionSelector := OpenGLFeatureFactory_jcls():getInstance_0():f_OPENGL_AUTO_SELECT
   RETURN Self

    
METHOD getInstance_0() CLASS OpenGLConfiguration_jstatics
        IF ( JR_Eq( OpenGLConfiguration_jcls():f_instance, NullUtil_jcls():getInstance_0():f_NULL_OBJECT ) )
            OpenGLConfiguration_jcls():f_instance := OpenGLConfiguration():jinit_OpenGLConfiguration_0()
        ENDIF
        RETURN OpenGLConfiguration_jcls():f_instance

    
METHOD jinit_OpenGLConfiguration_0() CLASS OpenGLConfiguration
   LOCAL jvcN72864, l_e
   ::JObject:jinit_JObject_0()
   ::initFields_OpenGLConfiguration()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF FileFactory_jcls():getInstance_0():isFile_1( Self:f_FILE )
                ::read_0()
            ELSE
                ::write_0()
            ENDIF
        RECOVER USING jvcN72864
            IF ValType( jvcN72864 ) != "C"
                jvcN72864 := JR_Caught( jvcN72864 )
                IF JR_InstanceOf( jvcN72864, "Exception" )
                l_e := jvcN72864
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_CONSTRUCTOR, l_e )
                ELSE
                    Break( jvcN72864 )
                ENDIF
            ENDIF
        END SEQUENCE
   RETURN Self

    
METHOD read_0() CLASS OpenGLConfiguration
   LOCAL l_openGLFeatureFactory, l_fileInputStreamFactory, l_fileInputStream, l_dataInputStream, l_openGLValue, l_version, l_type, l_imageColor, l_color
        l_openGLFeatureFactory := OpenGLFeatureFactory_jcls():getInstance_0()
        l_fileInputStreamFactory := FileStreamFactory_jcls():getInstance_0()
        l_fileInputStream := l_fileInputStreamFactory:getFileInputStreamInstance_2( StringUtil_jcls():getInstance_0():f_EMPTY_STRING, Self:f_FILE )
        l_dataInputStream := DataInputStream():jinit_DataInputStream_1( l_fileInputStream )
        l_openGLValue := l_dataInputStream:readInt_0()
        IF ( l_openGLValue == 0 )
            ::setOpenGL_1( .F. )
        ELSEIF ( l_openGLValue == 1 )
            ::setOpenGL_1( .T. )
        ELSE
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Invalid OpenGL Setting" ) ) )
        ENDIF
        l_version := l_dataInputStream:readUTF_0()
        IF ( Self:f_tsUtil:compareTo_2( l_version, l_openGLFeatureFactory:f_OPENGL_AUTO_SELECT:getName_0() ) == 0 )
            ::setVersionSelector_1( l_openGLFeatureFactory:f_OPENGL_AUTO_SELECT )
        ELSEIF ( Self:f_tsUtil:compareTo_2( l_version, l_openGLFeatureFactory:f_OPENGL_MINIMUM:getName_0() ) == 0 )
            ::setVersionSelector_1( l_openGLFeatureFactory:f_OPENGL_MINIMUM )
        ELSE
            Break( JR_Throwable( Exception():jinit_Exception_1( ( e"OpenGLConfiguration: Error reading version selector: " + l_version ) ) ) )
        ENDIF
        l_type := l_dataInputStream:readUTF_0()
        IF ( Self:f_tsUtil:compareTo_2( l_type, l_openGLFeatureFactory:f_OPENGL_AS_GAME_THREAD:getName_0() ) == 0 )
            ::setType_1( l_openGLFeatureFactory:f_OPENGL_AS_GAME_THREAD )
        ELSEIF ( Self:f_tsUtil:compareTo_2( l_type, l_openGLFeatureFactory:f_OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS:getName_0() ) == 0 )
            ::setType_1( l_openGLFeatureFactory:f_OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS )
        ELSE
            Break( JR_Throwable( Exception():jinit_Exception_1( e"OpenGLConfiguration: Error reading image color" ) ) )
        ENDIF
        l_imageColor := l_dataInputStream:readUTF_0()
        IF ( Self:f_tsUtil:compareTo_2( l_imageColor, l_openGLFeatureFactory:f_IMAGE_COLOR_DEPTH_4444:getName_0() ) == 0 )
            ::setImageColor_1( l_openGLFeatureFactory:f_IMAGE_COLOR_DEPTH_4444 )
        ELSEIF ( Self:f_tsUtil:compareTo_2( l_imageColor, l_openGLFeatureFactory:f_IMAGE_COLOR_DEPTH_4444:getName_0() ) == 0 )
            ::setImageColor_1( l_openGLFeatureFactory:f_IMAGE_COLOR_DEPTH_4444 )
        ELSEIF ( Self:f_tsUtil:compareTo_2( l_imageColor, l_openGLFeatureFactory:f_IMAGE_COLOR_DEPTH_4444:getName_0() ) == 0 )
            ::setImageColor_1( l_openGLFeatureFactory:f_IMAGE_COLOR_DEPTH_4444 )
        ELSE
            Break( JR_Throwable( Exception():jinit_Exception_1( ( e"OpenGLConfiguration: Error reading image color: " + l_imageColor ) ) ) )
        ENDIF
        l_color := l_dataInputStream:readUTF_0()
        IF ( Self:f_tsUtil:compareTo_2( l_color, l_openGLFeatureFactory:f_OPENGL_COLOR_DEPTH_4444:getName_0() ) == 0 )
            ::setColor_1( l_openGLFeatureFactory:f_OPENGL_COLOR_DEPTH_4444 )
        ELSEIF ( Self:f_tsUtil:compareTo_2( l_color, l_openGLFeatureFactory:f_OPENGL_COLOR_DEPTH_565:getName_0() ) == 0 )
            ::setColor_1( l_openGLFeatureFactory:f_OPENGL_COLOR_DEPTH_565 )
        ELSEIF ( Self:f_tsUtil:compareTo_2( l_color, l_openGLFeatureFactory:f_OPENGL_COLOR_DEPTH_8888:getName_0() ) == 0 )
            ::setColor_1( l_openGLFeatureFactory:f_OPENGL_COLOR_DEPTH_8888 )
        ELSE
            Break( JR_Throwable( Exception():jinit_Exception_1( ( e"OpenGLConfiguration: Error reading color: " + l_color ) ) ) )
        ENDIF
        PreLogUtil_jcls():put_3( ( e"Read Configuration: " + ::toString_0() ), Self, e"read" )
    RETURN NIL

    
METHOD write_0() CLASS OpenGLConfiguration
   LOCAL l_closeable, l_fileInputStreamFactory, l_fileOutputStream, l_dataOutputStream, jvcN75084, l_e
        l_closeable := NullCloseable_jcls():f_NULL_CLOSEABLE
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            PreLogUtil_jcls():put_3( ( e"Write Configuration: " + ::toString_0() ), Self, e"write" )
            l_fileInputStreamFactory := FileStreamFactory_jcls():getInstance_0()
            l_fileOutputStream := l_fileInputStreamFactory:getFileOutputStreamInstance_2( StringUtil_jcls():getInstance_0():f_EMPTY_STRING, Self:f_FILE )
            l_dataOutputStream := AbDataOutputStream():jinit_AbDataOutputStream_1( l_fileOutputStream )
            l_closeable := l_dataOutputStream
            IF ::isOpenGL_0()
                l_dataOutputStream:writeInt_1( 1 )
            ELSE
                l_dataOutputStream:writeInt_1( 0 )
            ENDIF
            l_dataOutputStream:writeUTF_1( ::getVersionSelector_0():getName_0() )
            l_dataOutputStream:writeUTF_1( ::getType_0():getName_0() )
            l_dataOutputStream:writeUTF_1( ::getImageColor_0():getName_0() )
            l_dataOutputStream:writeUTF_1( ::getColor_0():getName_0() )
            l_dataOutputStream:flush_0()
        RECOVER USING jvcN75084
            IF ValType( jvcN75084 ) != "C"
                jvcN75084 := JR_Caught( jvcN75084 )
                IF JR_InstanceOf( jvcN75084, "Exception" )
                l_e := jvcN75084
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN75084 )
                ENDIF
            ENDIF
        ALWAYS
            StreamUtil_jcls():getInstance_0():close_1( l_closeable )
        END SEQUENCE
    RETURN NIL

    
METHOD init_0() CLASS OpenGLConfiguration
   LOCAL l_features, l_openGLFeatureFactory
        l_features := Features_jcls():getInstance_0()
        IF ChangedGameFeatureListener_jcls():getInstance_0():isChangedFeature_1( MainFeatureFactory_jcls():getInstance_0():f_STATIC )
            l_openGLFeatureFactory := OpenGLFeatureFactory_jcls():getInstance_0()
            IF ::isOpenGL_0()
                IF ( ( l_features:isFeature_1( l_openGLFeatureFactory:f_OPENGL_2D ) .OR. l_features:isFeature_1( l_openGLFeatureFactory:f_OPENGL_3D ) ) .OR. l_features:isFeature_1( l_openGLFeatureFactory:f_OPENGL_2D_AND_3D ) )
                    IF ( ! l_features:isDefault_1( OpenGLFeatureFactory_jcls():getInstance_0():f_OPENGL ) )
                        Self:f_logUtil:putF_3( e"Turning on OpenGL as Default", Self, Self:f_commonStrings:f_INIT )
                        l_features:addDefault_1( OpenGLFeatureFactory_jcls():getInstance_0():f_OPENGL )
                        Self:f_logUtil:putF_3( ( e"Using OpenGL Type Feature: " + JR_Str( ::getType_0() ) ), Self, Self:f_commonStrings:f_INIT )
                        l_features:addDefault_1( ::getType_0() )
                        Self:f_logUtil:putF_3( ( e"Using OpenGL ImageColor Feature: " + JR_Str( ::getImageColor_0() ) ), Self, Self:f_commonStrings:f_INIT )
                        l_features:addDefault_1( ::getImageColor_0() )
                        Self:f_logUtil:putF_3( ( e"Using OpenGL Color Feature: " + JR_Str( ::getColor_0() ) ), Self, Self:f_commonStrings:f_INIT )
                        l_features:addDefault_1( ::getColor_0() )
                        Self:f_logUtil:putF_3( ( e"Using OpenGL Version Selector Feature: " + JR_Str( ::getVersionSelector_0() ) ), Self, Self:f_commonStrings:f_INIT )
                        l_features:addDefault_1( ::getVersionSelector_0() )
                    ENDIF
                ELSE
                    Self:f_logUtil:putF_3( e"OpenGL is enabled, but this game does not support OpenGL (Probably from installing with the same package name from a game that had OpenGL available)", Self, Self:f_commonStrings:f_INIT )
                ENDIF
            ELSE
                Self:f_logUtil:putF_3( e"OpenGL is Off", Self, Self:f_commonStrings:f_INIT )
            ENDIF
        ELSE
            IF ( ::isOpenGL_0() .AND. ( ! l_features:isDefault_1( OpenGLFeatureFactory_jcls():getInstance_0():f_OPENGL ) ) )
                PreLogUtil_jcls():put_3( e"OpenGL is set but not Enabled since statics where not cleared (Reboot or Complete exit is Required)", Self, Self:f_commonStrings:f_INIT )
            ENDIF
        ENDIF
        PreLogUtil_jcls():put_3( ::toString_0(), Self, Self:f_commonStrings:f_INIT )
    RETURN NIL

    
METHOD update_2(l_gameFeature, l_colorLocked) CLASS OpenGLConfiguration
   LOCAL l_features, l_openGLFeatureFactory, l_modified
        l_features := Features_jcls():getInstance_0()
        l_openGLFeatureFactory := OpenGLFeatureFactory_jcls():getInstance_0()
        l_modified := .F.
        IF ( JR_Eq( l_gameFeature, l_openGLFeatureFactory:f_OPENGL ) )
            IF l_features:isFeature_1( l_gameFeature )
                IF ( ! ::isOpenGL_0() )
                    ::setOpenGL_1( .T. )
                    l_modified := .T.
                ENDIF
            ELSE
                IF ::isOpenGL_0()
                    ::setOpenGL_1( .F. )
                    l_modified := .T.
                ENDIF
            ENDIF
        ENDIF
        IF ( ( JR_Eq( l_gameFeature, l_openGLFeatureFactory:f_OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS ) ) .OR. ( JR_Eq( l_gameFeature, l_openGLFeatureFactory:f_OPENGL_AS_GAME_THREAD ) ) )
            IF l_features:isFeature_1( l_gameFeature )
                IF ( ! JR_Eq( l_gameFeature, ::getType_0() ) )
                    ::setType_1( l_gameFeature )
                    l_modified := .T.
                ENDIF
            ENDIF
        ENDIF
        IF ( ( ( JR_Eq( l_gameFeature, l_openGLFeatureFactory:f_IMAGE_COLOR_DEPTH_4444 ) ) .OR. ( JR_Eq( l_gameFeature, l_openGLFeatureFactory:f_IMAGE_COLOR_DEPTH_565 ) ) ) .OR. ( JR_Eq( l_gameFeature, l_openGLFeatureFactory:f_IMAGE_COLOR_DEPTH_8888 ) ) )
            IF l_features:isFeature_1( l_gameFeature )
                IF ( ! JR_Eq( ::getImageColor_0(), l_gameFeature ) )
                    ::setImageColor_1( l_gameFeature )
                    IF l_colorLocked
                        IF ( JR_Eq( l_gameFeature, l_openGLFeatureFactory:f_IMAGE_COLOR_DEPTH_4444 ) )
                            ::setColor_1( l_openGLFeatureFactory:f_OPENGL_COLOR_DEPTH_4444 )
                        ELSEIF ( JR_Eq( l_gameFeature, l_openGLFeatureFactory:f_IMAGE_COLOR_DEPTH_565 ) )
                            ::setColor_1( l_openGLFeatureFactory:f_OPENGL_COLOR_DEPTH_565 )
                        ELSEIF ( JR_Eq( l_gameFeature, l_openGLFeatureFactory:f_IMAGE_COLOR_DEPTH_8888 ) )
                            ::setColor_1( l_openGLFeatureFactory:f_OPENGL_COLOR_DEPTH_8888 )
                        ENDIF
                    ENDIF
                    l_modified := .T.
                ENDIF
            ENDIF
        ENDIF
        IF ( ( ( JR_Eq( l_gameFeature, l_openGLFeatureFactory:f_OPENGL_COLOR_DEPTH_4444 ) ) .OR. ( JR_Eq( l_gameFeature, l_openGLFeatureFactory:f_OPENGL_COLOR_DEPTH_565 ) ) ) .OR. ( JR_Eq( l_gameFeature, l_openGLFeatureFactory:f_OPENGL_COLOR_DEPTH_8888 ) ) )
            IF l_features:isFeature_1( l_gameFeature )
                IF ( ! JR_Eq( ::getColor_0(), l_gameFeature ) )
                    ::setColor_1( l_gameFeature )
                    l_modified := .T.
                ENDIF
            ENDIF
        ENDIF
        IF ( ( JR_Eq( l_gameFeature, l_openGLFeatureFactory:f_OPENGL_AUTO_SELECT ) ) .OR. ( JR_Eq( l_gameFeature, l_openGLFeatureFactory:f_OPENGL_MINIMUM ) ) )
            IF l_features:isFeature_1( l_gameFeature )
                ::setVersionSelector_1( l_gameFeature )
            ENDIF
            l_modified := .T.
        ENDIF
        IF l_modified
            ::write_0()
        ENDIF
    RETURN NIL

    
METHOD setOpenGL_1(l_opengl) CLASS OpenGLConfiguration
        Self:f_opengl := l_opengl
    RETURN NIL

    
METHOD isOpenGL_0() CLASS OpenGLConfiguration
        RETURN Self:f_opengl

    
METHOD setImageColor_1(l_imageColor) CLASS OpenGLConfiguration
        Self:f_imageColor := l_imageColor
    RETURN NIL

    
METHOD getImageColor_0() CLASS OpenGLConfiguration
        RETURN Self:f_imageColor

    
METHOD setColor_1(l_color) CLASS OpenGLConfiguration
        Self:f_color := l_color
    RETURN NIL

    
METHOD getColor_0() CLASS OpenGLConfiguration
        RETURN Self:f_color

    
METHOD setVersionSelector_1(l_versionSelector) CLASS OpenGLConfiguration
        Self:f_versionSelector := l_versionSelector
    RETURN NIL

    
METHOD getVersionSelector_0() CLASS OpenGLConfiguration
        RETURN Self:f_versionSelector

    
METHOD setType_1(l_type) CLASS OpenGLConfiguration
        Self:f_type := l_type
    RETURN NIL

    
METHOD getType_0() CLASS OpenGLConfiguration
        RETURN Self:f_type

    
METHOD toString_0() CLASS OpenGLConfiguration
   LOCAL l_stringBuffer, l_stringUtil
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringUtil := StringUtil_jcls():getInstance_0()
        l_stringBuffer:append_1( e" isOpenGL: " )
        l_stringBuffer:appendboolean_1( ::isOpenGL_0() )
        l_stringBuffer:append_1( e" VersionSelector: " )
        l_stringBuffer:append_1( l_stringUtil:toString_1( ::getVersionSelector_0() ) )
        l_stringBuffer:append_1( e" Type: " )
        l_stringBuffer:append_1( l_stringUtil:toString_1( ::getType_0() ) )
        l_stringBuffer:append_1( e" Image Color: " )
        l_stringBuffer:append_1( l_stringUtil:toString_1( ::getImageColor_0() ) )
        l_stringBuffer:append_1( e" Color: " )
        l_stringBuffer:append_1( l_stringUtil:toString_1( ::getColor_0() ) )
        RETURN l_stringBuffer:toString_0()



