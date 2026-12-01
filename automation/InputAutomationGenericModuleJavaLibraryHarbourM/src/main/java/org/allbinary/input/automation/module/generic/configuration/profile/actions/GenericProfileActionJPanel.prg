// Generated Code Do Not Modify
// package org.allbinary.input.automation.module.generic.configuration.profile.actions
#include "hbclass.ch"

CREATE CLASS GenericProfileActionJPanel INHERIT JPanel
   VAR f_logUtil
   VAR f_genericProfileAction
   VAR f_genericProfileActionScriptJPanel
   VAR f_blankProfileActionScriptJPanel
   VAR f_genericProfileActionScriptJScrollPane
   VAR f_ifJLabel
   VAR f_newAlwaysJButton
   VAR f_newColorAtJButton
   VAR f_newTimeIntervalJButton
   MESSAGE initFields_GenericProfileActionJPanel METHOD jm1()
   METHOD jinit_GenericProfileActionJPanel_0()
   METHOD updateProfileActionUI_0()
   METHOD getGenericProfileAction_0()
   METHOD setGenericProfileAction_1(l_genericProfileAction)
   MESSAGE getGenericProfileActionScriptJPanel_0 METHOD jm2()
   MESSAGE setGenericProfileActionScriptJPanel_1 METHOD jm3(l_genericProfileActionScriptJPanel)
   METHOD initComponents_0()
   MESSAGE newTimeIntervalJButtonActionPerformed_1 METHOD jm4(l_evt)
   METHOD newAlwaysJButtonActionPerformed_1(l_evt)
   METHOD newColorAtJButtonActionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS GenericProfileActionJPanel_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GenericProfileActionJPanel_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GenericProfileActionJPanel_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GenericProfileActionJPanel_jstatics
   RETURN Self

METHOD jm1() CLASS GenericProfileActionJPanel
   GenericProfileActionJPanel_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_GenericProfileActionJPanel_0() CLASS GenericProfileActionJPanel
   ::JPanel:jinit_JPanel_0()
   ::initFields_GenericProfileActionJPanel()
        ::initComponents_0()
   RETURN Self

    
METHOD updateProfileActionUI_0() CLASS GenericProfileActionJPanel
   LOCAL l_genericProfileActionScriptJPanel, l_layout
        Self:f_blankProfileActionScriptJPanel:removeAll_0()
        l_genericProfileActionScriptJPanel := GenericProfileActionScriptJPanel():jinit_GenericProfileActionScriptJPanel_0()
        JTreeInterfaceFactory_jcls():getInstance_0():set_1( l_genericProfileActionScriptJPanel )
        ::setGenericProfileActionScriptJPanel_1( l_genericProfileActionScriptJPanel )
        ::getGenericProfileActionScriptJPanel_0():setGenericProfileActionScript_1( ::getGenericProfileAction_0():getGenericProfileActionScript_0() )
        ::getGenericProfileActionScriptJPanel_0():updateJTree_0()
        l_layout := Self:f_blankProfileActionScriptJPanel:getLayout_0()
        l_layout:setHorizontalGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGap_3( 0, 395, Short_jcls():f_MAX_VALUE ):addComponent_4( ::getGenericProfileActionScriptJPanel_0(), GroupLayout_jcls():f_PREFERRED_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_PREFERRED_SIZE ) )
        l_layout:setVerticalGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGap_3( 0, 256, Short_jcls():f_MAX_VALUE ):addComponent_4( ::getGenericProfileActionScriptJPanel_0(), GroupLayout_jcls():f_PREFERRED_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_PREFERRED_SIZE ) )
        Self:f_logUtil:putF_3( e"Updated UI", Self, e"updateUI" )
    RETURN NIL

    
METHOD getGenericProfileAction_0() CLASS GenericProfileActionJPanel
        RETURN Self:f_genericProfileAction

    
METHOD setGenericProfileAction_1(l_genericProfileAction) CLASS GenericProfileActionJPanel
        Self:f_genericProfileAction := l_genericProfileAction
    RETURN NIL

    
METHOD jm2() CLASS GenericProfileActionJPanel
        RETURN Self:f_genericProfileActionScriptJPanel

    
METHOD jm3(l_genericProfileActionScriptJPanel) CLASS GenericProfileActionJPanel
        Self:f_genericProfileActionScriptJPanel := l_genericProfileActionScriptJPanel
    RETURN NIL

    
