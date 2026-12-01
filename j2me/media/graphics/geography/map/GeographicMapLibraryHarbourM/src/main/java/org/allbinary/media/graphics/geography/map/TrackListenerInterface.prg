// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map
#include "hbclass.ch"

CREATE CLASS TrackListenerInterface INHERIT JObject
   METHOD jinit_TrackListenerInterface_0()
   METHOD finished_1(l_layerInterface)
ENDCLASS

CREATE CLASS TrackListenerInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TrackListenerInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TrackListenerInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TrackListenerInterface_jstatics
   RETURN Self

METHOD jinit_TrackListenerInterface_0() CLASS TrackListenerInterface
   RETURN Self

    
METHOD finished_1(l_layerInterface) CLASS TrackListenerInterface
   Break( JR_AbstractMethod( "finished" ) )
   RETURN NIL



