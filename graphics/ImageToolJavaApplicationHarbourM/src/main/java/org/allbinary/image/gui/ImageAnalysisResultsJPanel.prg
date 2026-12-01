// Generated Code Do Not Modify
// package org.allbinary.image.gui
#include "hbclass.ch"

CREATE CLASS ImageAnalysisResultsJPanel INHERIT JPanel
   VAR f_avgBlueJTextField
   VAR f_avgGreenJTextField
   VAR f_avgRedJTextField
   VAR f_jComboBox1
   VAR f_jLabel1
   VAR f_jLabel10
   VAR f_jLabel11
   VAR f_jLabel12
   VAR f_jLabel13
   VAR f_jLabel2
   VAR f_jLabel3
   VAR f_jLabel4
   VAR f_jLabel5
   VAR f_jLabel6
   VAR f_jLabel7
   VAR f_jLabel8
   VAR f_jLabel9
   VAR f_matchingPixelsJTextField
   VAR f_maxBlueJTextField
   VAR f_maxGreenJTextField
   VAR f_maxRedJTextField
   VAR f_minBlueJTextField
   VAR f_minGreenJTextField
   VAR f_minRedJTextField
   VAR f_percentMatchingJTextField
   VAR f_totalPixelsJTextField
   MESSAGE initFields_ImageAnalysisResultsJPanel METHOD jm1()
   METHOD jinit_ImageAnalysisResultsJPanel_1(l_imageAnalysisResultsArray)
   METHOD initComponents_0()
   METHOD updateImageColorRangeResults_1(l_imageAnalysisResults)
ENDCLASS

CREATE CLASS ImageAnalysisResultsJPanel_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageAnalysisResultsJPanel_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageAnalysisResultsJPanel_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageAnalysisResultsJPanel_jstatics
   RETURN Self

METHOD jm1() CLASS ImageAnalysisResultsJPanel
   ImageAnalysisResultsJPanel_jcls()
   RETURN Self

    
METHOD jinit_ImageAnalysisResultsJPanel_1(l_imageAnalysisResultsArray) CLASS ImageAnalysisResultsJPanel
   LOCAL l_imageAnalysisResults
   ::JPanel:jinit_JPanel_0()
   ::initFields_ImageAnalysisResultsJPanel()
        ::initComponents_0()
        l_imageAnalysisResults := l_imageAnalysisResultsArray[ 1 ]
        ::updateImageColorRangeResults_1( l_imageAnalysisResults )
   RETURN Self

    