METHOD initComponents_0() CLASS GenericProfileActionJPanel
   LOCAL l_blankProfileActionScriptJPanelLayout, l_layout
        Self:f_genericProfileActionScriptJScrollPane := JScrollPane():jinit_JScrollPane_0()
        Self:f_blankProfileActionScriptJPanel := JPanel():jinit_JPanel_0()
        Self:f_ifJLabel := JLabel():jinit_JLabel_0()
        Self:f_newColorAtJButton := JButton():jinit_JButton_0()
        Self:f_newTimeIntervalJButton := JButton():jinit_JButton_0()
        Self:f_newAlwaysJButton := JButton():jinit_JButton_0()
        ::setMinimumSize_1( Dimension():jinit_Dimension_2( 440, 275 ) )
        ::setPreferredSize_1( Dimension():jinit_Dimension_2( 440, 275 ) )
        Self:f_genericProfileActionScriptJScrollPane:setPreferredSize_1( Dimension():jinit_Dimension_2( 474, 270 ) )
        Self:f_blankProfileActionScriptJPanel:setMinimumSize_1( Dimension():jinit_Dimension_2( 400, 200 ) )
        l_blankProfileActionScriptJPanelLayout := GroupLayout():jinit_GroupLayout_1( Self:f_blankProfileActionScriptJPanel )
        Self:f_blankProfileActionScriptJPanel:setLayout_1( l_blankProfileActionScriptJPanelLayout )
        l_blankProfileActionScriptJPanelLayout:setHorizontalGroup_1( l_blankProfileActionScriptJPanelLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGap_3( 0, 9996, Short_jcls():f_MAX_VALUE ) )
        l_blankProfileActionScriptJPanelLayout:setVerticalGroup_1( l_blankProfileActionScriptJPanelLayout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGap_3( 0, 9967, Short_jcls():f_MAX_VALUE ) )
        Self:f_genericProfileActionScriptJScrollPane:setViewportView_1( Self:f_blankProfileActionScriptJPanel )
        Self:f_ifJLabel:setText_1( e"Conditions:" )
        Self:f_newColorAtJButton:setText_1( e"Color Range At" )
        Self:f_newColorAtJButton:addActionListener_1( GenericProfileActionJPanel_Gener_37596e9c86():jinit_GenericProfileActionJPanel_5146768373( Self ) )
        Self:f_newTimeIntervalJButton:setText_1( e"Time Interval" )
        Self:f_newTimeIntervalJButton:addActionListener_1( GenericProfileActionJPanel_Gener_37596e9c87():jinit_GenericProfileActionJPanel_5146768734( Self ) )
        Self:f_newAlwaysJButton:setText_1( e"Always On/Off" )
        Self:f_newAlwaysJButton:addActionListener_1( GenericProfileActionJPanel_Gener_37596e9c88():jinit_GenericProfileActionJPanel_5146768af5( Self ) )
        l_layout := GroupLayout():jinit_GroupLayout_1( Self )
        ::setLayout_1( l_layout )
        l_layout:setHorizontalGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_layout:createSequentialGroup_0():addComponent_1( ::f_ifJLabel ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addComponent_1( ::f_newColorAtJButton ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addComponent_1( ::f_newTimeIntervalJButton ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addComponent_1( ::f_newAlwaysJButton ):addContainerGap_2( 61, Short_jcls():f_MAX_VALUE ) ):addComponent_4( ::f_genericProfileActionScriptJScrollPane, GroupLayout_jcls():f_DEFAULT_SIZE, 440, Short_jcls():f_MAX_VALUE ) )
        l_layout:setVerticalGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_layout:createSequentialGroup_0():addGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_BASELINE ):addComponent_4( ::f_ifJLabel, GroupLayout_jcls():f_PREFERRED_SIZE, 14, GroupLayout_jcls():f_PREFERRED_SIZE ):addComponent_1( ::f_newColorAtJButton ):addComponent_1( ::f_newTimeIntervalJButton ):addComponent_1( ::f_newAlwaysJButton ) ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addComponent_4( ::f_genericProfileActionScriptJScrollPane, GroupLayout_jcls():f_DEFAULT_SIZE, 246, Short_jcls():f_MAX_VALUE ) ) )
    RETURN NIL

    
