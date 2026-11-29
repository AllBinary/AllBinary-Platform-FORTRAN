! 
! AllBinary Open License Version 1 
! Copyright (c) 2022 AllBinary 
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
module ResizeImageJPanel_m
  use JR_m
  use BufferedImage_m
  use Raster_m
  use File_m
  use LogUtil_m
  use FileWrapperUtil_m
  use ImagePersistanceUtil_m
  use ImageProcessorInput_m
  use ImageProcessorInputCompositeInterface_m
  use ImageUtil_m
  use CommonStrings_m
  use Dimension_m
  use ActionEvent_m
  use ActionListener_m
  use System_m
  use Integer_m
  use Short_m
  use Float_m
  use Thread_m
  use Thread_m
  implicit none

  type, extends(JPanel) :: ResizeImageJPanel
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(ImageProcessorInput), pointer :: f_imageProcessorInput => null()
    class(JButton), pointer :: f_aboveJButton => null()
    class(JButton), pointer :: f_adjustFor16AboveJButton => null()
    class(JButton), pointer :: f_adjustFor16BelowJButton => null()
    class(JTextField), pointer :: f_floatPercentJTextField => null()
    class(JComboBox), pointer :: f_jComboBox1 => null()
    class(JLabel), pointer :: f_jLabel1 => null()
    class(JLabel), pointer :: f_jLabel2 => null()
    class(JLabel), pointer :: f_jLabel3 => null()
    class(JTextField), pointer :: f_jTextField1 => null()
    class(JTextField), pointer :: f_jTextField2 => null()
    class(JButton), pointer :: f_updateJButton => null()
  contains
    procedure :: jm_process_0 => ResizeImageJPanel_jm_process_0
    procedure :: jm_update_0 => ResizeImageJPanel_jm_update_0
    procedure :: jm_updateFor16Above_0 => ResizeImageJPanel_jm_updateFor16Above_0
    procedure :: jm_updateFor16Below_0 => ResizeImageJPanel_jm_updateFor16Below_0
    procedure :: jm_getImageProcessorInput_0 => ResizeImageJPanel_jm_getImageProcessorInput_0
    procedure :: jm_setImageProcessorInput_1 => ResizeImageJPanel_jm_setImageProcessorInput_1
    procedure :: jm_initComponents_0 => ResizeImageJPanel_jm_initComponents_0
    procedure :: jm_aboveJButtonActionPerformed_1 => ResizeImageJPanel_jm_aboveJButtonActionPerformed_1
    procedure :: jm_updateJButtonActionPerformed_1 => ResizeImageJPanel_jm_updateJButtonActionPerformed_1
    procedure :: jm_adjustFor16AboveJButtonActionPerformed_1 => ResizeImageJPanel_jm_adjustFor16AboveJButtonActionPerformed_1
    procedure :: jm_adjustFor16BelowJButtonActionPerformed_1 => ResizeImageJPanel_jm_adjustFor16BelowJButtonActionPerformed_1
  end type

  ! ResizeImageJPanel used as a ImageProcessorInputCompositeInterface
  type, extends(ImageProcessorInputCompositeInterface) :: ResizeImageJPanel_jas_ImageProcessorInputCompositeInterface
    class(ResizeImageJPanel), pointer :: jtarget => null()
  contains
    procedure :: jm_getImageProcessorInput_0 => ResizeImageJPanel_jas_ImageProcessorInputCompositeInte_99e4c8af
    procedure :: jm_setImageProcessorInput_1 => ResizeImageJPanel_jas_ImageProcessorInputCompositeInte_69f77b24
  end type


