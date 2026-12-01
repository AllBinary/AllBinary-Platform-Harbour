// Generated Code Do Not Modify
// package org.allbinary.game.layer.resources
#include "hbclass.ch"

CREATE CLASS GameGraphicsResourceUtil INHERIT JObject
   VAR f_logUtil
   VAR f_SPRITE
   VAR f_QUARTER
   VAR f_name
   METHOD initFields_GameGraphicsResourceUtil()
   METHOD jinit_GameGraphicsResourceUtil_0()
   METHOD getString_0()
   METHOD getStringForFeature_1(l_graphicsFeature)
   METHOD getName_0()
ENDCLASS

CREATE CLASS GameGraphicsResourceUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION GameGraphicsResourceUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameGraphicsResourceUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameGraphicsResourceUtil_jstatics
    ::f_instance := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
   RETURN Self

METHOD initFields_GameGraphicsResourceUtil() CLASS GameGraphicsResourceUtil
   GameGraphicsResourceUtil_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_SPRITE := e"_sprite"
    ::f_QUARTER := e"_quarter"
    ::f_name := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
   RETURN Self

    
METHOD getInstance_0() CLASS GameGraphicsResourceUtil_jstatics
        IF ( JR_Eq( GameGraphicsResourceUtil_jcls():f_instance, NullUtil_jcls():getInstance_0():f_NULL_OBJECT ) )
            GameGraphicsResourceUtil_jcls():f_instance := GameGraphicsResourceUtil():jinit_GameGraphicsResourceUtil_0()
        ENDIF
        RETURN GameGraphicsResourceUtil_jcls():f_instance

    
METHOD jinit_GameGraphicsResourceUtil_0() CLASS GameGraphicsResourceUtil
   LOCAL jvcN69076, l_e, l_commonStrings
   ::JObject:jinit_JObject_0()
   ::initFields_GameGraphicsResourceUtil()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_name := ::getString_0()
        RECOVER USING jvcN69076
            IF ValType( jvcN69076 ) != "C"
                jvcN69076 := JR_Caught( jvcN69076 )
                IF JR_InstanceOf( jvcN69076, "Exception" )
                l_e := jvcN69076
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_CONSTRUCTOR, l_e )
                ELSE
                    Break( jvcN69076 )
                ENDIF
            ENDIF
        END SEQUENCE
   RETURN Self

    
METHOD getString_0() CLASS GameGraphicsResourceUtil
   LOCAL l_graphicsFeatureFactory, l_graphicsFeature, l_features
        l_graphicsFeatureFactory := GraphicsFeatureFactory_jcls():getInstance_0()
        l_graphicsFeature := l_graphicsFeatureFactory:f_NONE
        l_features := Features_jcls():getInstance_0()
        IF l_features:isFeature_1( l_graphicsFeatureFactory:f_IMAGE_TO_ARRAY_GRAPHICS )
            l_graphicsFeature := l_graphicsFeatureFactory:f_IMAGE_TO_ARRAY_GRAPHICS
        ELSEIF l_features:isFeature_1( l_graphicsFeatureFactory:f_SPRITE_FULL_GRAPHICS )
            l_graphicsFeature := l_graphicsFeatureFactory:f_SPRITE_FULL_GRAPHICS
        ELSEIF l_features:isFeature_1( l_graphicsFeatureFactory:f_SPRITE_QUARTER_ROTATION_GRAPHICS )
            l_graphicsFeature := l_graphicsFeatureFactory:f_SPRITE_QUARTER_ROTATION_GRAPHICS
        ELSEIF l_features:isFeature_1( l_graphicsFeatureFactory:f_IMAGE_ROTATION_ON_THE_FLY )
            l_graphicsFeature := l_graphicsFeatureFactory:f_IMAGE_ROTATION_ON_THE_FLY
        ENDIF
        RETURN ::getStringForFeature_1( l_graphicsFeature )

    
METHOD getStringForFeature_1(l_graphicsFeature) CLASS GameGraphicsResourceUtil
   LOCAL l_stringBuffer, l_graphicsFeatureFactory, l_features
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_graphicsFeatureFactory := GraphicsFeatureFactory_jcls():getInstance_0()
        l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
        l_features := Features_jcls():getInstance_0()
        IF l_features:isFeature_1( l_graphicsFeatureFactory:f_VECTOR_GRAPHICS )
        ELSEIF l_features:isFeature_1( l_graphicsFeatureFactory:f_IMAGE_GRAPHICS )
            IF ( ( JR_Eq( l_graphicsFeature, l_graphicsFeatureFactory:f_IMAGE_TO_ARRAY_GRAPHICS ) ) .OR. ( JR_Eq( l_graphicsFeature, l_graphicsFeatureFactory:f_IMAGE_ROTATION_ON_THE_FLY ) ) )
            ELSEIF ( JR_Eq( l_graphicsFeature, l_graphicsFeatureFactory:f_SPRITE_FULL_GRAPHICS ) )
                l_stringBuffer:append_1( Self:f_SPRITE )
            ELSEIF ( JR_Eq( l_graphicsFeature, l_graphicsFeatureFactory:f_SPRITE_QUARTER_ROTATION_GRAPHICS ) )
                l_stringBuffer:append_1( Self:f_QUARTER )
                l_stringBuffer:append_1( Self:f_SPRITE )
            ELSE
                Break( JR_Throwable( Exception():jinit_Exception_1( e"None/Unknown Sub Image Resource Type Specified" ) ) )
            ENDIF
        ELSEIF OpenGLFeatureUtil_jcls():getInstance_0():isAnyThreed_0()
            l_stringBuffer:append_1( CanvasStrings_jcls():getInstance_0():f_OBJ_MODEL )
        ELSE
            Break( JR_Throwable( Exception():jinit_Exception_1( e"None/Unknown Main Image Resource Type Specified" ) ) )
        ENDIF
        RETURN l_stringBuffer:toString_0()

    
METHOD getName_0() CLASS GameGraphicsResourceUtil
        RETURN Self:f_name



