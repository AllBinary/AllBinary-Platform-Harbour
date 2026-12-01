// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles
#include "hbclass.ch"

CREATE CLASS OpenGLUtil INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_renderStrings
   VAR f_canvasStrings
   VAR f_displayInfoSingleton
   VAR f_preResourceImageUtil
   VAR f_lockObject
   VAR f_anyType
   VAR f_list
   VAR f_runnableList
   VAR f_created INIT .F.
   VAR f_surfaceCreatedAndInitialized INIT .F.
   METHOD initFields_OpenGLUtil()
   METHOD jinit_OpenGLUtil_0()
   METHOD onSurfaceCreated_1(l_gl)
   METHOD onSurfaceCreated_2(l_gl, l_loadTextures)
   METHOD onSurfaceChanged_2(l_gl, l_graphics)
   METHOD addImage_1(l_image)
   METHOD clear_0()
   METHOD addRunnable_1(l_runnable)
   METHOD processRunnables_0()
   METHOD set_1(l_gl)
ENDCLASS

CREATE CLASS OpenGLUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION OpenGLUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OpenGLUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OpenGLUtil_jstatics
    ::f_instance := OpenGLUtil():jinit_OpenGLUtil_0()
   RETURN Self

METHOD initFields_OpenGLUtil() CLASS OpenGLUtil
   OpenGLUtil_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_renderStrings := RendererStrings_jcls():getInstance_0()
    ::f_canvasStrings := CanvasStrings_jcls():getInstance_0()
    ::f_displayInfoSingleton := DisplayInfoSingleton_jcls():getInstance_0()
    ::f_preResourceImageUtil := PreResourceImageUtil_jcls():getInstance_0()
    ::f_lockObject := SynchObject():jinit_SynchObject_0()
    ::f_anyType := SynchObject():jinit_SynchObject_0()
    ::f_list := BasicArrayListD():jinit_BasicArrayListD_0()
    ::f_runnableList := BasicArrayListD():jinit_BasicArrayListD_0()
    ::f_created := .F.
    ::f_surfaceCreatedAndInitialized := .F.
   RETURN Self

METHOD jinit_OpenGLUtil_0() CLASS OpenGLUtil
   ::JObject:jinit_JObject_0()
   ::initFields_OpenGLUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS OpenGLUtil_jstatics
        RETURN OpenGLUtil_jcls():f_instance

    
METHOD onSurfaceCreated_1(l_gl) CLASS OpenGLUtil
   LOCAL jvcN87239, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ( ! Self:f_created )
                Self:f_created := .T.
                PreLogUtil_jcls():put_3( ( CommonLabels_jcls():getInstance_0():f_START_LABEL + OpenGLCapabilities_jcls():getInstance_0():toString_0() ), Self, Self:f_renderStrings:f_ON_SURFACE_CREATED )
            ENDIF
        RECOVER USING jvcN87239
            IF ValType( jvcN87239 ) != "C"
                jvcN87239 := JR_Caught( jvcN87239 )
                IF JR_InstanceOf( jvcN87239, "Exception" )
                l_e := jvcN87239
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_renderStrings:f_ON_SURFACE_CREATED, l_e )
                ELSE
                    Break( jvcN87239 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD onSurfaceCreated_2(l_gl, l_loadTextures) CLASS OpenGLUtil
   LOCAL jvcN87558, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_loadTextures:load_1( l_gl )
            OpenGLLogUtil_jcls():getInstance_0():logError_1( l_gl )
        RECOVER USING jvcN87558
            IF ValType( jvcN87558 ) != "C"
                jvcN87558 := JR_Caught( jvcN87558 )
                IF JR_InstanceOf( jvcN87558, "Exception" )
                l_e := jvcN87558
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_renderStrings:f_ON_SURFACE_CREATED, l_e )
                ELSE
                    Break( jvcN87558 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD onSurfaceChanged_2(l_gl, l_graphics) CLASS OpenGLUtil
   LOCAL l_progressCanvas
        IF ( ! Self:f_surfaceCreatedAndInitialized )
            l_graphics:init_0()
            Self:f_surfaceCreatedAndInitialized := .T.
        ENDIF
        l_graphics:update_0()
        l_progressCanvas := ProgressCanvasFactory_jcls():getInstance_0()
        l_progressCanvas:update_1( l_graphics )
        (OpenGLImageCacheFactory_jcls():getInstance_0()):update_1( l_gl )
        ::processRunnables_0()
        ::set_1( l_gl )
    RETURN NIL

    
METHOD addImage_1(l_image) CLASS OpenGLUtil
   LOCAL l_encapsulateImage
        l_encapsulateImage := Self:f_preResourceImageUtil:encapsulate_1( l_image )
        IF ( ! JR_Eq( l_encapsulateImage, l_image ) )
            // synchronized
                Self:f_list:add_1( l_encapsulateImage )
            RETURN l_encapsulateImage
        ENDIF
        RETURN l_image

    
METHOD clear_0() CLASS OpenGLUtil
        // synchronized
            Self:f_list:clear_0()
    RETURN NIL

    
METHOD addRunnable_1(l_runnable) CLASS OpenGLUtil
        // synchronized
            IF ( ! Self:f_runnableList:contains_1( l_runnable ) )
                Self:f_runnableList:add_1( l_runnable )
                Self:f_displayInfoSingleton:add_1( Self:f_canvasStrings:f_SCALED_IMAGES )
            ENDIF
    RETURN NIL

    
METHOD processRunnables_0() CLASS OpenGLUtil
   LOCAL l_runnable, l_size, l_index, jvforN88829
        // synchronized
            l_runnable := NIL
            l_size := Self:f_runnableList:size_0()
            l_index := 0
            jvforN88829 := .T.
            DO WHILE IIF( jvforN88829, ( jvforN88829 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_runnable := Self:f_runnableList:get_1( l_index )
                l_runnable:run_0()
            ENDDO
            Self:f_runnableList:clear_0()
    RETURN NIL

    
METHOD set_1(l_gl) CLASS OpenGLUtil
   LOCAL l_size, l_image, l_index2, jvforN89129
        l_size := Self:f_list:size_0()
        l_image := NIL
        l_index2 := 0
        jvforN89129 := .T.
        DO WHILE IIF( jvforN89129, ( jvforN89129 := .F., .T. ), ( l_index2++, .T. ) ) .AND. ( ( l_index2 < l_size ) )
            l_image := Self:f_list:get_1( l_index2 )
            l_image:set_1( l_gl )
        ENDDO
    RETURN NIL



