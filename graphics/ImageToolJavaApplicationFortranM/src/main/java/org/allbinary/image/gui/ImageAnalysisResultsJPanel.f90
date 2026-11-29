!
! AllBinary Open License Version 1
! Copyright (c) 2011 AllBinary
! 
! By agreeing to this license you and any business entity you represent are
! legally bound to the AllBinary Open License Version 1 legal agreement.
! 
! You may obtain the AllBinary Open License Version 1 legal agreement from
! AllBinary or the root directory of AllBinary's AllBinary Platform repository.
! 
! Created By: Travis Berthelot
!  
! Generated Code Do Not Modify
! package org.allbinary.image.gui
module ImageAnalysisResultsJPanel_m
  use JR_m
  use ImageAnalysisResults_m
  use ImageColorRangeResults_m
  use ImageColorResults_m
  use CommonPhoneStrings_m
  use Long_m
  use Short_m
  use Float_m
  use Long_m
  use Float_m
  use ColorAverage_m
  use ColorRange_m
  implicit none

  type, extends(JPanel) :: ImageAnalysisResultsJPanel
    class(JTextField), pointer :: f_avgBlueJTextField => null()
    class(JTextField), pointer :: f_avgGreenJTextField => null()
    class(JTextField), pointer :: f_avgRedJTextField => null()
    class(JComboBox), pointer :: f_jComboBox1 => null()
    class(JLabel), pointer :: f_jLabel1 => null()
    class(JLabel), pointer :: f_jLabel10 => null()
    class(JLabel), pointer :: f_jLabel11 => null()
    class(JLabel), pointer :: f_jLabel12 => null()
    class(JLabel), pointer :: f_jLabel13 => null()
    class(JLabel), pointer :: f_jLabel2 => null()
    class(JLabel), pointer :: f_jLabel3 => null()
    class(JLabel), pointer :: f_jLabel4 => null()
    class(JLabel), pointer :: f_jLabel5 => null()
    class(JLabel), pointer :: f_jLabel6 => null()
    class(JLabel), pointer :: f_jLabel7 => null()
    class(JLabel), pointer :: f_jLabel8 => null()
    class(JLabel), pointer :: f_jLabel9 => null()
    class(JTextField), pointer :: f_matchingPixelsJTextField => null()
    class(JTextField), pointer :: f_maxBlueJTextField => null()
    class(JTextField), pointer :: f_maxGreenJTextField => null()
    class(JTextField), pointer :: f_maxRedJTextField => null()
    class(JTextField), pointer :: f_minBlueJTextField => null()
    class(JTextField), pointer :: f_minGreenJTextField => null()
    class(JTextField), pointer :: f_minRedJTextField => null()
    class(JTextField), pointer :: f_percentMatchingJTextField => null()
    class(JTextField), pointer :: f_totalPixelsJTextField => null()
  contains
    procedure :: jm_initComponents_0 => ImageAnalysisResultsJPanel_jm_initComponents_0
    procedure :: jm_updateImageColorRangeResults_1 => ImageAnalysisResultsJPanel_jm_updateImageColorRangeResults_1
  end type


