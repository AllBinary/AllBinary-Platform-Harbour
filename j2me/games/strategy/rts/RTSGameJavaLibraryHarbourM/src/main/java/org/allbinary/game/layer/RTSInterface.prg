// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS RTSInterface INHERIT JObject
   METHOD jinit_RTSInterface_0()
   METHOD isSelfUpgradeable_0()
   METHOD isCompleted_0()
   METHOD getPercentComplete_0()
   METHOD getLevel_0()
   METHOD getMaxLevel_0()
   METHOD getCost_0()
   METHOD downgrade_0()
   METHOD getDowngradeCost_0()
   METHOD isDowngradeable_0()
   METHOD getUpgradeCost_0()
   METHOD isUpgradeable_0()
   METHOD upgrade_0()
ENDCLASS

CREATE CLASS RTSInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RTSInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RTSInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RTSInterface_jstatics
   RETURN Self

METHOD jinit_RTSInterface_0() CLASS RTSInterface
   RETURN Self

    
METHOD isSelfUpgradeable_0() CLASS RTSInterface
   Break( JR_AbstractMethod( "isSelfUpgradeable" ) )
   RETURN NIL

    
METHOD isCompleted_0() CLASS RTSInterface
   Break( JR_AbstractMethod( "isCompleted" ) )
   RETURN NIL

    
METHOD getPercentComplete_0() CLASS RTSInterface
   Break( JR_AbstractMethod( "getPercentComplete" ) )
   RETURN NIL

    
METHOD getLevel_0() CLASS RTSInterface
   Break( JR_AbstractMethod( "getLevel" ) )
   RETURN NIL

    
METHOD getMaxLevel_0() CLASS RTSInterface
   Break( JR_AbstractMethod( "getMaxLevel" ) )
   RETURN NIL

    
METHOD getCost_0() CLASS RTSInterface
   Break( JR_AbstractMethod( "getCost" ) )
   RETURN NIL

    
METHOD downgrade_0() CLASS RTSInterface
   Break( JR_AbstractMethod( "downgrade" ) )
   RETURN NIL

    
METHOD getDowngradeCost_0() CLASS RTSInterface
   Break( JR_AbstractMethod( "getDowngradeCost" ) )
   RETURN NIL

    
METHOD isDowngradeable_0() CLASS RTSInterface
   Break( JR_AbstractMethod( "isDowngradeable" ) )
   RETURN NIL

    
METHOD getUpgradeCost_0() CLASS RTSInterface
   Break( JR_AbstractMethod( "getUpgradeCost" ) )
   RETURN NIL

    
METHOD isUpgradeable_0() CLASS RTSInterface
   Break( JR_AbstractMethod( "isUpgradeable" ) )
   RETURN NIL

    
METHOD upgrade_0() CLASS RTSInterface
   Break( JR_AbstractMethod( "upgrade" ) )
   RETURN NIL



