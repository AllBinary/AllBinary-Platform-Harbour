// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.racetrack
#include "hbclass.ch"

CREATE CLASS AllBinaryTiledLayerFactoryInterface INHERIT JObject
   MESSAGE jinit_AllBinaryTiledLayerFactoryInterface_0 METHOD jm1()
   METHOD getInstance_2(l_raceTrackInfo, l_raceTrackData)
   METHOD getMiniInstance_1(l_raceTrackData)
ENDCLASS

CREATE CLASS AllBinaryTiledLayerFactoryInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AllBinaryTiledLayerFactoryInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AllBinaryTiledLayerFactoryInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AllBinaryTiledLayerFactoryInterface_jstatics
   RETURN Self

METHOD jm1() CLASS AllBinaryTiledLayerFactoryInterface
   RETURN Self

    
METHOD getInstance_2(l_raceTrackInfo, l_raceTrackData) CLASS AllBinaryTiledLayerFactoryInterface
   Break( JR_AbstractMethod( "getInstance" ) )
   RETURN NIL

    
METHOD getMiniInstance_1(l_raceTrackData) CLASS AllBinaryTiledLayerFactoryInterface
   Break( JR_AbstractMethod( "getMiniInstance" ) )
   RETURN NIL



