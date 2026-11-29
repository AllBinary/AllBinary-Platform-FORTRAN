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
module RotationSpriteImageJPanel_m
  use JR_m
  use BufferedImage_m
  use RenderedImage_m
  use File_m
  use LogUtil_m
  use StringMaker_m
  use ImageJ2SERotationUtil_m
  use ImageProcessorInput_m
  use ImageProcessorInputCompositeInterface_m
  use ImageStrings_m
  use CommonPhoneStrings_m
  use CommonSeps_m
  use CommonStrings_m
  use ActionEvent_m
  use ActionListener_m
  use Integer_m
  use Short_m
  use Thread_m
  use Graphics_m
  use Thread_m
  implicit none

  type, extends(JPanel) :: RotationSpriteImageJPanel
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(ImageStrings), pointer :: f_imageStrings => null()
    class(ImageProcessorInput), pointer :: f_imageProcessorInput => null()
    class(BufferedImage), pointer :: f_result => null()
    class(JButton), pointer :: f_generateJButton => null()
    class(JLabel), pointer :: f_jLabel1 => null()
    class(JLabel), pointer :: f_jLabel2 => null()
    class(JLabel), pointer :: f_jLabel3 => null()
    class(JPanel), pointer :: f_jPanel1 => null()
    class(JPanel), pointer :: f_jPanel2 => null()
    class(JPanel), pointer :: f_jPanel3 => null()
    class(JComboBox), pointer :: f_totalAngleJComboBox => null()
    class(JComboBox), pointer :: f_totalFramesJComboBox => null()
    class(JCheckBox), pointer :: f_writeOverOriginalJCheckBox => null()
  contains
    procedure :: jm_process_0 => RotationSpriteImageJPanel_jm_process_0
    procedure :: jm_initComponents_0 => RotationSpriteImageJPanel_jm_initComponents_0
    procedure :: jm_generateJButtonActionPerformed_1 => RotationSpriteImageJPanel_jm_generateJButtonActionPerformed_1
    procedure :: jm_totalAngleJComboBoxActionPerformed_1 => RotationSpriteImageJPanel_jm_totalAngleJComboBoxAction_a9bdd8b3
    procedure :: jm_getImageProcessorInput_0 => RotationSpriteImageJPanel_jm_getImageProcessorInput_0
    procedure :: jm_setImageProcessorInput_1 => RotationSpriteImageJPanel_jm_setImageProcessorInput_1
  end type

  ! RotationSpriteImageJPanel used as a ImageProcessorInputCompositeInterface
  type, extends(ImageProcessorInputCompositeInterface) :: RotationSpriteImageJPanel_jas_ImageProcessorInputCompo_99cfd155
    class(RotationSpriteImageJPanel), pointer :: jtarget => null()
  contains
    procedure :: jm_getImageProcessorInput_0 => RotationSpriteImageJPanel_jas_ImageProcessorInputCompo_26317960
    procedure :: jm_setImageProcessorInput_1 => RotationSpriteImageJPanel_jas_ImageProcessorInputCompo_f6442bd5
  end type