METHOD initComponents_0() CLASS ImageAnalysisResultsJPanel
   LOCAL l_layout
        Self:f_jLabel1 := JLabel():jinit_JLabel_0()
        Self:f_jLabel2 := JLabel():jinit_JLabel_0()
        Self:f_jLabel3 := JLabel():jinit_JLabel_0()
        Self:f_percentMatchingJTextField := JTextField():jinit_JTextField_0()
        Self:f_totalPixelsJTextField := JTextField():jinit_JTextField_0()
        Self:f_matchingPixelsJTextField := JTextField():jinit_JTextField_0()
        Self:f_jComboBox1 := JComboBox():jinit_JComboBox_0()
        Self:f_jLabel4 := JLabel():jinit_JLabel_0()
        Self:f_jLabel5 := JLabel():jinit_JLabel_0()
        Self:f_jLabel6 := JLabel():jinit_JLabel_0()
        Self:f_jLabel7 := JLabel():jinit_JLabel_0()
        Self:f_avgRedJTextField := JTextField():jinit_JTextField_0()
        Self:f_avgGreenJTextField := JTextField():jinit_JTextField_0()
        Self:f_avgBlueJTextField := JTextField():jinit_JTextField_0()
        Self:f_minGreenJTextField := JTextField():jinit_JTextField_0()
        Self:f_jLabel8 := JLabel():jinit_JLabel_0()
        Self:f_jLabel9 := JLabel():jinit_JLabel_0()
        Self:f_jLabel10 := JLabel():jinit_JLabel_0()
        Self:f_minRedJTextField := JTextField():jinit_JTextField_0()
        Self:f_minBlueJTextField := JTextField():jinit_JTextField_0()
        Self:f_jLabel11 := JLabel():jinit_JLabel_0()
        Self:f_jLabel12 := JLabel():jinit_JLabel_0()
        Self:f_jLabel13 := JLabel():jinit_JLabel_0()
        Self:f_maxRedJTextField := JTextField():jinit_JTextField_0()
        Self:f_maxGreenJTextField := JTextField():jinit_JTextField_0()
        Self:f_maxBlueJTextField := JTextField():jinit_JTextField_0()
        Self:f_jLabel1:setText_1( e"Matching Pixels:" )
        Self:f_jLabel2:setText_1( e"Total Pixels:" )
        Self:f_jLabel3:setText_1( e"Percent Matching:" )
        Self:f_percentMatchingJTextField:setEditable_1( .F. )
        Self:f_totalPixelsJTextField:setEditable_1( .F. )
        Self:f_matchingPixelsJTextField:setEditable_1( .F. )
        Self:f_jComboBox1:setModel_1( DefaultComboBoxModel():jinit_DefaultComboBoxModel_1( { CommonPhoneStrings_jcls():getInstance_0():f_ONE } ) )
        Self:f_jComboBox1:setEnabled_1( .F. )
        Self:f_jLabel4:setText_1( e"Image:" )
        Self:f_jLabel5:setText_1( e"Average Red:" )
        Self:f_jLabel6:setText_1( e"Average Green:" )
        Self:f_jLabel7:setText_1( e"Average Blue:" )
        Self:f_avgRedJTextField:setEditable_1( .F. )
        Self:f_avgGreenJTextField:setEditable_1( .F. )
        Self:f_avgBlueJTextField:setEditable_1( .F. )
        Self:f_minGreenJTextField:setEditable_1( .F. )
        Self:f_jLabel8:setText_1( e"Min Red:" )
        Self:f_jLabel9:setText_1( e"Min Green:" )
        Self:f_jLabel10:setText_1( e"Min Blue:" )
        Self:f_minRedJTextField:setEditable_1( .F. )
        Self:f_minBlueJTextField:setEditable_1( .F. )
        Self:f_jLabel11:setText_1( e"Max Red:" )
        Self:f_jLabel12:setText_1( e"Max Green:" )
        Self:f_jLabel13:setText_1( e"Max Blue:" )
        Self:f_maxRedJTextField:setEditable_1( .F. )
        Self:f_maxGreenJTextField:setEditable_1( .F. )
        Self:f_maxBlueJTextField:setEditable_1( .F. )
        l_layout := GroupLayout():jinit_GroupLayout_1( Self )
        ::setLayout_1( l_layout )
        l_layout:setHorizontalGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_layout:createSequentialGroup_0():addContainerGap_0():addGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addComponent_1( ::f_jLabel3 ):addComponent_1( ::f_jLabel2 ):addComponent_1( ::f_jLabel1 ):addComponent_1( ::f_jLabel5 ):addComponent_1( ::f_jLabel6 ):addComponent_1( ::f_jLabel7 ):addComponent_1( ::f_jLabel4 ) ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addComponent_4( ::f_jComboBox1, GroupLayout_jcls():f_PREFERRED_SIZE, 81, GroupLayout_jcls():f_PREFERRED_SIZE ):addComponent_4( ::f_avgBlueJTextField, GroupLayout_jcls():f_DEFAULT_SIZE, 81, Short_jcls():f_MAX_VALUE ):addComponent_4( ::f_avgGreenJTextField, GroupLayout_jcls():f_DEFAULT_SIZE, 81, Short_jcls():f_MAX_VALUE ):addComponent_4( ::f_avgRedJTextField, GroupLayout_jcls():f_DEFAULT_SIZE, 81, Short_jcls():f_MAX_VALUE ):addComponent_4( ::f_totalPixelsJTextField, GroupLayout_jcls():f_DEFAULT_SIZE, 81, Short_jcls():f_MAX_VALUE ):addComponent_4( ::f_percentMatchingJTextField, GroupLayout_jcls():f_DEFAULT_SIZE, 81, Short_jcls():f_MAX_VALUE ):addComponent_4( ::f_matchingPixelsJTextField, GroupLayout_jcls():f_DEFAULT_SIZE, 81, Short_jcls():f_MAX_VALUE ) ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addComponent_1( ::f_jLabel12 ):addComponent_1( ::f_jLabel13 ):addComponent_1( ::f_jLabel8 ):addComponent_1( ::f_jLabel9 ):addComponent_1( ::f_jLabel10 ):addComponent_1( ::f_jLabel11 ) ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addComponent_4( ::f_minRedJTextField, GroupLayout_jcls():f_PREFERRED_SIZE, 82, GroupLayout_jcls():f_PREFERRED_SIZE ):addComponent_4( ::f_maxGreenJTextField, GroupLayout_jcls():f_PREFERRED_SIZE, 82, GroupLayout_jcls():f_PREFERRED_SIZE ):addComponent_4( ::f_minGreenJTextField, GroupLayout_jcls():f_PREFERRED_SIZE, 82, GroupLayout_jcls():f_PREFERRED_SIZE ):addComponent_4( ::f_minBlueJTextField, GroupLayout_jcls():f_PREFERRED_SIZE, 82, GroupLayout_jcls():f_PREFERRED_SIZE ):addComponent_4( ::f_maxRedJTextField, GroupLayout_jcls():f_PREFERRED_SIZE, 82, GroupLayout_jcls():f_PREFERRED_SIZE ):addComponent_4( ::f_maxBlueJTextField, GroupLayout_jcls():f_PREFERRED_SIZE, 82, GroupLayout_jcls():f_PREFERRED_SIZE ) ):addContainerGap_2( 18, Short_jcls():f_MAX_VALUE ) ) )
        l_layout:setVerticalGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_layout:createSequentialGroup_0():addGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_BASELINE ):addComponent_1( ::f_jLabel4 ):addComponent_4( ::f_jComboBox1, GroupLayout_jcls():f_PREFERRED_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_PREFERRED_SIZE ) ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_BASELINE ):addComponent_1( ::f_jLabel1 ):addComponent_4( ::f_matchingPixelsJTextField, GroupLayout_jcls():f_PREFERRED_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_PREFERRED_SIZE ):addComponent_1( ::f_jLabel8 ):addComponent_4( ::f_minRedJTextField, GroupLayout_jcls():f_PREFERRED_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_PREFERRED_SIZE ) ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_BASELINE ):addComponent_1( ::f_jLabel2 ):addComponent_4( ::f_totalPixelsJTextField, GroupLayout_jcls():f_PREFERRED_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_PREFERRED_SIZE ):addComponent_1( ::f_jLabel9 ):addComponent_4( ::f_minGreenJTextField, GroupLayout_jcls():f_PREFERRED_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_PREFERRED_SIZE ) ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_BASELINE ):addComponent_1( ::f_jLabel3 ):addComponent_4( ::f_percentMatchingJTextField, GroupLayout_jcls():f_PREFERRED_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_PREFERRED_SIZE ):addComponent_1( ::f_jLabel10 ):addComponent_4( ::f_minBlueJTextField, GroupLayout_jcls():f_PREFERRED_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_PREFERRED_SIZE ) ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_BASELINE ):addComponent_1( ::f_jLabel5 ):addComponent_4( ::f_avgRedJTextField, GroupLayout_jcls():f_PREFERRED_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_PREFERRED_SIZE ):addComponent_1( ::f_jLabel11 ):addComponent_4( ::f_maxRedJTextField, GroupLayout_jcls():f_PREFERRED_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_PREFERRED_SIZE ) ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_BASELINE ):addComponent_1( ::f_jLabel6 ):addComponent_4( ::f_avgGreenJTextField, GroupLayout_jcls():f_PREFERRED_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_PREFERRED_SIZE ):addComponent_4( ::f_maxGreenJTextField, GroupLayout_jcls():f_PREFERRED_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_PREFERRED_SIZE ):addComponent_1( ::f_jLabel12 ) ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_BASELINE ):addComponent_1( ::f_jLabel7 ):addComponent_4( ::f_avgBlueJTextField, GroupLayout_jcls():f_PREFERRED_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_PREFERRED_SIZE ):addComponent_1( ::f_jLabel13 ):addComponent_4( ::f_maxBlueJTextField, GroupLayout_jcls():f_PREFERRED_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_PREFERRED_SIZE ) ) ) )
    RETURN NIL

    
