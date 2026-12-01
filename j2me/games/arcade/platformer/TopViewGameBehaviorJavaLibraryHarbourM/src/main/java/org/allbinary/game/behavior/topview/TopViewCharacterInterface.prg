// Generated Code Do Not Modify
// package org.allbinary.game.behavior.topview
#include "hbclass.ch"

CREATE CLASS TopViewCharacterInterface INHERIT JObject
   METHOD jinit_TopViewCharacterInterface_0()
   METHOD terrainMove_4(l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_x, l_y)
   METHOD terrainEvent_5(l_x, l_y, l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_geographicMapCellPosition)
   METHOD move_0()
   METHOD upp_0()
   METHOD leftp_0()
   METHOD rightp_0()
   METHOD reset_0()
ENDCLASS

CREATE CLASS TopViewCharacterInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TopViewCharacterInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TopViewCharacterInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TopViewCharacterInterface_jstatics
   RETURN Self

METHOD jinit_TopViewCharacterInterface_0() CLASS TopViewCharacterInterface
   RETURN Self

    
METHOD terrainMove_4(l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_x, l_y) CLASS TopViewCharacterInterface
   Break( JR_AbstractMethod( "terrainMove" ) )
   RETURN NIL

    
METHOD terrainEvent_5(l_x, l_y, l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_geographicMapCellPosition) CLASS TopViewCharacterInterface
   Break( JR_AbstractMethod( "terrainEvent" ) )
   RETURN NIL

    
METHOD move_0() CLASS TopViewCharacterInterface
   Break( JR_AbstractMethod( "move" ) )
   RETURN NIL

    
METHOD upp_0() CLASS TopViewCharacterInterface
   Break( JR_AbstractMethod( "upp" ) )
   RETURN NIL

    
METHOD leftp_0() CLASS TopViewCharacterInterface
   Break( JR_AbstractMethod( "leftp" ) )
   RETURN NIL

    
METHOD rightp_0() CLASS TopViewCharacterInterface
   Break( JR_AbstractMethod( "rightp" ) )
   RETURN NIL

    
METHOD reset_0() CLASS TopViewCharacterInterface
   Break( JR_AbstractMethod( "reset" ) )
   RETURN NIL



