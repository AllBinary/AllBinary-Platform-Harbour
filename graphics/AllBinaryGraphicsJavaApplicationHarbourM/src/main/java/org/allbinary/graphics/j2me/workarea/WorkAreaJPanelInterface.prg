// Generated Code Do Not Modify
// package org.allbinary.graphics.j2me.workarea
#include "hbclass.ch"

CREATE CLASS WorkAreaJPanelInterface INHERIT JObject
   METHOD jifaces()
   METHOD jinit_WorkAreaJPanelInterface_0()
   METHOD getName_0()
   METHOD deselect_0()
   METHOD select_0()
   METHOD changeZoom_1(l_factor)
   METHOD explodeAll_0()
   METHOD autoRotate_2(l_increments, l_totalAngle)
   METHOD autoExplode_2(l_numberOfFrames, l_explodeType)
   METHOD autoMirror_0()
   METHOD play_0()
   METHOD stop_0()
   METHOD isPlaying_0()
   METHOD toDocument_0()
ENDCLASS

CREATE CLASS WorkAreaJPanelInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION WorkAreaJPanelInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := WorkAreaJPanelInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS WorkAreaJPanelInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS WorkAreaJPanelInterface
   RETURN " KeyListener " + ::JObject:jifaces()

METHOD jinit_WorkAreaJPanelInterface_0() CLASS WorkAreaJPanelInterface
   RETURN Self

    
METHOD getName_0() CLASS WorkAreaJPanelInterface
   Break( JR_AbstractMethod( "getName" ) )
   RETURN NIL

    
METHOD deselect_0() CLASS WorkAreaJPanelInterface
   Break( JR_AbstractMethod( "deselect" ) )
   RETURN NIL

    
METHOD select_0() CLASS WorkAreaJPanelInterface
   Break( JR_AbstractMethod( "select" ) )
   RETURN NIL

    
METHOD changeZoom_1(l_factor) CLASS WorkAreaJPanelInterface
   Break( JR_AbstractMethod( "changeZoom" ) )
   RETURN NIL

    
METHOD explodeAll_0() CLASS WorkAreaJPanelInterface
   Break( JR_AbstractMethod( "explodeAll" ) )
   RETURN NIL

    
METHOD autoRotate_2(l_increments, l_totalAngle) CLASS WorkAreaJPanelInterface
   Break( JR_AbstractMethod( "autoRotate" ) )
   RETURN NIL

    
METHOD autoExplode_2(l_numberOfFrames, l_explodeType) CLASS WorkAreaJPanelInterface
   Break( JR_AbstractMethod( "autoExplode" ) )
   RETURN NIL

    
METHOD autoMirror_0() CLASS WorkAreaJPanelInterface
   Break( JR_AbstractMethod( "autoMirror" ) )
   RETURN NIL

    
METHOD play_0() CLASS WorkAreaJPanelInterface
   Break( JR_AbstractMethod( "play" ) )
   RETURN NIL

    
METHOD stop_0() CLASS WorkAreaJPanelInterface
   Break( JR_AbstractMethod( "stop" ) )
   RETURN NIL

    
METHOD isPlaying_0() CLASS WorkAreaJPanelInterface
   Break( JR_AbstractMethod( "isPlaying" ) )
   RETURN NIL

    
METHOD toDocument_0() CLASS WorkAreaJPanelInterface
   Break( JR_AbstractMethod( "toDocument" ) )
   RETURN NIL