METHOD updateImageColorRangeResults_1(l_imageAnalysisResults) CLASS ImageAnalysisResultsJPanel
   LOCAL l_imageColorRangeResults, l_imageColorResults
        l_imageColorRangeResults := l_imageAnalysisResults:getImageColorRangeResults_0()
        Self:f_matchingPixelsJTextField:setText_1( l_imageColorRangeResults:getMatchingPixelsChecked_0():toString_0() )
        Self:f_totalPixelsJTextField:setText_1( l_imageColorRangeResults:getTotalPixelsChecked_0():toString_0() )
        Self:f_percentMatchingJTextField:setText_1( JR_F32( l_imageColorRangeResults:getPercent_0() ):toString_0() )
        l_imageColorResults := l_imageAnalysisResults:getImageColorResults_0()
        Self:f_avgRedJTextField:setText_1( JR_F32( l_imageColorResults:getColorAverage_0():getAvgRed_0() ):toString_0() )
        Self:f_avgGreenJTextField:setText_1( JR_F32( l_imageColorResults:getColorAverage_0():getAvgGreen_0() ):toString_0() )
        Self:f_avgBlueJTextField:setText_1( JR_F32( l_imageColorResults:getColorAverage_0():getAvgBlue_0() ):toString_0() )
        Self:f_minRedJTextField:setText_1( l_imageColorResults:getColorRange_0():getMinRed_0():toString_0() )
        Self:f_minGreenJTextField:setText_1( l_imageColorResults:getColorRange_0():getMinGreen_0():toString_0() )
        Self:f_minBlueJTextField:setText_1( l_imageColorResults:getColorRange_0():getMinBlue_0():toString_0() )
        Self:f_maxRedJTextField:setText_1( l_imageColorResults:getColorRange_0():getMaxRed_0():toString_0() )
        Self:f_maxGreenJTextField:setText_1( l_imageColorResults:getColorRange_0():getMaxGreen_0():toString_0() )
        Self:f_maxBlueJTextField:setText_1( l_imageColorResults:getColorRange_0():getMaxBlue_0():toString_0() )
    RETURN NIL



