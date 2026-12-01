// Generated Code Do Not Modify
// package org.allbinary.game.resource
#include "hbclass.ch"

CREATE CLASS FeaturedResourceFactory INHERIT JObject
   VAR f_logUtil
   VAR f_list
   VAR f_commonStrings
   VAR f_ANIMATION_FEATURES
   VAR f_IMAGE_LABEL
   VAR f_IMAGE_GRAPHICS_ARRAY
   VAR f_IMAGE_GRAPHICS_ROTATION
   VAR f_SPRITE_QUARTER
   VAR f_SPRITE_FULL
   VAR f_IS_LOADING_LEVEL_LABEL
   VAR f_IS_FEATURE
   VAR f_GAME_FEATURE_CONTROLLED
   METHOD initFields_FeaturedResourceFactory()
   METHOD jinit_FeaturedResourceFactory_0()
   METHOD init_1(l_level)
   METHOD clear_0()
   METHOD add_1(l_featureInterface)
   METHOD getList_0()
ENDCLASS

CREATE CLASS FeaturedResourceFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION FeaturedResourceFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := FeaturedResourceFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS FeaturedResourceFactory_jstatics
   RETURN Self

METHOD initFields_FeaturedResourceFactory() CLASS FeaturedResourceFactory
   FeaturedResourceFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_list := BasicArrayListD():jinit_BasicArrayListD_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_ANIMATION_FEATURES := e"Animation Features: Vector: "
    ::f_IMAGE_LABEL := e" Image: "
    ::f_IMAGE_GRAPHICS_ARRAY := e"Image Array: "
    ::f_IMAGE_GRAPHICS_ROTATION := e"Image Rotate: "
    ::f_SPRITE_QUARTER := e" Sprite Quarter: "
    ::f_SPRITE_FULL := e" Sprite Full: "
    ::f_IS_LOADING_LEVEL_LABEL := e" isLoadingLevel "
    ::f_IS_FEATURE := e" isFeature: "
    ::f_GAME_FEATURE_CONTROLLED := e"GameFeatureControlledInterface: "
   RETURN Self

    
METHOD jinit_FeaturedResourceFactory_0() CLASS FeaturedResourceFactory
   ::JObject:jinit_JObject_0()
   ::initFields_FeaturedResourceFactory()
   RETURN Self

    
METHOD init_1(l_level) CLASS FeaturedResourceFactory
   LOCAL l_size, l_index, jvforN68991, l_featureInterface, l_isLoadingLevel, l_isFeature, l_features, l_graphicsFeatureFactory, l_stringBuffer
        l_size := Self:f_list:size_0()
        l_index := 0
        jvforN68991 := .T.
        DO WHILE IIF( jvforN68991, ( jvforN68991 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_featureInterface := Self:f_list:f_objectArray[ l_index + 1 ]
            l_isLoadingLevel := l_featureInterface:isLoadingLevel_1( l_level )
            l_isFeature := l_featureInterface:isFeature_0()
            Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( Self:f_GAME_FEATURE_CONTROLLED ):append_1( l_featureInterface:toString_0() ):append_1( Self:f_IS_LOADING_LEVEL_LABEL ):append_1( ResourceLoadingLevelFactory_jcls():getInstance_0():getLevelString_1( l_level ) ):append_1( CommonSeps_jcls():getInstance_0():f_COLON_SEP ):appendboolean_1( l_isLoadingLevel ):append_1( Self:f_IS_FEATURE ):appendboolean_1( l_isFeature ):toString_0(), Self, Self:f_commonStrings:f_INIT )
            IF ( l_isLoadingLevel .AND. l_isFeature )
                l_featureInterface:init_1( l_level )
            ENDIF
        ENDDO
        l_features := Features_jcls():getInstance_0()
        l_graphicsFeatureFactory := GraphicsFeatureFactory_jcls():getInstance_0()
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( Self:f_ANIMATION_FEATURES )
        l_stringBuffer:appendboolean_1( l_features:isFeature_1( l_graphicsFeatureFactory:f_VECTOR_GRAPHICS ) )
        l_stringBuffer:append_1( Self:f_IMAGE_LABEL )
        l_stringBuffer:appendboolean_1( l_features:isFeature_1( l_graphicsFeatureFactory:f_IMAGE_GRAPHICS ) )
        Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, Self:f_commonStrings:f_INIT )
        IF l_features:isFeature_1( l_graphicsFeatureFactory:f_IMAGE_GRAPHICS )
            l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
            l_stringBuffer:append_1( Self:f_IMAGE_GRAPHICS_ARRAY )
            l_stringBuffer:appendboolean_1( l_features:isFeature_1( l_graphicsFeatureFactory:f_IMAGE_TO_ARRAY_GRAPHICS ) )
            l_stringBuffer:append_1( Self:f_IMAGE_GRAPHICS_ROTATION )
            l_stringBuffer:appendboolean_1( l_features:isFeature_1( l_graphicsFeatureFactory:f_IMAGE_TO_ARRAY_GRAPHICS ) )
            l_stringBuffer:append_1( Self:f_SPRITE_QUARTER )
            l_stringBuffer:appendboolean_1( l_features:isFeature_1( l_graphicsFeatureFactory:f_SPRITE_QUARTER_ROTATION_GRAPHICS ) )
            l_stringBuffer:append_1( Self:f_SPRITE_FULL )
            l_stringBuffer:appendboolean_1( l_features:isFeature_1( l_graphicsFeatureFactory:f_SPRITE_FULL_GRAPHICS ) )
            Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, Self:f_commonStrings:f_INIT )
        ENDIF
    RETURN NIL

    
METHOD clear_0() CLASS FeaturedResourceFactory
        Self:f_list:clear_0()
    RETURN NIL

    
METHOD add_1(l_featureInterface) CLASS FeaturedResourceFactory
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( CommonLabels_jcls():getInstance_0():f_START_LABEL ):append_1( StringUtil_jcls():getInstance_0():toString_1( l_featureInterface ) ):toString_0(), Self, Self:f_commonStrings:f_ADD )
        Self:f_list:add_1( l_featureInterface )
    RETURN NIL

    
METHOD getList_0() CLASS FeaturedResourceFactory
        RETURN Self:f_list



