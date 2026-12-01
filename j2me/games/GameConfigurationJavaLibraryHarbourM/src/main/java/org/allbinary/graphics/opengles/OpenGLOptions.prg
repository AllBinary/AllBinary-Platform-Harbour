// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles
#include "hbclass.ch"

CREATE CLASS OpenGLOptions INHERIT JObject
   METHOD initFields_OpenGLOptions()
   METHOD jinit_OpenGLOptions_0()
   METHOD init_0()
ENDCLASS

CREATE CLASS OpenGLOptions_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION OpenGLOptions_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OpenGLOptions_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OpenGLOptions_jstatics
   RETURN Self

METHOD initFields_OpenGLOptions() CLASS OpenGLOptions
   OpenGLOptions_jcls()
   RETURN Self

METHOD jinit_OpenGLOptions_0() CLASS OpenGLOptions
   ::JObject:jinit_JObject_0()
   ::initFields_OpenGLOptions()
   RETURN Self

    
METHOD init_0() CLASS OpenGLOptions
   LOCAL l_openGLFeatureFactory, l_openGLMultipleList, l_openGLVersionSelectorMultipleList, l_openGLImageColorMultipleList
        l_openGLFeatureFactory := OpenGLFeatureFactory_jcls():getInstance_0()
        IF Features_jcls():getInstance_0():isFeature_1( l_openGLFeatureFactory:f_OPENGL_OPTIONS )
            l_openGLMultipleList := BasicArrayListD():jinit_BasicArrayListD_0()
            l_openGLMultipleList:add_1( l_openGLFeatureFactory:f_OPENGL )
            GameFeatureChoiceGroups_jcls():getMultipleInstance_0():add_2( e"OpenGL (Complete Restart)", l_openGLMultipleList )
            l_openGLVersionSelectorMultipleList := BasicArrayListD():jinit_BasicArrayListD_0()
            l_openGLVersionSelectorMultipleList:add_1( l_openGLFeatureFactory:f_OPENGL_AUTO_SELECT )
            l_openGLVersionSelectorMultipleList:add_1( l_openGLFeatureFactory:f_OPENGL_MINIMUM )
            GameFeatureChoiceGroups_jcls():getExclusiveInstance_0():add_2( e"OpenGL Version Selector", l_openGLVersionSelectorMultipleList )
            l_openGLImageColorMultipleList := BasicArrayListD():jinit_BasicArrayListD_0()
            l_openGLImageColorMultipleList:add_1( l_openGLFeatureFactory:f_IMAGE_COLOR_DEPTH_4444 )
            l_openGLImageColorMultipleList:add_1( l_openGLFeatureFactory:f_IMAGE_COLOR_DEPTH_8888 )
            GameFeatureChoiceGroups_jcls():getExclusiveInstance_0():add_2( e"OpenGL Image Color RGBA", l_openGLImageColorMultipleList )
        ENDIF
    RETURN NIL



