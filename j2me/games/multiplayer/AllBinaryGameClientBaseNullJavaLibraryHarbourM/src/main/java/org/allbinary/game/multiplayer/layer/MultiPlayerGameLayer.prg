// Generated Code Do Not Modify
// package org.allbinary.game.multiplayer.layer
#include "hbclass.ch"

CREATE CLASS MultiPlayerGameLayer INHERIT CollidableDestroyableDamageableLayer
   METHOD initFields_MultiPlayerGameLayer()
   METHOD jifaces()
   METHOD jinit_MultiPlayerGameLayer_5(l_remoteInfo, l_groupInterface, l_name, l_layerInfo, l_viewPosition)
   METHOD getMultiplayerBehavior_0()
   METHOD setPingInfo_1(l_show)
   METHOD setFiring_1(l_firing)
   METHOD getFiring_0()
ENDCLASS

CREATE CLASS MultiPlayerGameLayer_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MultiPlayerGameLayer_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MultiPlayerGameLayer_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MultiPlayerGameLayer_jstatics
   RETURN Self

METHOD initFields_MultiPlayerGameLayer() CLASS MultiPlayerGameLayer
   MultiPlayerGameLayer_jcls()
   RETURN Self

METHOD jifaces() CLASS MultiPlayerGameLayer
   RETURN " MultiPlayerGameLayerInterface " + ::CollidableDestroyableDamageableLayer:jifaces()

    
METHOD jinit_MultiPlayerGameLayer_5(l_remoteInfo, l_groupInterface, l_name, l_layerInfo, l_viewPosition) CLASS MultiPlayerGameLayer
        ::CollidableDestroyableDamageableLayer:jinit_CollidableDestroyableDamageableLayer_4( l_groupInterface, l_name, l_layerInfo, l_viewPosition )
        ::initFields_MultiPlayerGameLayer()
   RETURN Self

    
METHOD getMultiplayerBehavior_0() CLASS MultiPlayerGameLayer
        RETURN MultiplayerBehavior_jcls():f_NULL_MULTIPLAYER_BEHAVIOR

    
METHOD setPingInfo_1(l_show) CLASS MultiPlayerGameLayer
    RETURN NIL

    
METHOD setFiring_1(l_firing) CLASS MultiPlayerGameLayer
    RETURN NIL

    
METHOD getFiring_0() CLASS MultiPlayerGameLayer
        RETURN 0