METHOD jm4(l_evt) CLASS GenericProfileActionJPanel
        Self:f_logUtil:putF_3( e"New Time Interval Action Condition", Self, e"newTimeIntervalJButtonActionPerformed" )
        ::getGenericProfileAction_0():getGenericProfileActionScript_0():addCondition_1( TimeIntervalActionScriptCondition():jinit_TimeIntervalActionScriptCondition_0() )
        ::updateProfileActionUI_0()
    RETURN NIL

    
METHOD newAlwaysJButtonActionPerformed_1(l_evt) CLASS GenericProfileActionJPanel
        Self:f_logUtil:putF_3( e"New EveryTime Action Condition", Self, e"newEveryTimeJButtonActionPerformed" )
        ::getGenericProfileAction_0():getGenericProfileActionScript_0():addCondition_1( AlwaysActionScriptCondition():jinit_AlwaysActionScriptCondition_0() )
        ::updateProfileActionUI_0()
    RETURN NIL

    
METHOD newColorAtJButtonActionPerformed_1(l_evt) CLASS GenericProfileActionJPanel
        Self:f_logUtil:putF_3( e"New Color At Action Condition", Self, e"newColorAtJButtonActionPerformed" )
        ::getGenericProfileAction_0():getGenericProfileActionScript_0():addCondition_1( ColorAtActionScriptCondition():jinit_ColorAtActionScriptCondition_0() )
        ::updateProfileActionUI_0()
    RETURN NIL


CREATE CLASS GenericProfileActionJPanel_Gener_37596e9c86 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_GenericProfileActionJ_cec0a7d05a METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_GenericProfileActionJPanel_5146768373 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS GenericProfileActionJPanel_Gener_37596e9c86_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GenericProfileActionJPanel_Gener_37596e9c86_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GenericProfileActionJPanel_Gener_37596e9c86_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GenericProfileActionJPanel_Gener_37596e9c86_jstatics
   RETURN Self

METHOD jm1() CLASS GenericProfileActionJPanel_Gener_37596e9c86
   GenericProfileActionJPanel_Gener_37596e9c86_jcls()
   RETURN Self

METHOD jifaces() CLASS GenericProfileActionJPanel_Gener_37596e9c86
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS GenericProfileActionJPanel_Gener_37596e9c86
   ::JObject:jinit_JObject_0()
   ::initFields_GenericProfileActionJ_cec0a7d05a()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS GenericProfileActionJPanel_Gener_37596e9c86
            ::f_jouter:newColorAtJButtonActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS GenericProfileActionJPanel_Gener_37596e9c87 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_GenericProfileActionJ_cec0a7d05b METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_GenericProfileActionJPanel_5146768734 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS GenericProfileActionJPanel_Gener_37596e9c87_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GenericProfileActionJPanel_Gener_37596e9c87_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GenericProfileActionJPanel_Gener_37596e9c87_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GenericProfileActionJPanel_Gener_37596e9c87_jstatics
   RETURN Self

METHOD jm1() CLASS GenericProfileActionJPanel_Gener_37596e9c87
   GenericProfileActionJPanel_Gener_37596e9c87_jcls()
   RETURN Self

METHOD jifaces() CLASS GenericProfileActionJPanel_Gener_37596e9c87
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS GenericProfileActionJPanel_Gener_37596e9c87
   ::JObject:jinit_JObject_0()
   ::initFields_GenericProfileActionJ_cec0a7d05b()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS GenericProfileActionJPanel_Gener_37596e9c87
            ::f_jouter:newTimeIntervalJButtonActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS GenericProfileActionJPanel_Gener_37596e9c88 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_GenericProfileActionJ_cec0a7d05c METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_GenericProfileActionJPanel_5146768af5 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS GenericProfileActionJPanel_Gener_37596e9c88_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GenericProfileActionJPanel_Gener_37596e9c88_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GenericProfileActionJPanel_Gener_37596e9c88_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GenericProfileActionJPanel_Gener_37596e9c88_jstatics
   RETURN Self

METHOD jm1() CLASS GenericProfileActionJPanel_Gener_37596e9c88
   GenericProfileActionJPanel_Gener_37596e9c88_jcls()
   RETURN Self

METHOD jifaces() CLASS GenericProfileActionJPanel_Gener_37596e9c88
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS GenericProfileActionJPanel_Gener_37596e9c88
   ::JObject:jinit_JObject_0()
   ::initFields_GenericProfileActionJ_cec0a7d05c()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS GenericProfileActionJPanel_Gener_37596e9c88
            ::f_jouter:newAlwaysJButtonActionPerformed_1( l_evt )
        RETURN NIL



