// Generated Code Do Not Modify
// package org.allbinary.game.ag.ai.scroller
#include "hbclass.ch"

CREATE CLASS FlockingAI INHERIT BasicAI
   VAR f_allowedDistance INIT 0
   METHOD initFields_FlockingAI()
   METHOD jinit_FlockingAI_3(l_hashtable, l_ownerLayerInterface, l_gameInput)
   METHOD processAI_1(l_allBinaryLayerManager)
   METHOD getXYDistance_1(l_allBinaryLayer)
ENDCLASS

CREATE CLASS FlockingAI_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION FlockingAI_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := FlockingAI_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS FlockingAI_jstatics
   RETURN Self

METHOD initFields_FlockingAI() CLASS FlockingAI
   FlockingAI_jcls()
   RETURN Self

    
METHOD jinit_FlockingAI_3(l_hashtable, l_ownerLayerInterface, l_gameInput) CLASS FlockingAI
   LOCAL l_allowedDistance
        ::BasicAI:jinit_BasicAI_2( l_ownerLayerInterface, l_gameInput )
        ::initFields_FlockingAI()
        l_allowedDistance := l_hashtable:get_1( BasePatrolAI_jcls():f_MAX_DISTANCE )
        Self:f_allowedDistance := l_allowedDistance:intValue_0()
   RETURN Self

    
METHOD processAI_1(l_allBinaryLayerManager) CLASS FlockingAI
   LOCAL l_maxDistance, l_farAllbinaryLayer, l_groupLayerManagerListener, l_list, l_size, l_allBinaryLayer, l_ownerLayerInterface, l_index, jvforN80776, l_distance
        l_maxDistance := 0
        l_farAllbinaryLayer := AllBinaryLayer_jcls():f_NULL_ALLBINARY_LAYER
        l_groupLayerManagerListener := GroupLayerManagerListener_jcls():getInstance_0()
        l_list := l_groupLayerManagerListener:getList_1( BasicGroupFactory_jcls():getInstance_0():f_ENEMY )
        l_size := l_list:size_0()
        l_allBinaryLayer := NIL
        l_ownerLayerInterface := NIL
        l_index := 0
        jvforN80776 := .T.
        DO WHILE IIF( jvforN80776, ( jvforN80776 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_allBinaryLayer := l_list:get_1( l_index )
            IF ( l_allBinaryLayer:getType_0() != WeaponLayer_jcls():getStaticType_0() )
                l_distance := ::getXYDistance_1( l_allBinaryLayer )
                IF ( l_distance > l_maxDistance )
                    l_maxDistance := l_distance
                    l_farAllbinaryLayer := l_allBinaryLayer
                    IF ( l_distance > Self:f_allowedDistance )
                        EXIT
                    ENDIF
                ENDIF
            ENDIF
        ENDDO
        IF ( l_maxDistance > Self:f_allowedDistance )
            IF ( ! JR_Eq( l_farAllbinaryLayer, AllBinaryLayer_jcls():f_NULL_ALLBINARY_LAYER ) )
                l_ownerLayerInterface := ::getOwnerLayerInterface_0()
                IF ( l_farAllbinaryLayer:getXP_0() < l_ownerLayerInterface:getXP_0() )
                    ::processKeyAI_1( Canvas_jcls():f_LEFT )
                ELSEIF ( l_farAllbinaryLayer:getXP_0() > l_ownerLayerInterface:getXP_0() )
                    ::processKeyAI_1( Canvas_jcls():f_RIGHT )
                ELSEIF ( l_farAllbinaryLayer:getYP_0() > l_ownerLayerInterface:getYP_0() )
                    ::processKeyAI_1( Canvas_jcls():f_UP )
                ELSEIF ( l_farAllbinaryLayer:getYP_0() < l_ownerLayerInterface:getYP_0() )
                    ::processKeyAI_1( Canvas_jcls():f_DOWN )
                ENDIF
            ENDIF
        ENDIF
    RETURN NIL

    
METHOD getXYDistance_1(l_allBinaryLayer) CLASS FlockingAI
   LOCAL l_ownerLayerInterface, l_xTotalDistance, l_yTotalDistance, l_mathUtil, l_totalDistance
        l_ownerLayerInterface := ::getOwnerLayerInterface_0()
        l_xTotalDistance := JR_I32( (JR_I32( l_allBinaryLayer:getXP_0() + l_allBinaryLayer:getHalfWidth_0() )) - (JR_I32( l_ownerLayerInterface:getXP_0() + l_ownerLayerInterface:getHalfWidth_0() )) )
        l_yTotalDistance := JR_I32( (JR_I32( l_allBinaryLayer:getYP_0() + l_allBinaryLayer:getHalfHeight_0() )) - (JR_I32( l_ownerLayerInterface:getYP_0() + l_ownerLayerInterface:getHalfHeight_0() )) )
        l_mathUtil := MathUtil_jcls():getInstance_0()
        l_totalDistance := JR_I32( l_mathUtil:abs_1( l_xTotalDistance ) + l_mathUtil:abs_1( l_yTotalDistance ) )
        RETURN l_totalDistance



