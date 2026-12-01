// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas
#include "hbclass.ch"

CREATE CLASS OverlayPaintable INHERIT InitUpdatePaintable
   VAR f_logUtil
   METHOD initFields_OverlayPaintable()
   METHOD jinit_OverlayPaintable_0()
   METHOD update_0()
   METHOD paint_1(l_graphics)
ENDCLASS

CREATE CLASS OverlayPaintable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION OverlayPaintable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OverlayPaintable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OverlayPaintable_jstatics
   RETURN Self

METHOD initFields_OverlayPaintable() CLASS OverlayPaintable
   OverlayPaintable_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_OverlayPaintable_0() CLASS OverlayPaintable
   ::InitUpdatePaintable:jinit_InitUpdatePaintable_0()
   ::initFields_OverlayPaintable()
   RETURN Self

    
METHOD update_0() CLASS OverlayPaintable
   LOCAL jvcN68619, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
        RECOVER USING jvcN68619
            IF ValType( jvcN68619 ) != "C"
                jvcN68619 := JR_Caught( jvcN68619 )
                IF JR_InstanceOf( jvcN68619, "Exception" )
                l_e := jvcN68619
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_UPDATE, l_e )
                ELSE
                    Break( jvcN68619 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD paint_1(l_graphics) CLASS OverlayPaintable
    RETURN NIL