contains

  function ResizeImageJPanel_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ResizeImageJPanel), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ResizeImageJPanel)
      jresult => object
    class is (ResizeImageJPanel_jas_ImageProcessorInputCompositeInterface)
      jresult => object%jtarget
    end select
  end function

  function ResizeImageJPanel_jas_ImageProcessorInputCompositeInte_45254b31(object) result(jresult)
    class(ResizeImageJPanel), target :: object
    class(ResizeImageJPanel_jas_ImageProcessorInputCompositeInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'ResizeImageJPanel'
    jresult%jtarget => object
  end function

  recursive function ResizeImageJPanel_jas_ImageProcessorInputCompositeInte_99e4c8af(this) result(jresult)
    class(ResizeImageJPanel_jas_ImageProcessorInputCompositeInterface), target :: this
    class(ImageProcessorInput), pointer :: jresult
    jresult => this%jtarget%jm_getImageProcessorInput_0()
  end function

  recursive subroutine ResizeImageJPanel_jas_ImageProcessorInputCompositeInte_69f77b24(this, j_imageProcessorInput)
    class(ResizeImageJPanel_jas_ImageProcessorInputCompositeInterface), target :: this
    class(ImageProcessorInput), target, optional :: j_imageProcessorInput
    call this%jtarget%jm_setImageProcessorInput_1(j_imageProcessorInput)
  end subroutine

  recursive function ResizeImageJPanel_jnew_1(j_imageProcessorInput) result(this)
    class(ImageProcessorInput), target, optional :: j_imageProcessorInput
    class(ResizeImageJPanel), pointer :: this
    type(JString), allocatable :: j_numberStringArray(:)
    integer(4) :: j_index
    class(Raster), pointer :: j_araster
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'ResizeImageJPanel'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
    
    
    
    
    
    
    
    
    
    
    
        continue ! super()
        call this%jm_initComponents_0()
        this%f_imageProcessorInput => j_imageProcessorInput
        j_numberStringArray = JR_newStringArray(101)
        j_numberStringArray((0) + 1)%v = JR_intString((-1))
        j_index = 1
        do while ((j_index < 100))
            j_numberStringArray((j_index) + 1)%v = JR_intString(j_index)
            j_index = j_index + 1
        end do
        call this%f_jComboBox1%jm_setModel_1(DefaultComboBoxModel_jnew_1(j_numberStringArray))
        associate (jstaticref1 => this%f_imageProcessorInput%jm_getBufferedImageArray_0())
        j_araster => jstaticref1((0) + 1)%jm_getAlphaRaster_0()
        end associate
        if ((.not. associated(j_araster))) then
            call JR_println('there is no Alpha channel!!!!!!!!!')
        else
            call JR_println('Alpha channel found !')
        end if
  end function

  recursive subroutine ResizeImageJPanel_jm_process_0(this)
    class(ResizeImageJPanel), target :: this
    class(LogUtil), pointer :: j_logUtil
    class(ImageUtil), pointer :: j_imageUtil
    integer(4) :: j_percent
    real(4) :: j_percentAsFloat
    class(ImageProcessorInput), pointer :: j_imageProcessorInput
    type(JRef), allocatable :: j_files(:)
    type(JRef), allocatable :: j_generatedBufferedImageArray(:)
    integer(4) :: j_width
    integer(4) :: j_height
    class(Raster), pointer :: j_araster
    class(ImagePersistanceUtil), pointer :: j_imagePersistanceUtil
    integer(4) :: j_index
    class(Thread), pointer :: jtemp1
    class(JObject), pointer :: jtemp2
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

  recursive subroutine ResizeImageJPanel_jm_update_0(this)
    class(ResizeImageJPanel), target :: this
    class(LogUtil), pointer :: j_logUtil
    class(ImageProcessorInput), pointer :: j_imageProcessorInput
    integer(4) :: j_size
    type(JRef), allocatable :: j_bufferedImageArray(:)
    class(BufferedImage), pointer :: j_bufferedImage
    integer(4) :: j_index
    class(Thread), pointer :: jtemp3
    class(JObject), pointer :: jtemp4
    class(JObject), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp3 => Thread_jnew_0()
        call jtemp3%jm_start_0()
  end subroutine

  recursive subroutine ResizeImageJPanel_jm_updateFor16Above_0(this)
    class(ResizeImageJPanel), target :: this
    class(LogUtil), pointer :: j_logUtil
    class(ImageProcessorInput), pointer :: j_imageProcessorInput
    integer(4) :: j_size
    type(JRef), allocatable :: j_bufferedImageArray(:)
    class(BufferedImage), pointer :: j_bufferedImage
    integer(4) :: j_index
    class(Thread), pointer :: jtemp6
    class(JObject), pointer :: jtemp7
    class(JObject), pointer :: jtemp8
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp6 => Thread_jnew_0()
        call jtemp6%jm_start_0()
  end subroutine

  recursive subroutine ResizeImageJPanel_jm_updateFor16Below_0(this)
    class(ResizeImageJPanel), target :: this
    class(LogUtil), pointer :: j_logUtil
    class(ImageProcessorInput), pointer :: j_imageProcessorInput
    integer(4) :: j_size
    type(JRef), allocatable :: j_bufferedImageArray(:)
    class(BufferedImage), pointer :: j_bufferedImage
    integer(4) :: j_index
    class(Thread), pointer :: jtemp9
    class(JObject), pointer :: jtemp10
    class(JObject), pointer :: jtemp11
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp9 => Thread_jnew_0()
        call jtemp9%jm_start_0()
  end subroutine

  recursive function ResizeImageJPanel_jm_getImageProcessorInput_0(this) result(jresult)
    class(ResizeImageJPanel), target :: this
    class(ImageProcessorInput), pointer :: jresult
        jresult => this%f_imageProcessorInput
        return
  end function

  recursive subroutine ResizeImageJPanel_jm_setImageProcessorInput_1(this, j_imageProcessorInput)
    class(ResizeImageJPanel), target :: this
    class(ImageProcessorInput), target, optional :: j_imageProcessorInput
        this%f_imageProcessorInput => j_imageProcessorInput
  end subroutine

  recursive subroutine ResizeImageJPanel_jm_initComponents_0(this)
    class(ResizeImageJPanel), target :: this
    class(GroupLayout), pointer :: j_layout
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
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_jLabel1 => JLabel_jnew_0()
        this%f_jComboBox1 => JComboBox_jnew_0()
        this%f_aboveJButton => JButton_jnew_0()
        this%f_jTextField1 => JTextField_jnew_0()
        this%f_jLabel2 => JLabel_jnew_0()
        this%f_jLabel3 => JLabel_jnew_0()
        this%f_jTextField2 => JTextField_jnew_0()
        this%f_updateJButton => JButton_jnew_0()
        this%f_floatPercentJTextField => JTextField_jnew_0()
        this%f_adjustFor16AboveJButton => JButton_jnew_0()
        this%f_adjustFor16BelowJButton => JButton_jnew_0()
        call this%f_jLabel1%jm_setText_1('Percent:')
        call this%f_jComboBox1%jm_setModel_1(DefaultComboBoxModel_jnew_1([JString :: JString('Item 1'), JString('Item 2'), JString('Item 3'), JString('Item 4')]))
        call this%f_aboveJButton%jm_setText_1('Process')
        call this%f_aboveJButton%jm_addActionListener_1(ActionListener_jnew_0())
        call this%f_jLabel2%jm_setText_1('Width:')
        call this%f_jLabel3%jm_setText_1('Height:')
        call this%f_updateJButton%jm_setText_1('Update')
        call this%f_updateJButton%jm_addActionListener_1(ActionListener_jnew_0())
        call this%f_floatPercentJTextField%jm_setText_1('-1.000000')
        call this%f_floatPercentJTextField%jm_setMinimumSize_1(Dimension_jnew_2(120, 22))
        call this%f_adjustFor16AboveJButton%jm_setText_1('Adjust for 16 Above')
        call this%f_adjustFor16AboveJButton%jm_addActionListener_1(ActionListener_jnew_0())
        call this%f_adjustFor16BelowJButton%jm_setText_1('Adjust for 16 Below')
        call this%f_adjustFor16BelowJButton%jm_addActionListener_1(ActionListener_jnew_0())
        j_layout => GroupLayout_jnew_1(this)
        call this%jm_setLayout_1(j_layout)
        associate (jstatic_N78320 => GroupLayout_jstatic_Alignment(), jstatic_N78454 => GroupLayout_jstatic_Alignment(), jstatic_N78520 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N78586 => GroupLayout_jstatic_Alignment(), jstatic_N78692 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N78758 => GroupLayout_jstatic_Alignment(), jstatic_N78968 => LayoutStyle_jstatic_ComponentPlacement())
        jtemp23 => j_layout%jm_createParallelGroup_1(jstatic_N78454%f_LEADING)
        jtemp22 => jtemp23%jm_addComponent_1(this%f_jLabel1)
        jtemp21 => jtemp22%jm_addComponent_1(this%f_jLabel2)
        jtemp26 => j_layout%jm_createParallelGroup_2(jstatic_N78586%f_LEADING, .false.)
        jtemp20 => j_layout%jm_createSequentialGroup_0()
        jtemp25 => jtemp26%jm_addComponent_4(this%f_jComboBox1, 0, GroupLayout_jstatic_DEFAULT_SIZE(), Short_jstatic_MAX_VALUE())
        jtemp19 => jtemp20%jm_addContainerGap_0()
        jtemp24 => jtemp25%jm_addComponent_1(this%f_jTextField1)
        jtemp29 => j_layout%jm_createParallelGroup_1(jstatic_N78758%f_LEADING)
        jtemp18 => jtemp19%jm_addGroup_1(jtemp21%jm_addComponent_1(this%f_jLabel3))
        jtemp28 => jtemp29%jm_addComponent_4(this%f_floatPercentJTextField, GroupLayout_jstatic_PREFERRED_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_PREFERRED_SIZE())
        jtemp17 => jtemp18%jm_addPreferredGap_1(jstatic_N78520%f_RELATED)
        jtemp27 => jtemp28%jm_addComponent_1(this%f_adjustFor16AboveJButton)
        jtemp16 => jtemp17%jm_addGroup_1(jtemp24%jm_addComponent_1(this%f_jTextField2))
        jtemp33 => j_layout%jm_createSequentialGroup_0()
        jtemp15 => jtemp16%jm_addPreferredGap_1(jstatic_N78692%f_UNRELATED)
        jtemp32 => jtemp33%jm_addComponent_1(this%f_updateJButton)
        jtemp14 => jtemp15%jm_addGroup_1(jtemp27%jm_addComponent_1(this%f_adjustFor16BelowJButton))
        jtemp31 => jtemp32%jm_addPreferredGap_1(jstatic_N78968%f_RELATED)
        jtemp30 => jtemp31%jm_addComponent_1(this%f_aboveJButton)
        jtemp13 => j_layout%jm_createParallelGroup_1(jstatic_N78320%f_LEADING)
        jtemp12 => jtemp13%jm_addGroup_1(jtemp14%jm_addContainerGap_2(GroupLayout_jstatic_DEFAULT_SIZE(), Short_jstatic_MAX_VALUE()))
        call j_layout%jm_setHorizontalGroup_1(jtemp12%jm_addGroup_1(jtemp30%jm_addGap_3(0, 250, Short_jstatic_MAX_VALUE())))
        end associate
        associate (jstatic_N79083 => GroupLayout_jstatic_Alignment(), jstatic_N79231 => GroupLayout_jstatic_Alignment(), jstatic_N79393 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N79459 => GroupLayout_jstatic_Alignment(), jstatic_N79573 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N79639 => GroupLayout_jstatic_Alignment(), jstatic_N79800 => GroupLayout_jstatic_Alignment())
        jtemp46 => j_layout%jm_createParallelGroup_1(jstatic_N79231%f_BASELINE)
        jtemp45 => jtemp46%jm_addComponent_1(this%f_jLabel1)
        jtemp44 => jtemp45%jm_addComponent_4(this%f_jComboBox1, GroupLayout_jstatic_PREFERRED_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_PREFERRED_SIZE())
        jtemp49 => j_layout%jm_createParallelGroup_1(jstatic_N79459%f_BASELINE)
        jtemp43 => j_layout%jm_createSequentialGroup_0()
        jtemp48 => jtemp49%jm_addComponent_4(this%f_jTextField1, GroupLayout_jstatic_PREFERRED_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_PREFERRED_SIZE())
        jtemp42 => jtemp43%jm_addContainerGap_0()
        jtemp47 => jtemp48%jm_addComponent_1(this%f_jLabel2)
        jtemp52 => j_layout%jm_createParallelGroup_1(jstatic_N79639%f_BASELINE)
        jtemp41 => jtemp42%jm_addGroup_1(jtemp44%jm_addComponent_4(this%f_floatPercentJTextField, GroupLayout_jstatic_PREFERRED_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_PREFERRED_SIZE()))
        jtemp51 => jtemp52%jm_addComponent_1(this%f_jLabel3)
        jtemp40 => jtemp41%jm_addPreferredGap_1(jstatic_N79393%f_RELATED)
        jtemp50 => jtemp51%jm_addComponent_4(this%f_jTextField2, GroupLayout_jstatic_PREFERRED_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_PREFERRED_SIZE())
        jtemp39 => jtemp40%jm_addGroup_1(jtemp47%jm_addComponent_1(this%f_adjustFor16AboveJButton))
        jtemp54 => j_layout%jm_createParallelGroup_1(jstatic_N79800%f_BASELINE)
        jtemp38 => jtemp39%jm_addPreferredGap_1(jstatic_N79573%f_RELATED)
        jtemp53 => jtemp54%jm_addComponent_1(this%f_aboveJButton)
        jtemp37 => jtemp38%jm_addGroup_1(jtemp50%jm_addComponent_1(this%f_adjustFor16BelowJButton))
        jtemp36 => jtemp37%jm_addGap_3(18, 18, 18)
        jtemp35 => jtemp36%jm_addGroup_1(jtemp53%jm_addComponent_1(this%f_updateJButton))
        jtemp34 => j_layout%jm_createParallelGroup_1(jstatic_N79083%f_LEADING)
        call j_layout%jm_setVerticalGroup_1(jtemp34%jm_addGroup_1(jtemp35%jm_addContainerGap_2(175, Short_jstatic_MAX_VALUE())))
        end associate
  end subroutine

  recursive subroutine ResizeImageJPanel_jm_aboveJButtonActionPerformed_1(this, j_evt)
    class(ResizeImageJPanel), target :: this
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

  recursive subroutine ResizeImageJPanel_jm_updateJButtonActionPerformed_1(this, j_evt)
    class(ResizeImageJPanel), target :: this
    class(ActionEvent), target, optional :: j_evt
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_update_0()
  end subroutine

  recursive subroutine ResizeImageJPanel_jm_adjustFor16AboveJButtonActionPerformed_1(this, j_evt)
    class(ResizeImageJPanel), target :: this
    class(ActionEvent), target, optional :: j_evt
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_updateFor16Above_0()
  end subroutine

  recursive subroutine ResizeImageJPanel_jm_adjustFor16BelowJButtonActionPerformed_1(this, j_evt)
    class(ResizeImageJPanel), target :: this
    class(ActionEvent), target, optional :: j_evt
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_updateFor16Below_0()
  end subroutine
end module ResizeImageJPanel_m

