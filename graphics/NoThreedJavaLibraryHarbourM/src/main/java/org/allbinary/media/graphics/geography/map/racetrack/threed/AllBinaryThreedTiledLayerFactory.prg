// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.racetrack.threed
#include "hbclass.ch"

CREATE CLASS AllBinaryThreedTiledLayerFactory INHERIT JObject
   MESSAGE initFields_AllBinaryThreedTiledLayerFactory METHOD jm1()
   MESSAGE jinit_AllBinaryThreedTiledLayerFactory_0 METHOD jm2()
   METHOD getInstance_2(l_raceTrackInfo, l_raceTrackData)
ENDCLASS

CREATE CLASS AllBinaryThreedTiledLayerFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION AllBinaryThreedTiledLayerFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AllBinaryThreedTiledLayerFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AllBinaryThreedTiledLayerFactory_jstatics
    ::f_instance := AllBinaryThreedTiledLayerFactory():jinit_AllBinaryThreedTiledLayerFactory_0()
   RETURN Self

METHOD jm1() CLASS AllBinaryThreedTiledLayerFactory
   AllBinaryThreedTiledLayerFactory_jcls()
   RETURN Self

METHOD jm2() CLASS AllBinaryThreedTiledLayerFactory
   ::JObject:jinit_JObject_0()
   ::initFields_AllBinaryThreedTiledLayerFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS AllBinaryThreedTiledLayerFactory_jstatics
        RETURN AllBinaryThreedTiledLayerFactory_jcls():f_instance

    
METHOD getInstance_2(l_raceTrackInfo, l_raceTrackData) CLASS AllBinaryThreedTiledLayerFactory
        Break( JR_Throwable( Exception():jinit_Exception_1( e"No Threed" ) ) )



