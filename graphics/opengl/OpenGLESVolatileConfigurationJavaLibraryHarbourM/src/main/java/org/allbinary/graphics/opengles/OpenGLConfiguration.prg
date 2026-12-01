// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles
#include "hbclass.ch"

CREATE CLASS OpenGLConfiguration INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_opengl INIT .F.
   VAR f_type
   VAR f_imageColor
   VAR f_color
   VAR f_versionSelector
   METHOD initFields_OpenGLConfiguration()
   METHOD jinit_OpenGLConfiguration_0()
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
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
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
   ::JObject:jinit_JObject_0()
   ::initFields_OpenGLConfiguration()
   RETURN Self

    
METHOD write_0() CLASS OpenGLConfiguration
    RETURN NIL

    
METHOD init_0() CLASS OpenGLConfiguration
   LOCAL l_features
        l_features := Features_jcls():getInstance_0()
        IF ChangedGameFeatureListener_jcls():getInstance_0():isChangedFeature_1( MainFeatureFactory_jcls():getInstance_0():f_STATIC )
            IF ::isOpenGL_0()
                IF ( ! l_features:isDefault_1( OpenGLFeatureFactory_jcls():getInstance_0():f_OPENGL ) )
                    Self:f_logUtil:putF_3( e"Turning on OpenGL", Self, Self:f_commonStrings:f_INIT )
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
                Self:f_logUtil:putF_3( e"OpenGL is Off", Self, Self:f_commonStrings:f_INIT )
            ENDIF
        ELSE
            IF ( ::isOpenGL_0() .AND. ( ! l_features:isDefault_1( OpenGLFeatureFactory_jcls():getInstance_0():f_OPENGL ) ) )
                PreLogUtil_jcls():put_3( e"OpenGL is set but not Enabled since Statics where not cleared (Reboot or Complete exit is Required)", Self, Self:f_commonStrings:f_INIT )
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



