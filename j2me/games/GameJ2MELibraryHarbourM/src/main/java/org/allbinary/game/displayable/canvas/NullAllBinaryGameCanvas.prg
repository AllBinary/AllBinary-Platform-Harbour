// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas
#include "hbclass.ch"

CREATE CLASS NullAllBinaryGameCanvas INHERIT JObject
   METHOD initFields_NullAllBinaryGameCanvas()
   METHOD jifaces()
   METHOD jinit_NullAllBinaryGameCanvas_0()
   METHOD getLayerManager_0()
   METHOD addCommand_1(l_cmd)
   METHOD getHeight_0()
   METHOD getWidth_0()
   METHOD removeCommand_1(l_cmd)
   METHOD setCommandListener_1(l_l)
ENDCLASS

CREATE CLASS NullAllBinaryGameCanvas_jstatics
   VAR f_NULL_ALLBINARY_GAME_CANVAS
   METHOD jclinit()
ENDCLASS

FUNCTION NullAllBinaryGameCanvas_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NullAllBinaryGameCanvas_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NullAllBinaryGameCanvas_jstatics
    ::f_NULL_ALLBINARY_GAME_CANVAS := NullAllBinaryGameCanvas():jinit_NullAllBinaryGameCanvas_0()
   RETURN Self

METHOD initFields_NullAllBinaryGameCanvas() CLASS NullAllBinaryGameCanvas
   NullAllBinaryGameCanvas_jcls()
   RETURN Self

METHOD jifaces() CLASS NullAllBinaryGameCanvas
   RETURN " AllBinaryGameCanvasInterface " + ::JObject:jifaces()

METHOD jinit_NullAllBinaryGameCanvas_0() CLASS NullAllBinaryGameCanvas
   ::JObject:jinit_JObject_0()
   ::initFields_NullAllBinaryGameCanvas()
   RETURN Self

    
METHOD getLayerManager_0() CLASS NullAllBinaryGameCanvas
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD addCommand_1(l_cmd) CLASS NullAllBinaryGameCanvas
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD getHeight_0() CLASS NullAllBinaryGameCanvas
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD getWidth_0() CLASS NullAllBinaryGameCanvas
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD removeCommand_1(l_cmd) CLASS NullAllBinaryGameCanvas
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD setCommandListener_1(l_l) CLASS NullAllBinaryGameCanvas
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )



