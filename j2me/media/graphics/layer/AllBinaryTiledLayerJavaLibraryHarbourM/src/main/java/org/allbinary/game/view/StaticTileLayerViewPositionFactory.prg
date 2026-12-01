// Generated Code Do Not Modify
// package org.allbinary.game.view
#include "hbclass.ch"

CREATE CLASS StaticTileLayerViewPositionFactory INHERIT JObject
   MESSAGE initFields_StaticTileLayerViewPo_064af763f8 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_StaticTileLayerViewPositionFactory_0 METHOD jm2()
   METHOD getInstance_0()
ENDCLASS

CREATE CLASS StaticTileLayerViewPositionFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION StaticTileLayerViewPositionFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StaticTileLayerViewPositionFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StaticTileLayerViewPositionFactory_jstatics
   RETURN Self

METHOD jm1() CLASS StaticTileLayerViewPositionFactory
   StaticTileLayerViewPositionFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS StaticTileLayerViewPositionFactory
   RETURN " ViewPositionFactoryInterface " + ::JObject:jifaces()

METHOD jm2() CLASS StaticTileLayerViewPositionFactory
   ::JObject:jinit_JObject_0()
   ::initFields_StaticTileLayerViewPo_064af763f8()
   RETURN Self

    
METHOD getInstance_0() CLASS StaticTileLayerViewPositionFactory
        RETURN StaticTileLayerIntoPositionViewPosition():jinit_StaticTileLayerIntoPositio_870bd8ab53()



