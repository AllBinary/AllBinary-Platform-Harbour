// Generated Code Do Not Modify
// package org.allbinary.input.automation.module.generic.configuration.profile.actions.script
#include "hbclass.ch"

CREATE CLASS GenericProfileActionScriptJPanel INHERIT JPanel
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_defaultMutableTreeNode
   VAR f_genericProfileActionScript
   VAR f_actionScriptJTree
   VAR f_jScrollPane1
   MESSAGE initFields_GenericProfileActionScriptJPanel METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_GenericProfileActionScriptJPanel_0 METHOD jm2()
   METHOD updateJTree_0()
   MESSAGE getGenericProfileActionScript_0 METHOD jm3()
   MESSAGE setGenericProfileActionScript_1 METHOD jm4(l_genericProfileActionScript)
   METHOD getActionScriptJTree_0()
   METHOD setActionScriptJTree_1(l_actionScriptJTree)
   METHOD initComponents_0()
   MESSAGE actionScriptJTreeMouseReleased_1 METHOD jm5(l_evt)
   MESSAGE actionScriptJTreeMouseClicked_1 METHOD jm6(l_evt)
ENDCLASS

CREATE CLASS GenericProfileActionScriptJPanel_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GenericProfileActionScriptJPanel_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GenericProfileActionScriptJPanel_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GenericProfileActionScriptJPanel_jstatics
   RETURN Self

METHOD jm1() CLASS GenericProfileActionScriptJPanel
   GenericProfileActionScriptJPanel_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_defaultMutableTreeNode := DefaultMutableTreeNode():jinit_DefaultMutableTreeNode_1( e"Root" )
   RETURN Self

METHOD jifaces() CLASS GenericProfileActionScriptJPanel
   RETURN " JTreeInterface " + ::JPanel:jifaces()

    
METHOD jm2() CLASS GenericProfileActionScriptJPanel
   ::JPanel:jinit_JPanel_0()
   ::initFields_GenericProfileActionScriptJPanel()
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_CONSTRUCTOR )
        ::initComponents_0()
   RETURN Self

    
METHOD updateJTree_0() CLASS GenericProfileActionScriptJPanel
   LOCAL l_defaultTreeModel
        l_defaultTreeModel := DefaultTreeModel():jinit_DefaultTreeModel_1( ::getGenericProfileActionScript_0() )
        ::getActionScriptJTree_0():setModel_1( l_defaultTreeModel )
        ::repaint_0()
        Self:f_logUtil:putF_3( e"Updated UI", Self, e"updateJTree" )
    RETURN NIL

    
METHOD jm3() CLASS GenericProfileActionScriptJPanel
        RETURN Self:f_genericProfileActionScript

    
METHOD jm4(l_genericProfileActionScript) CLASS GenericProfileActionScriptJPanel
        Self:f_genericProfileActionScript := l_genericProfileActionScript
    RETURN NIL

    
METHOD getActionScriptJTree_0() CLASS GenericProfileActionScriptJPanel
        RETURN Self:f_actionScriptJTree

    
METHOD setActionScriptJTree_1(l_actionScriptJTree) CLASS GenericProfileActionScriptJPanel
        Self:f_actionScriptJTree := l_actionScriptJTree
    RETURN NIL

    
METHOD initComponents_0() CLASS GenericProfileActionScriptJPanel
        Self:f_jScrollPane1 := JScrollPane():jinit_JScrollPane_0()
        Self:f_actionScriptJTree := JTree():jinit_JTree_0()
        ::setLayout_1( GridLayout():jinit_GridLayout_2( 1, 0 ) )
        Self:f_actionScriptJTree:setPreferredSize_1( Dimension():jinit_Dimension_2( 500, 500 ) )
        Self:f_actionScriptJTree:addMouseListener_1( GenericProfileActionScriptJPanel_f6745743a6():jinit_GenericProfileActionScript_80bb51a213( Self ) )
        Self:f_jScrollPane1:setViewportView_1( Self:f_actionScriptJTree )
        ::add_1( Self:f_jScrollPane1 )
    RETURN NIL

    
METHOD jm5(l_evt) CLASS GenericProfileActionScriptJPanel
   LOCAL l_button, l_treePath, l_anyType, l_customTreeNodeInterface, l_jPopupMenu
        l_button := l_evt:getButton_0()
        IF ( JR_Eq( l_button, MouseEvent_jcls():f_BUTTON3 ) )
            l_treePath := ::getActionScriptJTree_0():getSelectionPath_0()
            IF ( l_treePath != NIL )
                l_anyType := l_treePath:getLastPathComponent_0()
                IF JR_InstanceOf( l_anyType, "CustomTreeNodeInterface" )
                    l_customTreeNodeInterface := l_anyType
                    l_jPopupMenu := l_customTreeNodeInterface:getJPopupMenu_0()
                    l_jPopupMenu:show_3( l_evt:getSource_0(), l_evt:getX_0(), l_evt:getY_0() )
                ENDIF
            ENDIF
        ENDIF
    RETURN NIL

    
METHOD jm6(l_evt) CLASS GenericProfileActionScriptJPanel
    RETURN NIL


CREATE CLASS GenericProfileActionScriptJPanel_f6745743a6 INHERIT MouseAdapter
   VAR f_jouter
   MESSAGE initFields_GenericProfileActionS_a16cdd597a METHOD jm1()
   MESSAGE jinit_GenericProfileActionScript_80bb51a213 METHOD jm2(l_jouter)
   METHOD mouseClicked_1(l_evt)
   METHOD mouseReleased_1(l_evt)
ENDCLASS

CREATE CLASS GenericProfileActionScriptJPanel_f6745743a6_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GenericProfileActionScriptJPanel_f6745743a6_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GenericProfileActionScriptJPanel_f6745743a6_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GenericProfileActionScriptJPanel_f6745743a6_jstatics
   RETURN Self

METHOD jm1() CLASS GenericProfileActionScriptJPanel_f6745743a6
   GenericProfileActionScriptJPanel_f6745743a6_jcls()
   RETURN Self

        
METHOD jm2(l_jouter) CLASS GenericProfileActionScriptJPanel_f6745743a6
            ::MouseAdapter:jinit_MouseAdapter_0(  )
            ::initFields_GenericProfileActionS_a16cdd597a()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD mouseClicked_1(l_evt) CLASS GenericProfileActionScriptJPanel_f6745743a6
            ::f_jouter:actionScriptJTreeMouseClicked_1( l_evt )
        RETURN NIL

        
METHOD mouseReleased_1(l_evt) CLASS GenericProfileActionScriptJPanel_f6745743a6
            ::f_jouter:actionScriptJTreeMouseReleased_1( l_evt )
        RETURN NIL