contains

  function ImageAnalysisResultsJPanel_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ImageAnalysisResultsJPanel), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ImageAnalysisResultsJPanel)
      jresult => object
    end select
  end function

  recursive function ImageAnalysisResultsJPanel_jnew_1(j_imageAnalysisResultsArray) result(this)
    type(JRef) :: j_imageAnalysisResultsArray(:)
    class(ImageAnalysisResultsJPanel), pointer :: this
    class(ImageAnalysisResults), pointer :: j_imageAnalysisResults
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'ImageAnalysisResultsJPanel'
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
        call this%jm_initComponents_0()
        j_imageAnalysisResults => ImageAnalysisResults_jcast(j_imageAnalysisResultsArray((0) + 1)%v)
        call this%jm_updateImageColorRangeResults_1(j_imageAnalysisResults)
  end function

  recursive subroutine ImageAnalysisResultsJPanel_jm_initComponents_0(this)
    class(ImageAnalysisResultsJPanel), target :: this
    class(GroupLayout), pointer :: j_layout
    class(CommonPhoneStrings), pointer :: jtemp1
    class(JObject), pointer :: jtemp2
    class(JObject), pointer :: jtemp3
    class(JObject), pointer :: jtemp4
    class(JObject), pointer :: jtemp5
    class(JObject), pointer :: jtemp6
    class(JObject), pointer :: jtemp7
    class(JObject), pointer :: jtemp8
    class(JObject), pointer :: jtemp9
    class(JObject), pointer :: jtemp10
    class(JObject), pointer :: jtemp11
    class(JObject), pointer :: jtemp12
    class(JObject), pointer :: jtemp13
    class(JObject), pointer :: jtemp14
    class(JObject), pointer :: jtemp15
    class(JObject), pointer :: jtemp16
    class(JObject), pointer :: jtemp17
    class(JObject), pointer :: jtemp18
    class(JObject), pointer :: jtemp19
    class(JObject), pointer :: jtemp20
    class(JObject), pointer :: jtemp21
    class(JObject), pointer :: jtemp22
    class(JObject), pointer :: jtemp23
    class(JObject), pointer :: jtemp24
    class(JObject), pointer :: jtemp25
    class(JObject), pointer :: jtemp26
    class(JObject), pointer :: jtemp27
    class(JObject), pointer :: jtemp28
    class(JObject), pointer :: jtemp29
    class(JObject), pointer :: jtemp30
    class(JObject), pointer :: jtemp31
    class(JObject), pointer :: jtemp32
    class(JObject), pointer :: jtemp33
    class(JObject), pointer :: jtemp34
    class(JObject), pointer :: jtemp35
    class(JObject), pointer :: jtemp36
    class(JObject), pointer :: jtemp37
    class(JObject), pointer :: jtemp38
    class(JObject), pointer :: jtemp39
    class(JObject), pointer :: jtemp40
    class(JObject), pointer :: jtemp41
    class(JObject), pointer :: jtemp42
    class(JObject), pointer :: jtemp43
    class(JObject), pointer :: jtemp44
    class(JObject), pointer :: jtemp45
    class(JObject), pointer :: jtemp46
    class(JObject), pointer :: jtemp47
    class(JObject), pointer :: jtemp48
    class(JObject), pointer :: jtemp49
    class(JObject), pointer :: jtemp50
    class(JObject), pointer :: jtemp51
    class(JObject), pointer :: jtemp52
    class(JObject), pointer :: jtemp53
    class(JObject), pointer :: jtemp54
    class(JObject), pointer :: jtemp55
    class(JObject), pointer :: jtemp56
    class(JObject), pointer :: jtemp57
    class(JObject), pointer :: jtemp58
    class(JObject), pointer :: jtemp59
    class(JObject), pointer :: jtemp60
    class(JObject), pointer :: jtemp61
    class(JObject), pointer :: jtemp62
    class(JObject), pointer :: jtemp63
    class(JObject), pointer :: jtemp64
    class(JObject), pointer :: jtemp65
    class(JObject), pointer :: jtemp66
    class(JObject), pointer :: jtemp67
    class(JObject), pointer :: jtemp68
    class(JObject), pointer :: jtemp69
    class(JObject), pointer :: jtemp70
    class(JObject), pointer :: jtemp71
    class(JObject), pointer :: jtemp72
    class(JObject), pointer :: jtemp73
    class(JObject), pointer :: jtemp74
    class(JObject), pointer :: jtemp75
    class(JObject), pointer :: jtemp76
    class(JObject), pointer :: jtemp77
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_jLabel1 => JLabel_jnew_0()
        this%f_jLabel2 => JLabel_jnew_0()
        this%f_jLabel3 => JLabel_jnew_0()
        this%f_percentMatchingJTextField => JTextField_jnew_0()
        this%f_totalPixelsJTextField => JTextField_jnew_0()
        this%f_matchingPixelsJTextField => JTextField_jnew_0()
        this%f_jComboBox1 => JComboBox_jnew_0()
        this%f_jLabel4 => JLabel_jnew_0()
        this%f_jLabel5 => JLabel_jnew_0()
        this%f_jLabel6 => JLabel_jnew_0()
        this%f_jLabel7 => JLabel_jnew_0()
        this%f_avgRedJTextField => JTextField_jnew_0()
        this%f_avgGreenJTextField => JTextField_jnew_0()
        this%f_avgBlueJTextField => JTextField_jnew_0()
        this%f_minGreenJTextField => JTextField_jnew_0()
        this%f_jLabel8 => JLabel_jnew_0()
        this%f_jLabel9 => JLabel_jnew_0()
        this%f_jLabel10 => JLabel_jnew_0()
        this%f_minRedJTextField => JTextField_jnew_0()
        this%f_minBlueJTextField => JTextField_jnew_0()
        this%f_jLabel11 => JLabel_jnew_0()
        this%f_jLabel12 => JLabel_jnew_0()
        this%f_jLabel13 => JLabel_jnew_0()
        this%f_maxRedJTextField => JTextField_jnew_0()
        this%f_maxGreenJTextField => JTextField_jnew_0()
        this%f_maxBlueJTextField => JTextField_jnew_0()
        call this%f_jLabel1%jm_setText_1('Matching Pixels:')
        call this%f_jLabel2%jm_setText_1('Total Pixels:')
        call this%f_jLabel3%jm_setText_1('Percent Matching:')
        call this%f_percentMatchingJTextField%jm_setEditable_1(.false.)
        call this%f_totalPixelsJTextField%jm_setEditable_1(.false.)
        call this%f_matchingPixelsJTextField%jm_setEditable_1(.false.)
        jtemp1 => CommonPhoneStrings_jm_getInstance_0()
        call this%f_jComboBox1%jm_setModel_1(DefaultComboBoxModel_jnew_1([JString :: JString(jtemp1%f_ONE)]))
        call this%f_jComboBox1%jm_setEnabled_1(.false.)
        call this%f_jLabel4%jm_setText_1('Image:')
        call this%f_jLabel5%jm_setText_1('Average Red:')
        call this%f_jLabel6%jm_setText_1('Average Green:')
        call this%f_jLabel7%jm_setText_1('Average Blue:')
        call this%f_avgRedJTextField%jm_setEditable_1(.false.)
        call this%f_avgGreenJTextField%jm_setEditable_1(.false.)
        call this%f_avgBlueJTextField%jm_setEditable_1(.false.)
        call this%f_minGreenJTextField%jm_setEditable_1(.false.)
        call this%f_jLabel8%jm_setText_1('Min Red:')
        call this%f_jLabel9%jm_setText_1('Min Green:')
        call this%f_jLabel10%jm_setText_1('Min Blue:')
        call this%f_minRedJTextField%jm_setEditable_1(.false.)
        call this%f_minBlueJTextField%jm_setEditable_1(.false.)
        call this%f_jLabel11%jm_setText_1('Max Red:')
        call this%f_jLabel12%jm_setText_1('Max Green:')
        call this%f_jLabel13%jm_setText_1('Max Blue:')
        call this%f_maxRedJTextField%jm_setEditable_1(.false.)
        call this%f_maxGreenJTextField%jm_setEditable_1(.false.)
        call this%f_maxBlueJTextField%jm_setEditable_1(.false.)
        j_layout => GroupLayout_jnew_1(this)
        call this%jm_setLayout_1(j_layout)
        associate (jstatic_N69184 => GroupLayout_jstatic_Alignment(), jstatic_N69360 => GroupLayout_jstatic_Alignment(), jstatic_N69474 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N69568 => GroupLayout_jstatic_Alignment(), jstatic_N69934 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N70021 => GroupLayout_jstatic_Alignment(), jstatic_N70123 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N70210 => GroupLayout_jstatic_Alignment())
        jtemp18 => j_layout%jm_createParallelGroup_1(jstatic_N69360%f_LEADING)
        jtemp17 => jtemp18%jm_addComponent_1(this%f_jLabel3)
        jtemp16 => jtemp17%jm_addComponent_1(this%f_jLabel2)
        jtemp25 => j_layout%jm_createParallelGroup_1(jstatic_N69568%f_LEADING)
        jtemp15 => jtemp16%jm_addComponent_1(this%f_jLabel1)
        jtemp24 => jtemp25%jm_addComponent_4(this%f_jComboBox1, GroupLayout_jstatic_PREFERRED_SIZE(), 81, GroupLayout_jstatic_PREFERRED_SIZE())
        jtemp14 => jtemp15%jm_addComponent_1(this%f_jLabel5)
        jtemp23 => jtemp24%jm_addComponent_4(this%f_avgBlueJTextField, GroupLayout_jstatic_DEFAULT_SIZE(), 81, Short_jstatic_MAX_VALUE())
        jtemp13 => jtemp14%jm_addComponent_1(this%f_jLabel6)
        jtemp22 => jtemp23%jm_addComponent_4(this%f_avgGreenJTextField, GroupLayout_jstatic_DEFAULT_SIZE(), 81, Short_jstatic_MAX_VALUE())
        jtemp31 => j_layout%jm_createParallelGroup_1(jstatic_N70021%f_LEADING)
        jtemp12 => jtemp13%jm_addComponent_1(this%f_jLabel7)
        jtemp21 => jtemp22%jm_addComponent_4(this%f_avgRedJTextField, GroupLayout_jstatic_DEFAULT_SIZE(), 81, Short_jstatic_MAX_VALUE())
        jtemp30 => jtemp31%jm_addComponent_1(this%f_jLabel12)
        jtemp11 => j_layout%jm_createSequentialGroup_0()
        jtemp20 => jtemp21%jm_addComponent_4(this%f_totalPixelsJTextField, GroupLayout_jstatic_DEFAULT_SIZE(), 81, Short_jstatic_MAX_VALUE())
        jtemp29 => jtemp30%jm_addComponent_1(this%f_jLabel13)
        jtemp37 => j_layout%jm_createParallelGroup_1(jstatic_N70210%f_LEADING)
        jtemp10 => jtemp11%jm_addContainerGap_0()
        jtemp19 => jtemp20%jm_addComponent_4(this%f_percentMatchingJTextField, GroupLayout_jstatic_DEFAULT_SIZE(), 81, Short_jstatic_MAX_VALUE())
        jtemp28 => jtemp29%jm_addComponent_1(this%f_jLabel8)
        jtemp36 => jtemp37%jm_addComponent_4(this%f_minRedJTextField, GroupLayout_jstatic_PREFERRED_SIZE(), 82, GroupLayout_jstatic_PREFERRED_SIZE())
        jtemp9 => jtemp10%jm_addGroup_1(jtemp12%jm_addComponent_1(this%f_jLabel4))
        jtemp27 => jtemp28%jm_addComponent_1(this%f_jLabel9)
        jtemp35 => jtemp36%jm_addComponent_4(this%f_maxGreenJTextField, GroupLayout_jstatic_PREFERRED_SIZE(), 82, GroupLayout_jstatic_PREFERRED_SIZE())
        jtemp8 => jtemp9%jm_addPreferredGap_1(jstatic_N69474%f_RELATED)
        jtemp26 => jtemp27%jm_addComponent_1(this%f_jLabel10)
        jtemp34 => jtemp35%jm_addComponent_4(this%f_minGreenJTextField, GroupLayout_jstatic_PREFERRED_SIZE(), 82, GroupLayout_jstatic_PREFERRED_SIZE())
        jtemp7 => jtemp8%jm_addGroup_1(jtemp19%jm_addComponent_4(this%f_matchingPixelsJTextField, GroupLayout_jstatic_DEFAULT_SIZE(), 81, Short_jstatic_MAX_VALUE()))
        jtemp33 => jtemp34%jm_addComponent_4(this%f_minBlueJTextField, GroupLayout_jstatic_PREFERRED_SIZE(), 82, GroupLayout_jstatic_PREFERRED_SIZE())
        jtemp6 => jtemp7%jm_addPreferredGap_1(jstatic_N69934%f_RELATED)
        jtemp32 => jtemp33%jm_addComponent_4(this%f_maxRedJTextField, GroupLayout_jstatic_PREFERRED_SIZE(), 82, GroupLayout_jstatic_PREFERRED_SIZE())
        jtemp5 => jtemp6%jm_addGroup_1(jtemp26%jm_addComponent_1(this%f_jLabel11))
        jtemp4 => jtemp5%jm_addPreferredGap_1(jstatic_N70123%f_RELATED)
        jtemp3 => jtemp4%jm_addGroup_1(jtemp32%jm_addComponent_4(this%f_maxBlueJTextField, GroupLayout_jstatic_PREFERRED_SIZE(), 82, GroupLayout_jstatic_PREFERRED_SIZE()))
        jtemp2 => j_layout%jm_createParallelGroup_1(jstatic_N69184%f_LEADING)
        call j_layout%jm_setHorizontalGroup_1(jtemp2%jm_addGroup_1(jtemp3%jm_addContainerGap_2(18, Short_jstatic_MAX_VALUE())))
        end associate
        associate (jstatic_N70599 => GroupLayout_jstatic_Alignment(), jstatic_N70767 => GroupLayout_jstatic_Alignment(), jstatic_N70869 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N70942 => GroupLayout_jstatic_Alignment(), jstatic_N71116 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N71189 => GroupLayout_jstatic_Alignment(), jstatic_N71363 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N71436 => GroupLayout_jstatic_Alignment(), jstatic_N71610 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N71683 => GroupLayout_jstatic_Alignment(), jstatic_N71857 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N71930 => GroupLayout_jstatic_Alignment(), jstatic_N72104 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N72177 => GroupLayout_jstatic_Alignment())
        jtemp53 => j_layout%jm_createParallelGroup_1(jstatic_N70767%f_BASELINE)
        jtemp57 => j_layout%jm_createParallelGroup_1(jstatic_N70942%f_BASELINE)
        jtemp52 => jtemp53%jm_addComponent_1(this%f_jLabel4)
        jtemp56 => jtemp57%jm_addComponent_1(this%f_jLabel1)
        jtemp55 => jtemp56%jm_addComponent_4(this%f_matchingPixelsJTextField, GroupLayout_jstatic_PREFERRED_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_PREFERRED_SIZE())
        jtemp61 => j_layout%jm_createParallelGroup_1(jstatic_N71189%f_BASELINE)
        jtemp51 => j_layout%jm_createSequentialGroup_0()
        jtemp54 => jtemp55%jm_addComponent_1(this%f_jLabel8)
        jtemp60 => jtemp61%jm_addComponent_1(this%f_jLabel2)
        jtemp50 => jtemp51%jm_addGroup_1(jtemp52%jm_addComponent_4(this%f_jComboBox1, GroupLayout_jstatic_PREFERRED_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_PREFERRED_SIZE()))
        jtemp59 => jtemp60%jm_addComponent_4(this%f_totalPixelsJTextField, GroupLayout_jstatic_PREFERRED_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_PREFERRED_SIZE())
        jtemp65 => j_layout%jm_createParallelGroup_1(jstatic_N71436%f_BASELINE)
        jtemp49 => jtemp50%jm_addPreferredGap_1(jstatic_N70869%f_RELATED)
        jtemp58 => jtemp59%jm_addComponent_1(this%f_jLabel9)
        jtemp64 => jtemp65%jm_addComponent_1(this%f_jLabel3)
        jtemp48 => jtemp49%jm_addGroup_1(jtemp54%jm_addComponent_4(this%f_minRedJTextField, GroupLayout_jstatic_PREFERRED_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_PREFERRED_SIZE()))
        jtemp63 => jtemp64%jm_addComponent_4(this%f_percentMatchingJTextField, GroupLayout_jstatic_PREFERRED_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_PREFERRED_SIZE())
        jtemp69 => j_layout%jm_createParallelGroup_1(jstatic_N71683%f_BASELINE)
        jtemp47 => jtemp48%jm_addPreferredGap_1(jstatic_N71116%f_RELATED)
        jtemp62 => jtemp63%jm_addComponent_1(this%f_jLabel10)
        jtemp68 => jtemp69%jm_addComponent_1(this%f_jLabel5)
        jtemp46 => jtemp47%jm_addGroup_1(jtemp58%jm_addComponent_4(this%f_minGreenJTextField, GroupLayout_jstatic_PREFERRED_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_PREFERRED_SIZE()))
        jtemp67 => jtemp68%jm_addComponent_4(this%f_avgRedJTextField, GroupLayout_jstatic_PREFERRED_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_PREFERRED_SIZE())
        jtemp73 => j_layout%jm_createParallelGroup_1(jstatic_N71930%f_BASELINE)
        jtemp45 => jtemp46%jm_addPreferredGap_1(jstatic_N71363%f_RELATED)
        jtemp66 => jtemp67%jm_addComponent_1(this%f_jLabel11)
        jtemp72 => jtemp73%jm_addComponent_1(this%f_jLabel6)
        jtemp44 => jtemp45%jm_addGroup_1(jtemp62%jm_addComponent_4(this%f_minBlueJTextField, GroupLayout_jstatic_PREFERRED_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_PREFERRED_SIZE()))
        jtemp71 => jtemp72%jm_addComponent_4(this%f_avgGreenJTextField, GroupLayout_jstatic_PREFERRED_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_PREFERRED_SIZE())
        jtemp77 => j_layout%jm_createParallelGroup_1(jstatic_N72177%f_BASELINE)
        jtemp43 => jtemp44%jm_addPreferredGap_1(jstatic_N71610%f_RELATED)
        jtemp70 => jtemp71%jm_addComponent_4(this%f_maxGreenJTextField, GroupLayout_jstatic_PREFERRED_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_PREFERRED_SIZE())
        jtemp76 => jtemp77%jm_addComponent_1(this%f_jLabel7)
        jtemp42 => jtemp43%jm_addGroup_1(jtemp66%jm_addComponent_4(this%f_maxRedJTextField, GroupLayout_jstatic_PREFERRED_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_PREFERRED_SIZE()))
        jtemp75 => jtemp76%jm_addComponent_4(this%f_avgBlueJTextField, GroupLayout_jstatic_PREFERRED_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_PREFERRED_SIZE())
        jtemp41 => jtemp42%jm_addPreferredGap_1(jstatic_N71857%f_RELATED)
        jtemp74 => jtemp75%jm_addComponent_1(this%f_jLabel13)
        jtemp40 => jtemp41%jm_addGroup_1(jtemp70%jm_addComponent_1(this%f_jLabel12))
        jtemp39 => jtemp40%jm_addPreferredGap_1(jstatic_N72104%f_RELATED)
        jtemp38 => j_layout%jm_createParallelGroup_1(jstatic_N70599%f_LEADING)
        call j_layout%jm_setVerticalGroup_1(jtemp38%jm_addGroup_1(jtemp39%jm_addGroup_1(jtemp74%jm_addComponent_4(this%f_maxBlueJTextField, GroupLayout_jstatic_PREFERRED_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_PREFERRED_SIZE()))))
        end associate
  end subroutine

  recursive subroutine ImageAnalysisResultsJPanel_jm_updateImageColorRangeResults_1(this, j_imageAnalysisResults)
    class(ImageAnalysisResultsJPanel), target :: this
    class(ImageAnalysisResults), target, optional :: j_imageAnalysisResults
    class(ImageColorRangeResults), pointer :: j_imageColorRangeResults
    class(ImageColorResults), pointer :: j_imageColorResults
    integer(8) :: jtemp78
    integer(8) :: jtemp79
    real(4) :: jtemp80
    real(4) :: jtemp81
    class(ColorAverage), pointer :: jtemp82
    real(4) :: jtemp83
    class(ColorAverage), pointer :: jtemp84
    real(4) :: jtemp85
    class(ColorAverage), pointer :: jtemp86
    integer(8) :: jtemp87
    class(ColorRange), pointer :: jtemp88
    integer(8) :: jtemp89
    class(ColorRange), pointer :: jtemp90
    integer(8) :: jtemp91
    class(ColorRange), pointer :: jtemp92
    integer(8) :: jtemp93
    class(ColorRange), pointer :: jtemp94
    integer(8) :: jtemp95
    class(ColorRange), pointer :: jtemp96
    integer(8) :: jtemp97
    class(ColorRange), pointer :: jtemp98
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_imageColorRangeResults => j_imageAnalysisResults%jm_getImageColorRangeResults_0()
        jtemp78 = j_imageColorRangeResults%jm_getMatchingPixelsChecked_0()
        call this%f_matchingPixelsJTextField%jm_setText_1(jtemp78%jm_toString_0())
        jtemp79 = j_imageColorRangeResults%jm_getTotalPixelsChecked_0()
        call this%f_totalPixelsJTextField%jm_setText_1(jtemp79%jm_toString_0())
        jtemp80 = j_imageColorRangeResults%jm_getPercent_0()
        call this%f_percentMatchingJTextField%jm_setText_1(jtemp80%jm_toString_0())
        j_imageColorResults => j_imageAnalysisResults%jm_getImageColorResults_0()
        jtemp82 => j_imageColorResults%jm_getColorAverage_0()
        jtemp81 = jtemp82%jm_getAvgRed_0()
        call this%f_avgRedJTextField%jm_setText_1(jtemp81%jm_toString_0())
        jtemp84 => j_imageColorResults%jm_getColorAverage_0()
        jtemp83 = jtemp84%jm_getAvgGreen_0()
        call this%f_avgGreenJTextField%jm_setText_1(jtemp83%jm_toString_0())
        jtemp86 => j_imageColorResults%jm_getColorAverage_0()
        jtemp85 = jtemp86%jm_getAvgBlue_0()
        call this%f_avgBlueJTextField%jm_setText_1(jtemp85%jm_toString_0())
        jtemp88 => j_imageColorResults%jm_getColorRange_0()
        jtemp87 = jtemp88%jm_getMinRed_0()
        call this%f_minRedJTextField%jm_setText_1(jtemp87%jm_toString_0())
        jtemp90 => j_imageColorResults%jm_getColorRange_0()
        jtemp89 = jtemp90%jm_getMinGreen_0()
        call this%f_minGreenJTextField%jm_setText_1(jtemp89%jm_toString_0())
        jtemp92 => j_imageColorResults%jm_getColorRange_0()
        jtemp91 = jtemp92%jm_getMinBlue_0()
        call this%f_minBlueJTextField%jm_setText_1(jtemp91%jm_toString_0())
        jtemp94 => j_imageColorResults%jm_getColorRange_0()
        jtemp93 = jtemp94%jm_getMaxRed_0()
        call this%f_maxRedJTextField%jm_setText_1(jtemp93%jm_toString_0())
        jtemp96 => j_imageColorResults%jm_getColorRange_0()
        jtemp95 = jtemp96%jm_getMaxGreen_0()
        call this%f_maxGreenJTextField%jm_setText_1(jtemp95%jm_toString_0())
        jtemp98 => j_imageColorResults%jm_getColorRange_0()
        jtemp97 = jtemp98%jm_getMaxBlue_0()
        call this%f_maxBlueJTextField%jm_setText_1(jtemp97%jm_toString_0())
  end subroutine
end module ImageAnalysisResultsJPanel_m

