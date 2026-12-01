// Generated Code Do Not Modify
// package org.allbinary.graphics.canvas.transition.progress
#include "hbclass.ch"

CREATE CLASS LazyProgressCanvas INHERIT ProgressCanvas
   METHOD initFields_LazyProgressCanvas()
   METHOD jinit_LazyProgressCanvas_3(l_title, l_backgroundBasicColor, l_foregroundBasicColor)
   METHOD start_0()
   METHOD end_0()
   METHOD inGame_0()
   METHOD endFromInitialLazyLoadingComplete_0()
   METHOD endIfPaintedSinceStart_0()
ENDCLASS

CREATE CLASS LazyProgressCanvas_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION LazyProgressCanvas_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LazyProgressCanvas_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LazyProgressCanvas_jstatics
   RETURN Self

METHOD initFields_LazyProgressCanvas() CLASS LazyProgressCanvas
   LazyProgressCanvas_jcls()
   RETURN Self

    
METHOD jinit_LazyProgressCanvas_3(l_title, l_backgroundBasicColor, l_foregroundBasicColor) CLASS LazyProgressCanvas
        ::ProgressCanvas:jinit_ProgressCanvas_3( l_title, l_backgroundBasicColor, l_foregroundBasicColor )
        ::initFields_LazyProgressCanvas()
   RETURN Self

    
METHOD start_0() CLASS LazyProgressCanvas
        ::ProgressCanvas:start_0()
        Self:f_hasPainted := .F.
    RETURN NIL

    
METHOD end_0() CLASS LazyProgressCanvas
   LOCAL jvcN79029, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_END_METHOD_NAME )
            ::endActual_0()
            Self:f_paintable := Self:f_GAUGE_PAINTABLE
            ImageCacheFactory_jcls():getInstance_0():runTask_0()
            ImageCacheFactory_jcls():getInstance_0():progressEnded_0()
        RECOVER USING jvcN79029
            IF ValType( jvcN79029 ) != "C"
                jvcN79029 := JR_Caught( jvcN79029 )
                IF JR_InstanceOf( jvcN79029, "Exception" )
                l_e := jvcN79029
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_END_METHOD_NAME )
                ELSE
                    Break( jvcN79029 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD inGame_0() CLASS LazyProgressCanvas
        Self:f_inGameProcessor := Processor_jcls():getInstance_0()
    RETURN NIL

    
METHOD endFromInitialLazyLoadingComplete_0() CLASS LazyProgressCanvas
        ::ProgressCanvas:endFromInitialLazyLoadingComplete_0()
        Self:f_paintable := NullPaintable_jcls():getInstance_0()
    RETURN NIL

    
METHOD endIfPaintedSinceStart_0() CLASS LazyProgressCanvas
        IF ( ( JR_Eq( Self:f_paintable, Self:f_GAUGE_PAINTABLE ) ) .AND. Self:f_hasPainted )
            ::endFromInitialLazyLoadingComplete_0()
        ENDIF
    RETURN NIL



