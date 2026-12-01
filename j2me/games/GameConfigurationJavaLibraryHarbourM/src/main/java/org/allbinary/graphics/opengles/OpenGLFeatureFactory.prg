// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles
#include "hbclass.ch"

CREATE CLASS OpenGLFeatureFactory INHERIT JObject
   VAR f_OPENGL_OPTIONS
   VAR f_OPENGL
   VAR f_OPENGL_SURFACE_VIEW
   VAR f_OPENGL_2D
   VAR f_OPENGL_3D
   VAR f_OPENGL_2D_AND_3D
   VAR f_OPENGL_AUTO_SELECT
   VAR f_OPENGL_MINIMUM
   VAR f_OPENGL_AS_GAME_THREAD
   VAR f_OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS
   VAR f_IMAGE_COLOR_DEPTH_4444
   VAR f_IMAGE_COLOR_DEPTH_8888
   VAR f_IMAGE_COLOR_DEPTH_565
   VAR f_OPENGL_COLOR_DEPTH_4444
   VAR f_OPENGL_COLOR_DEPTH_8888
   VAR f_OPENGL_COLOR_DEPTH_565
   VAR f_OPENGL_DRAW_TEXTURE
   VAR f_OPENGL_VERTEX_BUFFER_OBJECT
   VAR f_OPENGL_SIMPLE_OBJECT3D_PROCESSOR
   VAR f_OPENGL_COMPLEX_OBJECT3D_PROCESSOR
   VAR f_OPENGL_SIMPLE_TEXTURE_PROCESSOR
   VAR f_OPENGL_COMPLEX_TEXTURE_PROCESSOR
   METHOD initFields_OpenGLFeatureFactory()
   METHOD jinit_OpenGLFeatureFactory_0()
ENDCLASS

CREATE CLASS OpenGLFeatureFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION OpenGLFeatureFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OpenGLFeatureFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OpenGLFeatureFactory_jstatics
    ::f_instance := OpenGLFeatureFactory():jinit_OpenGLFeatureFactory_0()
   RETURN Self

METHOD initFields_OpenGLFeatureFactory() CLASS OpenGLFeatureFactory
   OpenGLFeatureFactory_jcls()
    ::f_OPENGL_OPTIONS := OpenGLFeature():jinit_OpenGLFeature_1( e"OpenGL Options" )
    ::f_OPENGL := OpenGLFeature():jinit_OpenGLFeature_1( e"OpenGL" )
    ::f_OPENGL_SURFACE_VIEW := OpenGLFeature():jinit_OpenGLFeature_1( e"GLSurfaceView" )
    ::f_OPENGL_2D := OpenGLFeature():jinit_OpenGLFeature_1( e"OpenGL 2D" )
    ::f_OPENGL_3D := OpenGLFeature():jinit_OpenGLFeature_1( e"OpenGL 3D" )
    ::f_OPENGL_2D_AND_3D := OpenGLFeature():jinit_OpenGLFeature_1( e"OpenGL 2D/3D" )
    ::f_OPENGL_AUTO_SELECT := OpenGLFeature():jinit_OpenGLFeature_1( e"Auto Select" )
    ::f_OPENGL_MINIMUM := OpenGLFeature():jinit_OpenGLFeature_1( e"Minimum" )
    ::f_OPENGL_AS_GAME_THREAD := OpenGLFeature():jinit_OpenGLFeature_1( e"As game thread" )
    ::f_OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS := OpenGLFeature():jinit_OpenGLFeature_1( e"As different threads" )
    ::f_IMAGE_COLOR_DEPTH_4444 := OpenGLFeature():jinit_OpenGLFeature_1( e"4444" )
    ::f_IMAGE_COLOR_DEPTH_8888 := OpenGLFeature():jinit_OpenGLFeature_1( e"8888" )
    ::f_IMAGE_COLOR_DEPTH_565 := OpenGLFeature():jinit_OpenGLFeature_1( e"565" )
    ::f_OPENGL_COLOR_DEPTH_4444 := OpenGLFeature():jinit_OpenGLFeature_1( e"4444" )
    ::f_OPENGL_COLOR_DEPTH_8888 := OpenGLFeature():jinit_OpenGLFeature_1( e"8888" )
    ::f_OPENGL_COLOR_DEPTH_565 := OpenGLFeature():jinit_OpenGLFeature_1( e"565" )
    ::f_OPENGL_DRAW_TEXTURE := OpenGLFeature():jinit_OpenGLFeature_1( e"GL_OES_draw_texture" )
    ::f_OPENGL_VERTEX_BUFFER_OBJECT := OpenGLFeature():jinit_OpenGLFeature_1( e"vertex_buffer_object" )
    ::f_OPENGL_SIMPLE_OBJECT3D_PROCESSOR := OpenGLFeature():jinit_OpenGLFeature_1( e"Simple Object3d Processor" )
    ::f_OPENGL_COMPLEX_OBJECT3D_PROCESSOR := OpenGLFeature():jinit_OpenGLFeature_1( e"Complex Object3d Processor" )
    ::f_OPENGL_SIMPLE_TEXTURE_PROCESSOR := OpenGLFeature():jinit_OpenGLFeature_1( e"Simple Texture Processor" )
    ::f_OPENGL_COMPLEX_TEXTURE_PROCESSOR := OpenGLFeature():jinit_OpenGLFeature_1( e"Complex Texture Processor" )
   RETURN Self

    
METHOD getInstance_0() CLASS OpenGLFeatureFactory_jstatics
        RETURN OpenGLFeatureFactory_jcls():f_instance

    
METHOD jinit_OpenGLFeatureFactory_0() CLASS OpenGLFeatureFactory
   ::JObject:jinit_JObject_0()
   ::initFields_OpenGLFeatureFactory()
   RETURN Self



