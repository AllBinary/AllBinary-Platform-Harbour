// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS CollidableCompositeLayer INHERIT AllBinaryGameLayer
   VAR f_collidableInferface
   METHOD initFields_CollidableCompositeLayer()
   METHOD jifaces()
   METHOD jinit_CollidableCompositeLayer_4(l_name, l_layerInfo, l_viewPosition, l_collidableBaseBehaviorFactory)
   METHOD getArtificialIntelligenceInterface_0()
   METHOD getCollidableInferface_0()
   METHOD setCollidableInferface_1(l_collidableInferface)
   METHOD implmentsCollidableInterface_0()
   METHOD toStringAppend_1(l_stringBuffer)
   METHOD toString_0()
ENDCLASS

CREATE CLASS CollidableCompositeLayer_jstatics
   VAR f_NULL_COLLIDABLE_COMPOSITE_LAYER
   METHOD jclinit()
   METHOD getNullInstance_0()
ENDCLASS

FUNCTION CollidableCompositeLayer_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CollidableCompositeLayer_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CollidableCompositeLayer_jstatics
    ::f_NULL_COLLIDABLE_COMPOSITE_LAYER := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
   RETURN Self

METHOD initFields_CollidableCompositeLayer() CLASS CollidableCompositeLayer
   CollidableCompositeLayer_jcls()
    ::f_collidableInferface := CollidableNeverCollideBehaviorFactory_jcls():getInstance_0():createBehavior_0()
   RETURN Self

METHOD jifaces() CLASS CollidableCompositeLayer
   RETURN " CollidableInterfaceCompositeInterface " + ::AllBinaryGameLayer:jifaces()

    
METHOD getNullInstance_0() CLASS CollidableCompositeLayer_jstatics
        IF ( JR_Eq( CollidableCompositeLayer_jcls():f_NULL_COLLIDABLE_COMPOSITE_LAYER, NullUtil_jcls():getInstance_0():f_NULL_OBJECT ) )
            CollidableCompositeLayer_jcls():f_NULL_COLLIDABLE_COMPOSITE_LAYER := CollidableCompositeLayer():jinit_CollidableCompositeLayer_4( StringUtil_jcls():getInstance_0():f_EMPTY_STRING, RectangleFactory_jcls():f_SINGLETON, ViewPositionBase_jcls():f_NULL_VIEW_POSITION, CollidableNeverCollideBehaviorFactory_jcls():getInstance_0() )
        ENDIF
        RETURN CollidableCompositeLayer_jcls():f_NULL_COLLIDABLE_COMPOSITE_LAYER

    
METHOD jinit_CollidableCompositeLayer_4(l_name, l_layerInfo, l_viewPosition, l_collidableBaseBehaviorFactory) CLASS CollidableCompositeLayer
        ::AllBinaryGameLayer:jinit_AllBinaryGameLayer_3( l_name, l_layerInfo, l_viewPosition )
        ::initFields_CollidableCompositeLayer()
        IF ( ! JR_Eq( l_collidableBaseBehaviorFactory, CollidableNeverCollideBehaviorFactory_jcls():getInstance_0() ) )
            ::setCollidableInferface_1( l_collidableBaseBehaviorFactory:createBehavior_0() )
        ENDIF
   RETURN Self

    
METHOD getArtificialIntelligenceInterface_0() CLASS CollidableCompositeLayer
        ForcedLogUtil_jcls():log_2( Self:f_commonStrings:f_NOT_IMPLEMENTED, Self )
        RETURN ArtificialIntelligence_jcls():getInstance_0()

    
METHOD getCollidableInferface_0() CLASS CollidableCompositeLayer
        RETURN Self:f_collidableInferface

    
METHOD setCollidableInferface_1(l_collidableInferface) CLASS CollidableCompositeLayer
        Self:f_collidableInferface := l_collidableInferface
    RETURN NIL

    
METHOD implmentsCollidableInterface_0() CLASS CollidableCompositeLayer
        RETURN .T.

    
METHOD toStringAppend_1(l_stringBuffer) CLASS CollidableCompositeLayer
   LOCAL l_commonSeps
        l_commonSeps := CommonSeps_jcls():getInstance_0()
        ::AllBinaryGameLayer:toStringAppend_1( l_stringBuffer )
        l_stringBuffer:append_1( l_commonSeps:f_NEW_LINE )
        l_stringBuffer:append_1( ::getCollidableInferface_0():toString_0() )
    RETURN NIL

    
METHOD toString_0() CLASS CollidableCompositeLayer
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        ::toStringAppend_1( l_stringBuffer )
        RETURN l_stringBuffer:toString_0()



