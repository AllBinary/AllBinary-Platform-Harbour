// Generated Code Do Not Modify
// package org.allbinary.input.automation.module.generic.configuration.profile.actions.script
#include "hbclass.ch"

CREATE CLASS ActionScriptItemJPanel INHERIT JPanel
   VAR f_childActionScriptConditionJPanel
   VAR f_newActionScriptConditionJPanel
   VAR f_newActionScriptInputJPanel
   VAR f_removeJPanel
   VAR f_scriptItemJPanel
   METHOD initFields_ActionScriptItemJPanel()
   METHOD jinit_ActionScriptItemJPanel_0()
   METHOD getNewActionScriptInputJPanel_0()
   METHOD setNewActionScriptInputJPanel_1(l_newActionScriptInputJPanel)
   METHOD getRemoveJPanel_0()
   METHOD setRemoveJPanel_1(l_removeJPanel)
   METHOD getScriptItemJPanel_0()
   METHOD setScriptItemJPanel_1(l_scriptItemJPanel)
   METHOD getNewActionScriptConditionJPanel_0()
   METHOD setNewActionScriptConditionJPanel_1(l_newActionScriptConditionJPanel)
   METHOD getChildActionScriptConditionJPanel_0()
   METHOD setChildActionScriptConditionJPanel_1(l_childActionScriptConditionJPanel)
   METHOD initComponents_0()
ENDCLASS

CREATE CLASS ActionScriptItemJPanel_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ActionScriptItemJPanel_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ActionScriptItemJPanel_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ActionScriptItemJPanel_jstatics
   RETURN Self

METHOD initFields_ActionScriptItemJPanel() CLASS ActionScriptItemJPanel
   ActionScriptItemJPanel_jcls()
   RETURN Self

    
METHOD jinit_ActionScriptItemJPanel_0() CLASS ActionScriptItemJPanel
   ::JPanel:jinit_JPanel_0()
   ::initFields_ActionScriptItemJPanel()
        ::initComponents_0()
   RETURN Self

    
METHOD getNewActionScriptInputJPanel_0() CLASS ActionScriptItemJPanel
        RETURN Self:f_newActionScriptInputJPanel

    
METHOD setNewActionScriptInputJPanel_1(l_newActionScriptInputJPanel) CLASS ActionScriptItemJPanel
        Self:f_newActionScriptInputJPanel := l_newActionScriptInputJPanel
    RETURN NIL

    
METHOD getRemoveJPanel_0() CLASS ActionScriptItemJPanel
        RETURN Self:f_removeJPanel

    
METHOD setRemoveJPanel_1(l_removeJPanel) CLASS ActionScriptItemJPanel
        Self:f_removeJPanel := l_removeJPanel
    RETURN NIL

    
METHOD getScriptItemJPanel_0() CLASS ActionScriptItemJPanel
        RETURN Self:f_scriptItemJPanel

    
METHOD setScriptItemJPanel_1(l_scriptItemJPanel) CLASS ActionScriptItemJPanel
        Self:f_scriptItemJPanel := l_scriptItemJPanel
    RETURN NIL

    
METHOD getNewActionScriptConditionJPanel_0() CLASS ActionScriptItemJPanel
        RETURN Self:f_newActionScriptConditionJPanel

    
METHOD setNewActionScriptConditionJPanel_1(l_newActionScriptConditionJPanel) CLASS ActionScriptItemJPanel
        Self:f_newActionScriptConditionJPanel := l_newActionScriptConditionJPanel
    RETURN NIL

    
METHOD getChildActionScriptConditionJPanel_0() CLASS ActionScriptItemJPanel
        RETURN Self:f_childActionScriptConditionJPanel

    
METHOD setChildActionScriptConditionJPanel_1(l_childActionScriptConditionJPanel) CLASS ActionScriptItemJPanel
        Self:f_childActionScriptConditionJPanel := l_childActionScriptConditionJPanel
    RETURN NIL

    
METHOD initComponents_0() CLASS ActionScriptItemJPanel
   LOCAL l_childActionScriptConditionJPanelLayout, l_layout
        Self:f_newActionScriptInputJPanel := JPanel():jinit_JPanel_0()
        Self:f_childActionScriptConditionJPanel := JPanel():jinit_JPanel_0()
        Self:f_newActionScriptConditionJPanel := JPanel():jinit_JPanel_0()
        Self:f_scriptItemJPanel := JPanel():jinit_JPanel_0()
        Self:f_removeJPanel := JPanel():jinit_JPanel_0()
        Self:f_newActionScriptInputJPanel:setLayout_1( GridLayout():jinit_GridLayout_2( 1, 0 ) )
        l_childActionScriptConditionJPanelLayout := GroupLayout():jinit_GroupLayout_1( Self:f_childActionScriptConditionJPanel )
        Self:f_childActionScriptConditionJPanel:setLayout_1( l_childActionScriptConditionJPanelLayout )
        l_childActionScriptConditionJPanelLayout:setHorizontalGroup_1( l_childActionScriptConditionJPanelLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGap_3( 0, 229, Short_jcls():f_MAX_VALUE ) )
        l_childActionScriptConditionJPanelLayout:setVerticalGroup_1( l_childActionScriptConditionJPanelLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGap_3( 0, 8, Short_jcls():f_MAX_VALUE ) )
        Self:f_newActionScriptConditionJPanel:setLayout_1( GridLayout():jinit_GridLayout_2( 1, 0 ) )
        Self:f_scriptItemJPanel:setLayout_1( GridLayout():jinit_GridLayout_2( 1, 1 ) )
        Self:f_removeJPanel:setLayout_1( GridLayout():jinit_GridLayout_2( 1, 1 ) )
        Self:f_removeJPanel:setMinimumSize_1( Dimension():jinit_Dimension_2( 30, 20 ) )
        l_layout := GroupLayout():jinit_GroupLayout_1( Self )
        ::setLayout_1( l_layout )
        l_layout:setHorizontalGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_layout:createSequentialGroup_0():addComponent_4( ::f_scriptItemJPanel, GroupLayout_jcls():f_PREFERRED_SIZE, 167, GroupLayout_jcls():f_PREFERRED_SIZE ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addComponent_4( ::f_removeJPanel, GroupLayout_jcls():f_DEFAULT_SIZE, 56, Short_jcls():f_MAX_VALUE ) ):addComponent_4( ::f_newActionScriptInputJPanel, GroupLayout_jcls():f_DEFAULT_SIZE, 229, Short_jcls():f_MAX_VALUE ):addComponent_4( ::f_newActionScriptConditionJPanel, GroupLayout_jcls():f_DEFAULT_SIZE, 229, Short_jcls():f_MAX_VALUE ):addComponent_4( ::f_childActionScriptConditionJPanel, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, Short_jcls():f_MAX_VALUE ) )
        l_layout:setVerticalGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_layout:createSequentialGroup_0():addGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addComponent_4( ::f_scriptItemJPanel, GroupLayout_jcls():f_DEFAULT_SIZE, 31, Short_jcls():f_MAX_VALUE ):addComponent_5( ::f_removeJPanel, GroupLayout_jcls():f_Alignment:f_TRAILING, GroupLayout_jcls():f_DEFAULT_SIZE, 31, Short_jcls():f_MAX_VALUE ) ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addComponent_4( ::f_childActionScriptConditionJPanel, GroupLayout_jcls():f_PREFERRED_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_PREFERRED_SIZE ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addComponent_4( ::f_newActionScriptConditionJPanel, GroupLayout_jcls():f_PREFERRED_SIZE, 28, GroupLayout_jcls():f_PREFERRED_SIZE ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addComponent_4( ::f_newActionScriptInputJPanel, GroupLayout_jcls():f_PREFERRED_SIZE, 30, GroupLayout_jcls():f_PREFERRED_SIZE ) ) )
    RETURN NIL