contains

  function RotationSpriteImageJPanel_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(RotationSpriteImageJPanel), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (RotationSpriteImageJPanel)
      jresult => object
    class is (RotationSpriteImageJPanel_jas_ImageProcessorInputCompo_99cfd155)
      jresult => object%jtarget
    end select
  end function

  function RotationSpriteImageJPanel_jas_ImageProcessorInputCompo_6ae34da0(object) result(jresult)
    class(RotationSpriteImageJPanel), target :: object
    class(RotationSpriteImageJPanel_jas_ImageProcessorInputCompo_99cfd155), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'RotationSpriteImageJPanel'
    jresult%jtarget => object
  end function

  recursive function RotationSpriteImageJPanel_jas_ImageProcessorInputCompo_26317960(this) result(jresult)
    class(RotationSpriteImageJPanel_jas_ImageProcessorInputCompo_99cfd155), target :: this
    class(ImageProcessorInput), pointer :: jresult
    jresult => this%jtarget%jm_getImageProcessorInput_0()
  end function

  recursive subroutine RotationSpriteImageJPanel_jas_ImageProcessorInputCompo_f6442bd5(this, j_imageProcessorInput)
    class(RotationSpriteImageJPanel_jas_ImageProcessorInputCompo_99cfd155), target :: this
    class(ImageProcessorInput), target, optional :: j_imageProcessorInput
    call this%jtarget%jm_setImageProcessorInput_1(j_imageProcessorInput)
  end subroutine

  recursive function RotationSpriteImageJPanel_jnew_1(j_imageProcessorInput) result(this)
    class(ImageProcessorInput), target, optional :: j_imageProcessorInput
    class(RotationSpriteImageJPanel), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'RotationSpriteImageJPanel'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_imageStrings => ImageStrings_jm_getInstance_0()
    
    
    
    
    
    
    
    
    
    
    
    
        continue ! super()
        call this%jm_initComponents_0()
        this%f_imageProcessorInput => j_imageProcessorInput
  end function

  recursive subroutine RotationSpriteImageJPanel_jm_process_0(this)
    class(RotationSpriteImageJPanel), target :: this
    class(LogUtil), pointer :: j_logUtil
    type(JRef), allocatable :: j_generatedBufferedImageArray(:)
    class(ImageProcessorInput), pointer :: j_imageProcessorInput
    type(JRef), allocatable :: j_bufferedImageArray(:)
    integer(4) :: j_totalFrames
    integer(4) :: j_totalAngle
    class(File), pointer :: j_file
    character(len=:), allocatable :: j_filePath
    integer(4) :: j_extensionIndex
    logical :: j_isWritten
    integer(4) :: j_index
    class(Thread), pointer :: jtemp1
    class(ImageJ2SERotationUtil), pointer :: jtemp2
    class(ImageJ2SERotationUtil), pointer :: jtemp3
    class(JObject), pointer :: jtemp4
    class(StringMaker), pointer :: jtemp5
    class(StringMaker), pointer :: jtemp6
    class(StringMaker), pointer :: jtemp7
    class(StringMaker), pointer :: jtemp8
    class(StringMaker), pointer :: jtemp9
    class(CommonSeps), pointer :: jtemp10
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp1 => Thread_jnew_0()
        call jtemp1%jm_start_0()
  end subroutine

  recursive subroutine RotationSpriteImageJPanel_jm_initComponents_0(this)
    class(RotationSpriteImageJPanel), target :: this
    class(GroupLayout), pointer :: j_jPanel1Layout
    class(GroupLayout), pointer :: j_jPanel2Layout
    class(GroupLayout), pointer :: j_jPanel3Layout
    class(GroupLayout), pointer :: j_layout
    class(JObject), pointer :: jtemp11
    class(JObject), pointer :: jtemp12
    class(CommonPhoneStrings), pointer :: jtemp13
    class(CommonPhoneStrings), pointer :: jtemp14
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
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_jPanel1 => JPanel_jnew_0()
        this%f_jPanel2 => JPanel_jnew_0()
        this%f_totalFramesJComboBox => JComboBox_jnew_0()
        this%f_jLabel1 => JLabel_jnew_0()
        this%f_generateJButton => JButton_jnew_0()
        this%f_totalAngleJComboBox => JComboBox_jnew_0()
        this%f_jLabel3 => JLabel_jnew_0()
        this%f_writeOverOriginalJCheckBox => JCheckBox_jnew_0()
        this%f_jPanel3 => JPanel_jnew_0()
        this%f_jLabel2 => JLabel_jnew_0()
        j_jPanel1Layout => GroupLayout_jnew_1(this%f_jPanel1)
        call this%f_jPanel1%jm_setLayout_1(j_jPanel1Layout)
        associate (jstaticref1 => org_jstatic_jdesktop())
        jtemp11 => j_jPanel1Layout%jm_createParallelGroup_1(jstaticref1%f_layout%f_GroupLayout%f_LEADING)
        end associate
        call j_jPanel1Layout%jm_setHorizontalGroup_1(jtemp11%jm_add_3(0, 436, Short_jstatic_MAX_VALUE()))
        associate (jstaticref2 => org_jstatic_jdesktop())
        jtemp12 => j_jPanel1Layout%jm_createParallelGroup_1(jstaticref2%f_layout%f_GroupLayout%f_LEADING)
        end associate
        call j_jPanel1Layout%jm_setVerticalGroup_1(jtemp12%jm_add_3(0, 227, Short_jstatic_MAX_VALUE()))
        jtemp13 => CommonPhoneStrings_jm_getInstance_0()
        jtemp14 => CommonPhoneStrings_jm_getInstance_0()
        call this%f_totalFramesJComboBox%jm_setModel_1(DefaultComboBoxModel_jnew_1([JString :: JString(jtemp13%f_FOUR), JString(jtemp14%f_NINE), JString('18'), JString('20'), JString('36')]))
        call this%f_jLabel1%jm_setText_1('Total Frames:')
        call this%f_generateJButton%jm_setText_1('Generate')
        call this%f_generateJButton%jm_addActionListener_1(ActionListener_jnew_0())
        call this%f_totalAngleJComboBox%jm_setModel_1(DefaultComboBoxModel_jnew_1([JString :: JString('360'), JString('90')]))
        call this%f_totalAngleJComboBox%jm_addActionListener_1(ActionListener_jnew_0())
        call this%f_jLabel3%jm_setText_1('Total Angle:')
        call this%f_writeOverOriginalJCheckBox%jm_setText_1('Write Over Original')
        j_jPanel2Layout => GroupLayout_jnew_1(this%f_jPanel2)
        call this%f_jPanel2%jm_setLayout_1(j_jPanel2Layout)
        jtemp28 => j_jPanel2Layout%jm_createSequentialGroup_0()
        jtemp27 => jtemp28%jm_add_3(8, 8, 8)
        jtemp26 => jtemp27%jm_add_1(this%f_jLabel1)
        associate (jstaticref3 => org_jstatic_jdesktop())
        jtemp25 => jtemp26%jm_addPreferredGap_1(jstaticref3%f_layout%f_LayoutStyle%f_RELATED)
        end associate
        associate (jstaticref4 => org_jstatic_jdesktop())
        jtemp24 => jtemp25%jm_add_4(this%f_totalFramesJComboBox, jstaticref4%f_layout%f_GroupLayout%f_PREFERRED_SIZE, jstaticref4%f_layout%f_GroupLayout%f_DEFAULT_SIZE, jstaticref4%f_layout%f_GroupLayout%f_PREFERRED_SIZE)
        end associate
        associate (jstaticref5 => org_jstatic_jdesktop())
        jtemp23 => jtemp24%jm_addPreferredGap_1(jstaticref5%f_layout%f_LayoutStyle%f_RELATED)
        end associate
        jtemp22 => jtemp23%jm_add_1(this%f_jLabel3)
        associate (jstaticref6 => org_jstatic_jdesktop())
        jtemp21 => jtemp22%jm_addPreferredGap_1(jstaticref6%f_layout%f_LayoutStyle%f_RELATED)
        end associate
        associate (jstaticref7 => org_jstatic_jdesktop())
        jtemp20 => jtemp21%jm_add_4(this%f_totalAngleJComboBox, jstaticref7%f_layout%f_GroupLayout%f_PREFERRED_SIZE, jstaticref7%f_layout%f_GroupLayout%f_DEFAULT_SIZE, jstaticref7%f_layout%f_GroupLayout%f_PREFERRED_SIZE)
        end associate
        associate (jstaticref8 => org_jstatic_jdesktop())
        jtemp19 => jtemp20%jm_addPreferredGap_1(jstaticref8%f_layout%f_LayoutStyle%f_RELATED)
        end associate
        jtemp18 => jtemp19%jm_add_1(this%f_writeOverOriginalJCheckBox)
        associate (jstaticref9 => org_jstatic_jdesktop())
        jtemp17 => jtemp18%jm_addPreferredGap_1(jstaticref9%f_layout%f_LayoutStyle%f_RELATED)
        end associate
        jtemp16 => jtemp17%jm_add_1(this%f_generateJButton)
        associate (jstaticref10 => org_jstatic_jdesktop())
        jtemp15 => j_jPanel2Layout%jm_createParallelGroup_1(jstaticref10%f_layout%f_GroupLayout%f_LEADING)
        end associate
        associate (jstaticref11 => org_jstatic_jdesktop())
        call j_jPanel2Layout%jm_setHorizontalGroup_1(jtemp15%jm_add_1(jtemp16%jm_addContainerGap_2(jstaticref11%f_layout%f_GroupLayout%f_DEFAULT_SIZE, Short_jstatic_MAX_VALUE())))
        end associate
        associate (jstaticref12 => org_jstatic_jdesktop())
        jtemp35 => j_jPanel2Layout%jm_createParallelGroup_1(jstaticref12%f_layout%f_GroupLayout%f_BASELINE)
        end associate
        jtemp34 => jtemp35%jm_add_1(this%f_jLabel1)
        associate (jstaticref13 => org_jstatic_jdesktop())
        jtemp33 => jtemp34%jm_add_4(this%f_totalFramesJComboBox, jstaticref13%f_layout%f_GroupLayout%f_PREFERRED_SIZE, jstaticref13%f_layout%f_GroupLayout%f_DEFAULT_SIZE, jstaticref13%f_layout%f_GroupLayout%f_PREFERRED_SIZE)
        end associate
        jtemp32 => jtemp33%jm_add_1(this%f_generateJButton)
        associate (jstaticref14 => org_jstatic_jdesktop())
        jtemp31 => jtemp32%jm_add_4(this%f_totalAngleJComboBox, jstaticref14%f_layout%f_GroupLayout%f_PREFERRED_SIZE, jstaticref14%f_layout%f_GroupLayout%f_DEFAULT_SIZE, jstaticref14%f_layout%f_GroupLayout%f_PREFERRED_SIZE)
        end associate
        jtemp30 => jtemp31%jm_add_1(this%f_jLabel3)
        associate (jstaticref15 => org_jstatic_jdesktop())
        jtemp29 => j_jPanel2Layout%jm_createParallelGroup_1(jstaticref15%f_layout%f_GroupLayout%f_LEADING)
        end associate
        call j_jPanel2Layout%jm_setVerticalGroup_1(jtemp29%jm_add_1(jtemp30%jm_add_1(this%f_writeOverOriginalJCheckBox)))
        call this%f_jLabel2%jm_setText_1('Results:')
        j_jPanel3Layout => GroupLayout_jnew_1(this%f_jPanel3)
        call this%f_jPanel3%jm_setLayout_1(j_jPanel3Layout)
        jtemp38 => j_jPanel3Layout%jm_createSequentialGroup_0()
        jtemp37 => jtemp38%jm_add_1(this%f_jLabel2)
        associate (jstaticref16 => org_jstatic_jdesktop())
        jtemp36 => j_jPanel3Layout%jm_createParallelGroup_1(jstaticref16%f_layout%f_GroupLayout%f_LEADING)
        end associate
        call j_jPanel3Layout%jm_setHorizontalGroup_1(jtemp36%jm_add_1(jtemp37%jm_addContainerGap_2(377, Short_jstatic_MAX_VALUE())))
        associate (jstaticref17 => org_jstatic_jdesktop())
        jtemp39 => j_jPanel3Layout%jm_createParallelGroup_1(jstaticref17%f_layout%f_GroupLayout%f_LEADING)
        end associate
        call j_jPanel3Layout%jm_setVerticalGroup_1(jtemp39%jm_add_1(this%f_jLabel2))
        j_layout => GroupLayout_jnew_1(this)
        call this%jm_setLayout_1(j_layout)
        jtemp45 => j_layout%jm_createSequentialGroup_0()
        jtemp44 => jtemp45%jm_addContainerGap_0()
        associate (jstaticref18 => org_jstatic_jdesktop())
        jtemp43 => jtemp44%jm_add_4(this%f_jPanel3, jstaticref18%f_layout%f_GroupLayout%f_DEFAULT_SIZE, jstaticref18%f_layout%f_GroupLayout%f_DEFAULT_SIZE, Short_jstatic_MAX_VALUE())
        end associate
        associate (jstaticref19 => org_jstatic_jdesktop())
        jtemp42 => j_layout%jm_createParallelGroup_1(jstaticref19%f_layout%f_GroupLayout%f_LEADING)
        end associate
        associate (jstaticref20 => org_jstatic_jdesktop())
        jtemp41 => jtemp42%jm_add_5(jstaticref20%f_layout%f_GroupLayout%f_TRAILING, this%f_jPanel2, jstaticref20%f_layout%f_GroupLayout%f_DEFAULT_SIZE, jstaticref20%f_layout%f_GroupLayout%f_DEFAULT_SIZE, Short_jstatic_MAX_VALUE())
        end associate
        jtemp40 => jtemp41%jm_add_1(jtemp43%jm_addContainerGap_0())
        associate (jstaticref21 => org_jstatic_jdesktop())
        call j_layout%jm_setHorizontalGroup_1(jtemp40%jm_add_4(this%f_jPanel1, jstaticref21%f_layout%f_GroupLayout%f_DEFAULT_SIZE, jstaticref21%f_layout%f_GroupLayout%f_DEFAULT_SIZE, Short_jstatic_MAX_VALUE()))
        end associate
        jtemp51 => j_layout%jm_createSequentialGroup_0()
        associate (jstaticref22 => org_jstatic_jdesktop())
        jtemp50 => jtemp51%jm_add_4(this%f_jPanel2, jstaticref22%f_layout%f_GroupLayout%f_PREFERRED_SIZE, jstaticref22%f_layout%f_GroupLayout%f_DEFAULT_SIZE, jstaticref22%f_layout%f_GroupLayout%f_PREFERRED_SIZE)
        end associate
        associate (jstaticref23 => org_jstatic_jdesktop())
        jtemp49 => jtemp50%jm_addPreferredGap_1(jstaticref23%f_layout%f_LayoutStyle%f_UNRELATED)
        end associate
        associate (jstaticref24 => org_jstatic_jdesktop())
        jtemp48 => jtemp49%jm_add_4(this%f_jPanel3, jstaticref24%f_layout%f_GroupLayout%f_PREFERRED_SIZE, jstaticref24%f_layout%f_GroupLayout%f_DEFAULT_SIZE, jstaticref24%f_layout%f_GroupLayout%f_PREFERRED_SIZE)
        end associate
        associate (jstaticref25 => org_jstatic_jdesktop())
        jtemp47 => jtemp48%jm_addPreferredGap_1(jstaticref25%f_layout%f_LayoutStyle%f_RELATED)
        end associate
        associate (jstaticref26 => org_jstatic_jdesktop())
        jtemp46 => j_layout%jm_createParallelGroup_1(jstaticref26%f_layout%f_GroupLayout%f_LEADING)
        end associate
        associate (jstaticref27 => org_jstatic_jdesktop())
        call j_layout%jm_setVerticalGroup_1(jtemp46%jm_add_1(jtemp47%jm_add_4(this%f_jPanel1, jstaticref27%f_layout%f_GroupLayout%f_DEFAULT_SIZE, jstaticref27%f_layout%f_GroupLayout%f_DEFAULT_SIZE, Short_jstatic_MAX_VALUE())))
        end associate
  end subroutine

  recursive subroutine RotationSpriteImageJPanel_jm_generateJButtonActionPerformed_1(this, j_evt)
    class(RotationSpriteImageJPanel), target :: this
    class(ActionEvent), target, optional :: j_evt
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_process_0()
  end subroutine

  recursive subroutine RotationSpriteImageJPanel_jm_totalAngleJComboBoxAction_a9bdd8b3(this, j_evt)
    class(RotationSpriteImageJPanel), target :: this
    class(ActionEvent), target, optional :: j_evt
    continue
  end subroutine

  recursive function RotationSpriteImageJPanel_jm_getImageProcessorInput_0(this) result(jresult)
    class(RotationSpriteImageJPanel), target :: this
    class(ImageProcessorInput), pointer :: jresult
        jresult => this%f_imageProcessorInput
        return
  end function

  recursive subroutine RotationSpriteImageJPanel_jm_setImageProcessorInput_1(this, j_imageProcessorInput)
    class(RotationSpriteImageJPanel), target :: this
    class(ImageProcessorInput), target, optional :: j_imageProcessorInput
        this%f_imageProcessorInput => j_imageProcessorInput
  end subroutine
end module RotationSpriteImageJPanel_m

