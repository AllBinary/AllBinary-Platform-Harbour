// Generated Code Do Not Modify
// package org.allbinary.layer.event
#include "hbclass.ch"

CREATE CLASS LayerManagerEvent INHERIT AllBinaryEventObject
   VAR f_layerInterface
   VAR f_crud
   METHOD initFields_LayerManagerEvent()
   METHOD jinit_LayerManagerEvent_2(l_layerManager, l_crud)
   METHOD getLayerInterface_0()
   METHOD setLayerInterface_1(l_layerInterface)
   METHOD toString_0()
ENDCLASS

CREATE CLASS LayerManagerEvent_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION LayerManagerEvent_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LayerManagerEvent_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LayerManagerEvent_jstatics
   RETURN Self

METHOD initFields_LayerManagerEvent() CLASS LayerManagerEvent
   LayerManagerEvent_jcls()
    ::f_layerInterface := AllBinaryLayer_jcls():f_NULL_ALLBINARY_LAYER
   RETURN Self

    
METHOD jinit_LayerManagerEvent_2(l_layerManager, l_crud) CLASS LayerManagerEvent
        ::AllBinaryEventObject:jinit_AllBinaryEventObject_1( l_layerManager )
        ::initFields_LayerManagerEvent()
        Self:f_crud := l_crud
   RETURN Self

    
METHOD getLayerInterface_0() CLASS LayerManagerEvent
        RETURN Self:f_layerInterface

    
METHOD setLayerInterface_1(l_layerInterface) CLASS LayerManagerEvent
        Self:f_layerInterface := l_layerInterface
    RETURN NIL

    
METHOD toString_0() CLASS LayerManagerEvent
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( e"LayerManagerEvent: \n" )
        l_stringBuffer:append_1( e"LayerInterface: " )
        l_stringBuffer:append_1( ::getLayerInterface_0():toString_0() )
        l_stringBuffer:append_1( e"\nCRUD: " )
        l_stringBuffer:append_1( Self:f_crud )
        RETURN l_stringBuffer:toString_0()



