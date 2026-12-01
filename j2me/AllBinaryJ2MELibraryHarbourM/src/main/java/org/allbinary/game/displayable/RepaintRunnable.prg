// Generated Code Do Not Modify
// package org.allbinary.game.displayable
#include "hbclass.ch"

CREATE CLASS RepaintRunnable INHERIT ARunnable
   VAR f_canvas
   METHOD initFields_RepaintRunnable()
   METHOD jinit_RepaintRunnable_1(l_canvas)
   METHOD run_0()
ENDCLASS

CREATE CLASS RepaintRunnable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RepaintRunnable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RepaintRunnable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RepaintRunnable_jstatics
   RETURN Self

METHOD initFields_RepaintRunnable() CLASS RepaintRunnable
   RepaintRunnable_jcls()
   RETURN Self

    
METHOD jinit_RepaintRunnable_1(l_canvas) CLASS RepaintRunnable
   ::ARunnable:jinit_ARunnable_0()
   ::initFields_RepaintRunnable()
        Self:f_canvas := l_canvas
   RETURN Self

    
METHOD run_0() CLASS RepaintRunnable
   LOCAL jvcN74555, l_e, l_commonStrings, l_logUtil
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_canvas:repaint_0()
            DisplayInfoSingleton_jcls():getInstance_0():process_0()
        RECOVER USING jvcN74555
            IF ValType( jvcN74555 ) != "C"
                jvcN74555 := JR_Caught( jvcN74555 )
                IF JR_InstanceOf( jvcN74555, "Exception" )
                l_e := jvcN74555
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            l_logUtil := LogUtil_jcls():getInstance_0()
            l_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_RUN, l_e )
                ELSE
                    Break( jvcN74555 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL



