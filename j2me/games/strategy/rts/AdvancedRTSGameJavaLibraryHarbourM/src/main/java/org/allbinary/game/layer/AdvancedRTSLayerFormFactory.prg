// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS AdvancedRTSLayerFormFactory INHERIT RTSLayerFormFactory
   VAR f_logUtil
   VAR f_scrollSelectionForm
   MESSAGE initFields_AdvancedRTSLayerFormFactory METHOD jm1()
   METHOD jinit_AdvancedRTSLayerFormFactory_2(l_label, l_itemArrayFactoryInterface)
   METHOD getInstance_1(l_rtsLayer)
ENDCLASS

CREATE CLASS AdvancedRTSLayerFormFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AdvancedRTSLayerFormFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AdvancedRTSLayerFormFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AdvancedRTSLayerFormFactory_jstatics
   RETURN Self

METHOD jm1() CLASS AdvancedRTSLayerFormFactory
   AdvancedRTSLayerFormFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_AdvancedRTSLayerFormFactory_2(l_label, l_itemArrayFactoryInterface) CLASS AdvancedRTSLayerFormFactory
   LOCAL l_scrollSelectionForm, l_items, jvcN80250, l_e, l_commonStrings
   ::RTSLayerFormFactory:jinit_RTSLayerFormFactory_0()
   ::initFields_AdvancedRTSLayerFormFactory()
        l_scrollSelectionForm := ScrollSelectionForm_jcls():getNullScrollSelectionForm_0()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_items := l_itemArrayFactoryInterface:getItems_0()
            l_scrollSelectionForm := RTSScrollSelectionFormFactory_jcls():getInstance_2( l_label, l_items )
        RECOVER USING jvcN80250
            IF ValType( jvcN80250 ) != "C"
                jvcN80250 := JR_Caught( jvcN80250 )
                IF JR_InstanceOf( jvcN80250, "Exception" )
                l_e := jvcN80250
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_CONSTRUCTOR, l_e )
                ELSE
                    Break( jvcN80250 )
                ENDIF
            ENDIF
        END SEQUENCE
        Self:f_scrollSelectionForm := l_scrollSelectionForm
   RETURN Self

    
METHOD getInstance_1(l_rtsLayer) CLASS AdvancedRTSLayerFormFactory
        RETURN Self:f_scrollSelectionForm



