// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles.renderer
#include "hbclass.ch"

CREATE CLASS EmulatorCustomRenderer INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_renderStrings
   METHOD initFields_EmulatorCustomRenderer()
   METHOD jinit_EmulatorCustomRenderer_0()
   METHOD onSurfaceCreated_2(l_gl, l_eglConfig)
ENDCLASS

CREATE CLASS EmulatorCustomRenderer_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION EmulatorCustomRenderer_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := EmulatorCustomRenderer_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS EmulatorCustomRenderer_jstatics
   RETURN Self

METHOD initFields_EmulatorCustomRenderer() CLASS EmulatorCustomRenderer
   EmulatorCustomRenderer_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_renderStrings := RendererStrings_jcls():getInstance_0()
   RETURN Self

METHOD jinit_EmulatorCustomRenderer_0() CLASS EmulatorCustomRenderer
   ::JObject:jinit_JObject_0()
   ::initFields_EmulatorCustomRenderer()
   RETURN Self

    
METHOD onSurfaceCreated_2(l_gl, l_eglConfig) CLASS EmulatorCustomRenderer
   LOCAL l_initEmulatorFactory, l_WAIT_FOR_EMULATOR, jvcN71322, l_e
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_renderStrings:f_ON_SURFACE_CREATED )
        l_initEmulatorFactory := InitEmulatorFactory_jcls():getInstance_0()
        IF ( ! l_initEmulatorFactory:isInitEmulator_0() )
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                l_WAIT_FOR_EMULATOR := e"Waiting on Emulator Initialization"
                DO WHILE ( ! l_initEmulatorFactory:isInitEmulator_0() )
                    PreLogUtil_jcls():put_3( l_WAIT_FOR_EMULATOR, Self, Self:f_renderStrings:f_ON_SURFACE_CREATED )
                    JThread_jcls():sleep_1( 180 )
                ENDDO
            RECOVER USING jvcN71322
                IF ValType( jvcN71322 ) != "C"
                    jvcN71322 := JR_Caught( jvcN71322 )
                    IF JR_InstanceOf( jvcN71322, "Exception" )
                    l_e := jvcN71322
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_renderStrings:f_ON_SURFACE_CREATED, l_e )
                    ELSE
                        Break( jvcN71322 )
                    ENDIF
                ENDIF
            END SEQUENCE
        ENDIF
    RETURN NIL



