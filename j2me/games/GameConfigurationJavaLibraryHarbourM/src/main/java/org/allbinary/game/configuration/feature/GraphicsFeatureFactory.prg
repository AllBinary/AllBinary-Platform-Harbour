// Generated Code Do Not Modify
// package org.allbinary.game.configuration.feature
#include "hbclass.ch"

CREATE CLASS GraphicsFeatureFactory INHERIT JObject
   VAR f_NONE
   VAR f_TRANSPARENT_IMAGE_CREATION
   VAR f_IMAGE_GRAPHICS
   VAR f_IMAGE_ROTATION_ON_THE_FLY
   VAR f_IMAGE_TO_ARRAY_GRAPHICS
   VAR f_SPRITE_QUARTER_ROTATION_GRAPHICS
   VAR f_SPRITE_FULL_GRAPHICS
   VAR f_VECTOR_GRAPHICS
   VAR f_VECTOR_TO_IMAGE_GRAPHICS
   METHOD initFields_GraphicsFeatureFactory()
   METHOD jinit_GraphicsFeatureFactory_0()
ENDCLASS

CREATE CLASS GraphicsFeatureFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION GraphicsFeatureFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GraphicsFeatureFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GraphicsFeatureFactory_jstatics
    ::f_instance := GraphicsFeatureFactory():jinit_GraphicsFeatureFactory_0()
   RETURN Self

METHOD initFields_GraphicsFeatureFactory() CLASS GraphicsFeatureFactory
   GraphicsFeatureFactory_jcls()
    ::f_NONE := GraphicsFeature():jinit_GraphicsFeature_1( StringUtil_jcls():getInstance_0():f_NULL_STRING )
    ::f_TRANSPARENT_IMAGE_CREATION := GraphicsFeature():jinit_GraphicsFeature_1( e"Transparent Image Creation" )
    ::f_IMAGE_GRAPHICS := GraphicsFeature():jinit_GraphicsFeature_1( e"Image Graphics" )
    ::f_IMAGE_ROTATION_ON_THE_FLY := GraphicsFeature():jinit_GraphicsFeature_1( e"Image Rotated On The Fly" )
    ::f_IMAGE_TO_ARRAY_GRAPHICS := GraphicsFeature():jinit_GraphicsFeature_1( e"Image To Array Graphics" )
    ::f_SPRITE_QUARTER_ROTATION_GRAPHICS := GraphicsFeature():jinit_GraphicsFeature_1( e"Sprite Quarter Rotation Graphics" )
    ::f_SPRITE_FULL_GRAPHICS := GraphicsFeature():jinit_GraphicsFeature_1( e"Sprite Full Rotation Graphics" )
    ::f_VECTOR_GRAPHICS := GraphicsFeature():jinit_GraphicsFeature_1( e"BasicArrayList Graphics" )
    ::f_VECTOR_TO_IMAGE_GRAPHICS := GraphicsFeature():jinit_GraphicsFeature_1( e"BasicArrayList To Image Graphics" )
   RETURN Self

    
METHOD getInstance_0() CLASS GraphicsFeatureFactory_jstatics
        RETURN GraphicsFeatureFactory_jcls():f_instance

    
METHOD jinit_GraphicsFeatureFactory_0() CLASS GraphicsFeatureFactory
   ::JObject:jinit_JObject_0()
   ::initFields_GraphicsFeatureFactory()
   RETURN Self



