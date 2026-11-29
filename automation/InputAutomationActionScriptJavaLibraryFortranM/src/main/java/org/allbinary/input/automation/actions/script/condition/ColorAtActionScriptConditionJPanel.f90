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
! package org.allbinary.input.automation.actions.script.condition
module ColorAtActionScriptConditionJPanel_m
  use JR_m
  use LogUtil_m
  use StringValidationUtil_m
  use ColorRangeInterface_m
  use CommonStrings_m
  use Dimension_m
  use ActionEvent_m
  use ActionListener_m
  use Integer_m
  use Short_m
  use ColorAtActionScriptConditionInterface_m
  use Point_m
  use Integer_m
  implicit none

  type, extends(JPanel) :: ColorAtActionScriptConditionJPanel
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(ColorAtActionScriptConditionInterface), pointer :: f_colorAtActionScriptConditionInterface => null()
    class(JLabel), pointer :: f_blueJLabel => null()
    class(JButton), pointer :: f_colorAtActionJButton => null()
    class(JDialog), pointer :: f_colorAtActionJDialog => null()
    class(JTextField), pointer :: f_colorAtXJTextField => null()
    class(JTextField), pointer :: f_colorAtYJTextField => null()
    class(JLabel), pointer :: f_colorRangeJLabel => null()
    class(JLabel), pointer :: f_greenJLabel => null()
    class(JLabel), pointer :: f_jLabel1 => null()
    class(JLabel), pointer :: f_locationJLabel => null()
    class(JTextField), pointer :: f_maxBlueJTextField => null()
    class(JTextField), pointer :: f_maxGreenJTextField => null()
    class(JLabel), pointer :: f_maxJLabel => null()
    class(JTextField), pointer :: f_maxRedJTextField => null()
    class(JTextField), pointer :: f_minBlueJTextField => null()
    class(JTextField), pointer :: f_minGreenJTextField => null()
    class(JLabel), pointer :: f_minJLabel => null()
    class(JTextField), pointer :: f_minRedJTextField => null()
    class(JButton), pointer :: f_okJButton => null()
    class(JLabel), pointer :: f_redJLabel => null()
    class(JLabel), pointer :: f_titleJLabel => null()
    class(JLabel), pointer :: f_xJLabel => null()
    class(JLabel), pointer :: f_yJLabel => null()
  contains
    procedure :: jm_set_0 => ColorAtActionScriptConditionJPanel_jm_set_0
    procedure :: jm_update_0 => ColorAtActionScriptConditionJPanel_jm_update_0
    procedure :: jm_getColorAtXJTextField_0 => ColorAtActionScriptConditionJPanel_jm_getColorAtXJTextField_0
    procedure :: jm_setColorAtXJTextField_1 => ColorAtActionScriptConditionJPanel_jm_setColorAtXJTextField_1
    procedure :: jm_getColorAtYJTextField_0 => ColorAtActionScriptConditionJPanel_jm_getColorAtYJTextField_0
    procedure :: jm_setColorAtYJTextField_1 => ColorAtActionScriptConditionJPanel_jm_setColorAtYJTextField_1
    procedure :: jm_getMaxBlueJTextField_0 => ColorAtActionScriptConditionJPanel_jm_getMaxBlueJTextField_0
    procedure :: jm_setMaxBlueJTextField_1 => ColorAtActionScriptConditionJPanel_jm_setMaxBlueJTextField_1
    procedure :: jm_getMaxGreenJTextField_0 => ColorAtActionScriptConditionJPanel_jm_getMaxGreenJTextField_0
    procedure :: jm_setMaxGreenJTextField_1 => ColorAtActionScriptConditionJPanel_jm_setMaxGreenJTextField_1
    procedure :: jm_getMaxRedJTextField_0 => ColorAtActionScriptConditionJPanel_jm_getMaxRedJTextField_0
    procedure :: jm_setMaxRedJTextField_1 => ColorAtActionScriptConditionJPanel_jm_setMaxRedJTextField_1
    procedure :: jm_getMinBlueJTextField_0 => ColorAtActionScriptConditionJPanel_jm_getMinBlueJTextField_0
    procedure :: jm_setMinBlueJTextField_1 => ColorAtActionScriptConditionJPanel_jm_setMinBlueJTextField_1
    procedure :: jm_getMinGreenJTextField_0 => ColorAtActionScriptConditionJPanel_jm_getMinGreenJTextField_0
    procedure :: jm_setMinGreenJTextField_1 => ColorAtActionScriptConditionJPanel_jm_setMinGreenJTextField_1
    procedure :: jm_getMinRedJTextField_0 => ColorAtActionScriptConditionJPanel_jm_getMinRedJTextField_0
    procedure :: jm_setMinRedJTextField_1 => ColorAtActionScriptConditionJPanel_jm_setMinRedJTextField_1
    procedure :: jm_getYJLabel_0 => ColorAtActionScriptConditionJPanel_jm_getYJLabel_0
    procedure :: jm_setYJLabel_1 => ColorAtActionScriptConditionJPanel_jm_setYJLabel_1
    procedure :: jm_getColorAtActionJDialog_0 => ColorAtActionScriptConditionJPanel_jm_getColorAtActionJDialog_0
    procedure :: jm_setColorAtActionJDialog_1 => ColorAtActionScriptConditionJPanel_jm_setColorAtActionJDialog_1
    procedure :: jm_initComponents_0 => ColorAtActionScriptConditionJPanel_jm_initComponents_0
    procedure :: jm_okJButtonActionPerformed_1 => ColorAtActionScriptConditionJPanel_jm_okJButtonActionP_7ad62397
    procedure :: jm_colorAtActionJButtonActionPerformed_1 => ColorAtActionScriptConditionJPanel_jm_colorAtActionJBu_7cd76571
  end type


contains

  function ColorAtActionScriptConditionJPanel_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ColorAtActionScriptConditionJPanel), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ColorAtActionScriptConditionJPanel)
      jresult => object
    end select
  end function

  recursive function ColorAtActionScriptConditionJPanel_jnew_1(j_colorAtActionScriptConditionInterface) result(this)
    class(ColorAtActionScriptConditionInterface), target, optional :: j_colorAtActionScriptConditionInterface
    class(ColorAtActionScriptConditionJPanel), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'ColorAtActionScriptConditionJPanel'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
        call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, this%f_commonStrings%f_CONSTRUCTOR)
        call this%jm_initComponents_0()
        this%f_colorAtActionScriptConditionInterface => j_colorAtActionScriptConditionInterface
        call this%jm_set_0()
  end function

  recursive subroutine ColorAtActionScriptConditionJPanel_jm_set_0(this)
    class(ColorAtActionScriptConditionJPanel), target :: this
    class(ColorRangeInterface), pointer :: j_colorRangeInterface
    class(JTextField), pointer :: jtemp1
    class(JTextField), pointer :: jtemp2
    class(JTextField), pointer :: jtemp3
    class(JTextField), pointer :: jtemp4
    class(JTextField), pointer :: jtemp5
    class(JTextField), pointer :: jtemp6
    class(JTextField), pointer :: jtemp7
    class(Point), pointer :: jtemp8
    class(JTextField), pointer :: jtemp9
    class(Point), pointer :: jtemp10
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_colorRangeInterface => this%f_colorAtActionScriptConditionInterface%jm_getColorRangeInterface_0()
        jtemp1 => this%jm_getMinRedJTextField_0()
        call jtemp1%jm_setText_1(JR_intString(j_colorRangeInterface%jm_getMinRed_0()))
        jtemp2 => this%jm_getMaxRedJTextField_0()
        call jtemp2%jm_setText_1(JR_intString(j_colorRangeInterface%jm_getMaxRed_0()))
        jtemp3 => this%jm_getMinGreenJTextField_0()
        call jtemp3%jm_setText_1(JR_intString(j_colorRangeInterface%jm_getMinGreen_0()))
        jtemp4 => this%jm_getMaxGreenJTextField_0()
        call jtemp4%jm_setText_1(JR_intString(j_colorRangeInterface%jm_getMaxGreen_0()))
        jtemp5 => this%jm_getMinBlueJTextField_0()
        call jtemp5%jm_setText_1(JR_intString(j_colorRangeInterface%jm_getMinBlue_0()))
        jtemp6 => this%jm_getMaxBlueJTextField_0()
        call jtemp6%jm_setText_1(JR_intString(j_colorRangeInterface%jm_getMaxBlue_0()))
        jtemp8 => this%f_colorAtActionScriptConditionInterface%jm_getPoint_0()
        jtemp7 => this%jm_getColorAtXJTextField_0()
        call jtemp7%jm_setText_1(JR_intString(jtemp8%f_x))
        jtemp10 => this%f_colorAtActionScriptConditionInterface%jm_getPoint_0()
        jtemp9 => this%jm_getColorAtYJTextField_0()
        call jtemp9%jm_setText_1(JR_intString(jtemp10%f_y))
        call this%f_colorAtActionScriptConditionInterface%jm_log_0()
  end subroutine

  recursive subroutine ColorAtActionScriptConditionJPanel_jm_update_0(this)
    class(ColorAtActionScriptConditionJPanel), target :: this
    class(ColorRangeInterface), pointer :: j_colorRangeInterface
    character(len=:), allocatable :: j_xString
    character(len=:), allocatable :: j_yString
    integer(4) :: jtemp11
    class(JTextField), pointer :: jtemp12
    integer(4) :: jtemp13
    class(JTextField), pointer :: jtemp14
    integer(4) :: jtemp15
    class(JTextField), pointer :: jtemp16
    integer(4) :: jtemp17
    class(JTextField), pointer :: jtemp18
    integer(4) :: jtemp19
    class(JTextField), pointer :: jtemp20
    integer(4) :: jtemp21
    class(JTextField), pointer :: jtemp22
    class(JTextField), pointer :: jtemp23
    class(StringValidationUtil), pointer :: jtemp24
    class(StringValidationUtil), pointer :: jtemp25
    class(Point), pointer :: jtemp26
    class(JTextField), pointer :: jtemp27
    class(StringValidationUtil), pointer :: jtemp28
    class(StringValidationUtil), pointer :: jtemp29
    class(Point), pointer :: jtemp30
    logical :: jsc_N69854
    logical :: jsc_N70054
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_colorRangeInterface => this%f_colorAtActionScriptConditionInterface%jm_getColorRangeInterface_0()
        jtemp12 => this%jm_getMinRedJTextField_0()
        jtemp11 = jtemp12%jm_getText_0()
        call j_colorRangeInterface%jm_setMinRed_1(int(jtemp11, 4))
        jtemp14 => this%jm_getMaxRedJTextField_0()
        jtemp13 = jtemp14%jm_getText_0()
        call j_colorRangeInterface%jm_setMaxRed_1(int(jtemp13, 4))
        jtemp16 => this%jm_getMinGreenJTextField_0()
        jtemp15 = jtemp16%jm_getText_0()
        call j_colorRangeInterface%jm_setMinGreen_1(int(jtemp15, 4))
        jtemp18 => this%jm_getMaxGreenJTextField_0()
        jtemp17 = jtemp18%jm_getText_0()
        call j_colorRangeInterface%jm_setMaxGreen_1(int(jtemp17, 4))
        jtemp20 => this%jm_getMinBlueJTextField_0()
        jtemp19 = jtemp20%jm_getText_0()
        call j_colorRangeInterface%jm_setMinBlue_1(int(jtemp19, 4))
        jtemp22 => this%jm_getMaxBlueJTextField_0()
        jtemp21 = jtemp22%jm_getText_0()
        call j_colorRangeInterface%jm_setMaxBlue_1(int(jtemp21, 4))
        jtemp23 => this%jm_getColorAtXJTextField_0()
        j_xString = jtemp23%jm_getText_0()
        jtemp24 => StringValidationUtil_jm_getInstance_0()
        jsc_N69854 = (.not. jtemp24%jm_isEmpty_1(j_xString))
        if (jsc_N69854) then
            jtemp25 => StringValidationUtil_jm_getInstance_0()
            jsc_N69854 = jtemp25%jm_isNumber_1(j_xString)
        end if
        if (jsc_N69854) then
            jtemp26 => this%f_colorAtActionScriptConditionInterface%jm_getPoint_0()
            jtemp26%f_x = Integer_jm_parseInt_1(j_xString)
        end if
        jtemp27 => this%jm_getColorAtYJTextField_0()
        j_yString = jtemp27%jm_getText_0()
        jtemp28 => StringValidationUtil_jm_getInstance_0()
        jsc_N70054 = (.not. jtemp28%jm_isEmpty_1(j_yString))
        if (jsc_N70054) then
            jtemp29 => StringValidationUtil_jm_getInstance_0()
            jsc_N70054 = jtemp29%jm_isNumber_1(j_yString)
        end if
        if (jsc_N70054) then
            jtemp30 => this%f_colorAtActionScriptConditionInterface%jm_getPoint_0()
            jtemp30%f_y = Integer_jm_parseInt_1(j_xString)
        end if
        call this%f_colorAtActionScriptConditionInterface%jm_log_0()
  end subroutine

  recursive function ColorAtActionScriptConditionJPanel_jm_getColorAtXJTextField_0(this) result(jresult)
    class(ColorAtActionScriptConditionJPanel), target :: this
    class(JTextField), pointer :: jresult
        jresult => this%f_colorAtXJTextField
        return
  end function

  recursive subroutine ColorAtActionScriptConditionJPanel_jm_setColorAtXJTextField_1(this, j_colorAtXJTextField)
    class(ColorAtActionScriptConditionJPanel), target :: this
    class(JTextField), target, optional :: j_colorAtXJTextField
        this%f_colorAtXJTextField => j_colorAtXJTextField
  end subroutine

  recursive function ColorAtActionScriptConditionJPanel_jm_getColorAtYJTextField_0(this) result(jresult)
    class(ColorAtActionScriptConditionJPanel), target :: this
    class(JTextField), pointer :: jresult
        jresult => this%f_colorAtYJTextField
        return
  end function

  recursive subroutine ColorAtActionScriptConditionJPanel_jm_setColorAtYJTextField_1(this, j_colorAtYJTextField)
    class(ColorAtActionScriptConditionJPanel), target :: this
    class(JTextField), target, optional :: j_colorAtYJTextField
        this%f_colorAtYJTextField => j_colorAtYJTextField
  end subroutine

  recursive function ColorAtActionScriptConditionJPanel_jm_getMaxBlueJTextField_0(this) result(jresult)
    class(ColorAtActionScriptConditionJPanel), target :: this
    class(JTextField), pointer :: jresult
        jresult => this%f_maxBlueJTextField
        return
  end function

  recursive subroutine ColorAtActionScriptConditionJPanel_jm_setMaxBlueJTextField_1(this, j_maxBlueJTextField)
    class(ColorAtActionScriptConditionJPanel), target :: this
    class(JTextField), target, optional :: j_maxBlueJTextField
        this%f_maxBlueJTextField => j_maxBlueJTextField
  end subroutine

  recursive function ColorAtActionScriptConditionJPanel_jm_getMaxGreenJTextField_0(this) result(jresult)
    class(ColorAtActionScriptConditionJPanel), target :: this
    class(JTextField), pointer :: jresult
        jresult => this%f_maxGreenJTextField
        return
  end function

  recursive subroutine ColorAtActionScriptConditionJPanel_jm_setMaxGreenJTextField_1(this, j_maxGreenJTextField)
    class(ColorAtActionScriptConditionJPanel), target :: this
    class(JTextField), target, optional :: j_maxGreenJTextField
        this%f_maxGreenJTextField => j_maxGreenJTextField
  end subroutine

  recursive function ColorAtActionScriptConditionJPanel_jm_getMaxRedJTextField_0(this) result(jresult)
    class(ColorAtActionScriptConditionJPanel), target :: this
    class(JTextField), pointer :: jresult
        jresult => this%f_maxRedJTextField
        return
  end function

  recursive subroutine ColorAtActionScriptConditionJPanel_jm_setMaxRedJTextField_1(this, j_maxRedJTextField)
    class(ColorAtActionScriptConditionJPanel), target :: this
    class(JTextField), target, optional :: j_maxRedJTextField
        this%f_maxRedJTextField => j_maxRedJTextField
  end subroutine

  recursive function ColorAtActionScriptConditionJPanel_jm_getMinBlueJTextField_0(this) result(jresult)
    class(ColorAtActionScriptConditionJPanel), target :: this
    class(JTextField), pointer :: jresult
        jresult => this%f_minBlueJTextField
        return
  end function

  recursive subroutine ColorAtActionScriptConditionJPanel_jm_setMinBlueJTextField_1(this, j_minBlueJTextField)
    class(ColorAtActionScriptConditionJPanel), target :: this
    class(JTextField), target, optional :: j_minBlueJTextField
        this%f_minBlueJTextField => j_minBlueJTextField
  end subroutine

  recursive function ColorAtActionScriptConditionJPanel_jm_getMinGreenJTextField_0(this) result(jresult)
    class(ColorAtActionScriptConditionJPanel), target :: this
    class(JTextField), pointer :: jresult
        jresult => this%f_minGreenJTextField
        return
  end function

  recursive subroutine ColorAtActionScriptConditionJPanel_jm_setMinGreenJTextField_1(this, j_minGreenJTextField)
    class(ColorAtActionScriptConditionJPanel), target :: this
    class(JTextField), target, optional :: j_minGreenJTextField
        this%f_minGreenJTextField => j_minGreenJTextField
  end subroutine

  recursive function ColorAtActionScriptConditionJPanel_jm_getMinRedJTextField_0(this) result(jresult)
    class(ColorAtActionScriptConditionJPanel), target :: this
    class(JTextField), pointer :: jresult
        jresult => this%f_minRedJTextField
        return
  end function

  recursive subroutine ColorAtActionScriptConditionJPanel_jm_setMinRedJTextField_1(this, j_minRedJTextField)
    class(ColorAtActionScriptConditionJPanel), target :: this
    class(JTextField), target, optional :: j_minRedJTextField
        this%f_minRedJTextField => j_minRedJTextField
  end subroutine

  recursive function ColorAtActionScriptConditionJPanel_jm_getYJLabel_0(this) result(jresult)
    class(ColorAtActionScriptConditionJPanel), target :: this
    class(JLabel), pointer :: jresult
        jresult => this%f_yJLabel
        return
  end function

  recursive subroutine ColorAtActionScriptConditionJPanel_jm_setYJLabel_1(this, j_yJLabel)
    class(ColorAtActionScriptConditionJPanel), target :: this
    class(JLabel), target, optional :: j_yJLabel
        this%f_yJLabel => j_yJLabel
  end subroutine

  recursive function ColorAtActionScriptConditionJPanel_jm_getColorAtActionJDialog_0(this) result(jresult)
    class(ColorAtActionScriptConditionJPanel), target :: this
    class(JDialog), pointer :: jresult
        jresult => this%f_colorAtActionJDialog
        return
  end function

  recursive subroutine ColorAtActionScriptConditionJPanel_jm_setColorAtActionJDialog_1(this, j_colorAtActionJDialog)
    class(ColorAtActionScriptConditionJPanel), target :: this
    class(JDialog), target, optional :: j_colorAtActionJDialog
        this%f_colorAtActionJDialog => j_colorAtActionJDialog
  end subroutine

  recursive subroutine ColorAtActionScriptConditionJPanel_jm_initComponents_0(this)
    class(ColorAtActionScriptConditionJPanel), target :: this
    class(GroupLayout), pointer :: j_colorAtActionJDialogLayout
    class(GroupLayout), pointer :: j_layout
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
    class(JObject), pointer :: jtemp78
    class(JObject), pointer :: jtemp79
    class(JObject), pointer :: jtemp80
    class(JObject), pointer :: jtemp81
    class(JObject), pointer :: jtemp82
    class(JObject), pointer :: jtemp83
    class(JObject), pointer :: jtemp84
    class(JObject), pointer :: jtemp85
    class(JObject), pointer :: jtemp86
    class(JObject), pointer :: jtemp87
    class(JObject), pointer :: jtemp88
    class(JObject), pointer :: jtemp89
    class(JObject), pointer :: jtemp90
    class(JObject), pointer :: jtemp91
    class(JObject), pointer :: jtemp92
    class(JObject), pointer :: jtemp93
    class(JObject), pointer :: jtemp94
    class(JObject), pointer :: jtemp95
    class(JObject), pointer :: jtemp96
    class(JObject), pointer :: jtemp97
    class(JObject), pointer :: jtemp98
    class(JObject), pointer :: jtemp99
    class(JObject), pointer :: jtemp100
    class(JObject), pointer :: jtemp101
    class(JObject), pointer :: jtemp102
    class(JObject), pointer :: jtemp103
    class(JObject), pointer :: jtemp104
    class(JObject), pointer :: jtemp105
    class(JObject), pointer :: jtemp106
    class(JObject), pointer :: jtemp107
    class(JObject), pointer :: jtemp108
    class(JObject), pointer :: jtemp109
    class(JObject), pointer :: jtemp110
    class(JObject), pointer :: jtemp111
    class(JObject), pointer :: jtemp112
    class(JObject), pointer :: jtemp113
    class(JObject), pointer :: jtemp114
    class(JObject), pointer :: jtemp115
    class(JObject), pointer :: jtemp116
    class(JObject), pointer :: jtemp117
    class(JObject), pointer :: jtemp118
    class(JObject), pointer :: jtemp119
    class(JObject), pointer :: jtemp120
    class(JObject), pointer :: jtemp121
    class(JObject), pointer :: jtemp122
    class(JObject), pointer :: jtemp123
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_colorAtActionJDialog => JDialog_jnew_0()
        this%f_titleJLabel => JLabel_jnew_0()
        this%f_locationJLabel => JLabel_jnew_0()
        this%f_colorAtXJTextField => JTextField_jnew_0()
        this%f_xJLabel => JLabel_jnew_0()
        this%f_yJLabel => JLabel_jnew_0()
        this%f_colorAtYJTextField => JTextField_jnew_0()
        this%f_colorRangeJLabel => JLabel_jnew_0()
        this%f_redJLabel => JLabel_jnew_0()
        this%f_minJLabel => JLabel_jnew_0()
        this%f_maxJLabel => JLabel_jnew_0()
        this%f_greenJLabel => JLabel_jnew_0()
        this%f_blueJLabel => JLabel_jnew_0()
        this%f_minRedJTextField => JTextField_jnew_0()
        this%f_maxRedJTextField => JTextField_jnew_0()
        this%f_maxGreenJTextField => JTextField_jnew_0()
        this%f_minBlueJTextField => JTextField_jnew_0()
        this%f_maxBlueJTextField => JTextField_jnew_0()
        this%f_okJButton => JButton_jnew_0()
        this%f_minGreenJTextField => JTextField_jnew_0()
        this%f_colorAtActionJButton => JButton_jnew_0()
        this%f_jLabel1 => JLabel_jnew_0()
        call this%f_colorAtActionJDialog%jm_setMinimumSize_1(Dimension_jnew_2(350, 250))
        call this%f_titleJLabel%jm_setText_1('              Color At Action Options            ')
        call this%f_locationJLabel%jm_setText_1('Location:')
        call this%f_xJLabel%jm_setText_1('X:')
        call this%f_yJLabel%jm_setText_1('Y:')
        call this%f_colorRangeJLabel%jm_setText_1('Color Range')
        call this%f_redJLabel%jm_setText_1('Red:')
        call this%f_minJLabel%jm_setText_1('Minimum')
        call this%f_maxJLabel%jm_setText_1('Maximum')
        call this%f_greenJLabel%jm_setText_1('Green:')
        call this%f_blueJLabel%jm_setText_1('Blue:')
        call this%f_okJButton%jm_setText_1('OK')
        call this%f_okJButton%jm_addActionListener_1(ActionListener_jnew_0())
        j_colorAtActionJDialogLayout => GroupLayout_jnew_1(this%f_colorAtActionJDialog%jm_getContentPane_0())
        jtemp31 => this%f_colorAtActionJDialog%jm_getContentPane_0()
        call jtemp31%jm_setLayout_1(j_colorAtActionJDialogLayout)
        associate (jstatic_N72779 => GroupLayout_jstatic_Alignment(), jstatic_N72871 => GroupLayout_jstatic_Alignment(), jstatic_N72990 => GroupLayout_jstatic_Alignment(), jstatic_N73100 => GroupLayout_jstatic_Alignment(), jstatic_N73209 => GroupLayout_jstatic_Alignment(), jstatic_N73305 => GroupLayout_jstatic_Alignment(), jstatic_N73387 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N73531 => GroupLayout_jstatic_Alignment(), jstatic_N73663 => GroupLayout_jstatic_Alignment(), jstatic_N73939 => GroupLayout_jstatic_Alignment(), jstatic_N73975 => GroupLayout_jstatic_Alignment(), jstatic_N74051 => GroupLayout_jstatic_Alignment(), jstatic_N74161 => GroupLayout_jstatic_Alignment(), jstatic_N74201 => GroupLayout_jstatic_Alignment(), jstatic_N74237 => GroupLayout_jstatic_Alignment(), jstatic_N74309 => GroupLayout_jstatic_Alignment(), jstatic_N74385 => GroupLayout_jstatic_Alignment(), jstatic_N74469 => GroupLayout_jstatic_Alignment())
        jtemp55 => j_colorAtActionJDialogLayout%jm_createParallelGroup_1(jstatic_N73209%f_LEADING)
        jtemp54 => jtemp55%jm_addComponent_1(this%f_blueJLabel)
        jtemp53 => jtemp54%jm_addComponent_1(this%f_greenJLabel)
        jtemp52 => jtemp53%jm_addComponent_1(this%f_redJLabel)
        jtemp59 => j_colorAtActionJDialogLayout%jm_createSequentialGroup_0()
        jtemp51 => j_colorAtActionJDialogLayout%jm_createSequentialGroup_0()
        jtemp58 => jtemp59%jm_addComponent_1(this%f_locationJLabel)
        jtemp50 => jtemp51%jm_addGroup_1(jtemp52%jm_addComponent_1(this%f_colorRangeJLabel))
        jtemp57 => jtemp58%jm_addPreferredGap_3(jstatic_N73387%f_RELATED, GroupLayout_jstatic_DEFAULT_SIZE(), Short_jstatic_MAX_VALUE())
        jtemp64 => j_colorAtActionJDialogLayout%jm_createParallelGroup_1(jstatic_N73531%f_LEADING)
        jtemp56 => jtemp57%jm_addComponent_1(this%f_xJLabel)
        jtemp63 => jtemp64%jm_addComponent_4(this%f_minBlueJTextField, GroupLayout_jstatic_DEFAULT_SIZE(), 40, Short_jstatic_MAX_VALUE())
        jtemp49 => j_colorAtActionJDialogLayout%jm_createParallelGroup_2(jstatic_N73100%f_LEADING, .false.)
        jtemp62 => jtemp63%jm_addComponent_4(this%f_minGreenJTextField, GroupLayout_jstatic_DEFAULT_SIZE(), 40, Short_jstatic_MAX_VALUE())
        jtemp48 => jtemp49%jm_addGroup_1(jtemp50%jm_addGap_3(29, 29, 29))
        jtemp61 => jtemp62%jm_addComponent_5(this%f_minJLabel, jstatic_N73663%f_TRAILING, GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), Short_jstatic_MAX_VALUE())
        jtemp60 => jtemp61%jm_addComponent_4(this%f_minRedJTextField, GroupLayout_jstatic_DEFAULT_SIZE(), 40, Short_jstatic_MAX_VALUE())
        jtemp47 => j_colorAtActionJDialogLayout%jm_createSequentialGroup_0()
        jtemp46 => jtemp47%jm_addGroup_1(jtemp48%jm_addGroup_2(jstatic_N73305%f_TRAILING, jtemp56%jm_addGap_3(18, 18, 18)))
        jtemp72 => j_colorAtActionJDialogLayout%jm_createParallelGroup_2(jstatic_N74161%f_LEADING, .false.)
        jtemp45 => jtemp46%jm_addGroup_1(jtemp60%jm_addComponent_4(this%f_colorAtXJTextField, GroupLayout_jstatic_DEFAULT_SIZE(), 40, Short_jstatic_MAX_VALUE()))
        jtemp71 => jtemp72%jm_addComponent_2(this%f_maxBlueJTextField, jstatic_N74201%f_TRAILING)
        jtemp44 => j_colorAtActionJDialogLayout%jm_createParallelGroup_1(jstatic_N72990%f_TRAILING)
        jtemp70 => jtemp71%jm_addComponent_5(this%f_maxRedJTextField, jstatic_N74237%f_TRAILING, GroupLayout_jstatic_DEFAULT_SIZE(), 43, Short_jstatic_MAX_VALUE())
        jtemp43 => jtemp44%jm_addComponent_1(this%f_okJButton)
        jtemp69 => j_colorAtActionJDialogLayout%jm_createSequentialGroup_0()
        jtemp68 => jtemp69%jm_addGap_3(1, 1, 1)
        jtemp42 => j_colorAtActionJDialogLayout%jm_createSequentialGroup_0()
        jtemp67 => j_colorAtActionJDialogLayout%jm_createParallelGroup_1(jstatic_N73939%f_TRAILING)
        jtemp41 => jtemp42%jm_addGroup_1(jtemp43%jm_addGroup_1(jtemp45%jm_addGap_3(16, 16, 16)))
        jtemp66 => jtemp67%jm_addComponent_5(this%f_maxJLabel, jstatic_N73975%f_LEADING, GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), Short_jstatic_MAX_VALUE())
        jtemp40 => jtemp41%jm_addGap_3(6, 6, 6)
        jtemp65 => jtemp66%jm_addGroup_2(jstatic_N74051%f_LEADING, jtemp68%jm_addGroup_1(jtemp70%jm_addComponent_5(this%f_maxGreenJTextField, jstatic_N74309%f_TRAILING, GroupLayout_jstatic_PREFERRED_SIZE(), 43, GroupLayout_jstatic_PREFERRED_SIZE())))
        jtemp39 => jtemp40%jm_addComponent_1(this%f_yJLabel)
        jtemp38 => jtemp39%jm_addGap_3(24, 24, 24)
        jtemp37 => jtemp38%jm_addGroup_1(jtemp65%jm_addComponent_5(this%f_colorAtYJTextField, jstatic_N74385%f_LEADING, GroupLayout_jstatic_DEFAULT_SIZE(), 44, Short_jstatic_MAX_VALUE()))
        jtemp74 => j_colorAtActionJDialogLayout%jm_createSequentialGroup_0()
        jtemp73 => jtemp74%jm_addComponent_1(this%f_titleJLabel)
        jtemp36 => j_colorAtActionJDialogLayout%jm_createParallelGroup_1(jstatic_N72871%f_LEADING)
        jtemp35 => jtemp36%jm_addGroup_1(jtemp37%jm_addGap_3(22, 22, 22))
        jtemp34 => j_colorAtActionJDialogLayout%jm_createSequentialGroup_0()
        jtemp33 => jtemp34%jm_addContainerGap_0()
        jtemp32 => j_colorAtActionJDialogLayout%jm_createParallelGroup_1(jstatic_N72779%f_LEADING)
        call j_colorAtActionJDialogLayout%jm_setHorizontalGroup_1(jtemp32%jm_addGroup_1(jtemp33%jm_addGroup_1(jtemp35%jm_addGroup_2(jstatic_N74469%f_TRAILING, jtemp73%jm_addGap_3(33, 33, 33)))))
        end associate
        associate (jstatic_N74604 => GroupLayout_jstatic_Alignment(), jstatic_N74698 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N74757 => GroupLayout_jstatic_Alignment(), jstatic_N74948 => GroupLayout_jstatic_Alignment(), jstatic_N75074 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N75133 => GroupLayout_jstatic_Alignment(), jstatic_N75187 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N75246 => GroupLayout_jstatic_Alignment(), jstatic_N75348 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N75407 => GroupLayout_jstatic_Alignment(), jstatic_N75509 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N75568 => GroupLayout_jstatic_Alignment(), jstatic_N75670 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N75896 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N75936 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N76024 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N76112 => LayoutStyle_jstatic_ComponentPlacement())
        jtemp98 => j_colorAtActionJDialogLayout%jm_createParallelGroup_1(jstatic_N74948%f_BASELINE)
        jtemp97 => jtemp98%jm_addComponent_1(this%f_xJLabel)
        jtemp96 => jtemp97%jm_addComponent_1(this%f_locationJLabel)
        jtemp95 => jtemp96%jm_addComponent_4(this%f_colorAtXJTextField, GroupLayout_jstatic_PREFERRED_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_PREFERRED_SIZE())
        jtemp94 => j_colorAtActionJDialogLayout%jm_createSequentialGroup_0()
        jtemp100 => j_colorAtActionJDialogLayout%jm_createParallelGroup_1(jstatic_N75133%f_BASELINE)
        jtemp93 => jtemp94%jm_addGap_3(15, 15, 15)
        jtemp99 => jtemp100%jm_addComponent_1(this%f_minJLabel)
        jtemp92 => jtemp93%jm_addGroup_1(jtemp95%jm_addComponent_1(this%f_yJLabel))
        jtemp102 => j_colorAtActionJDialogLayout%jm_createParallelGroup_1(jstatic_N75246%f_BASELINE)
        jtemp91 => jtemp92%jm_addPreferredGap_1(jstatic_N75074%f_RELATED)
        jtemp101 => jtemp102%jm_addComponent_4(this%f_minRedJTextField, GroupLayout_jstatic_PREFERRED_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_PREFERRED_SIZE())
        jtemp116 => j_colorAtActionJDialogLayout%jm_createSequentialGroup_0()
        jtemp90 => jtemp91%jm_addGroup_1(jtemp99%jm_addComponent_1(this%f_colorRangeJLabel))
        jtemp104 => j_colorAtActionJDialogLayout%jm_createParallelGroup_1(jstatic_N75407%f_BASELINE)
        jtemp115 => jtemp116%jm_addGap_3(14, 14, 14)
        jtemp89 => jtemp90%jm_addPreferredGap_1(jstatic_N75187%f_RELATED)
        jtemp103 => jtemp104%jm_addComponent_1(this%f_greenJLabel)
        jtemp114 => jtemp115%jm_addComponent_4(this%f_colorAtYJTextField, GroupLayout_jstatic_PREFERRED_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_PREFERRED_SIZE())
        jtemp88 => jtemp89%jm_addGroup_1(jtemp101%jm_addComponent_1(this%f_redJLabel))
        jtemp106 => j_colorAtActionJDialogLayout%jm_createParallelGroup_1(jstatic_N75568%f_BASELINE)
        jtemp113 => jtemp114%jm_addPreferredGap_1(jstatic_N75896%f_RELATED)
        jtemp87 => jtemp88%jm_addPreferredGap_1(jstatic_N75348%f_RELATED)
        jtemp105 => jtemp106%jm_addComponent_1(this%f_blueJLabel)
        jtemp112 => jtemp113%jm_addComponent_1(this%f_maxJLabel)
        jtemp86 => jtemp87%jm_addGroup_1(jtemp103%jm_addComponent_4(this%f_minGreenJTextField, GroupLayout_jstatic_PREFERRED_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_PREFERRED_SIZE()))
        jtemp111 => jtemp112%jm_addPreferredGap_1(jstatic_N75936%f_RELATED)
        jtemp85 => jtemp86%jm_addPreferredGap_1(jstatic_N75509%f_RELATED)
        jtemp110 => jtemp111%jm_addComponent_4(this%f_maxRedJTextField, GroupLayout_jstatic_PREFERRED_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_PREFERRED_SIZE())
        jtemp84 => jtemp85%jm_addGroup_1(jtemp105%jm_addComponent_4(this%f_minBlueJTextField, GroupLayout_jstatic_PREFERRED_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_PREFERRED_SIZE()))
        jtemp109 => jtemp110%jm_addPreferredGap_1(jstatic_N76024%f_RELATED)
        jtemp83 => jtemp84%jm_addPreferredGap_3(jstatic_N75670%f_RELATED, 17, Short_jstatic_MAX_VALUE())
        jtemp108 => jtemp109%jm_addComponent_4(this%f_maxGreenJTextField, GroupLayout_jstatic_PREFERRED_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_PREFERRED_SIZE())
        jtemp107 => jtemp108%jm_addPreferredGap_1(jstatic_N76112%f_RELATED)
        jtemp80 => j_colorAtActionJDialogLayout%jm_createSequentialGroup_0()
        jtemp82 => j_colorAtActionJDialogLayout%jm_createParallelGroup_1(jstatic_N74757%f_LEADING)
        jtemp79 => jtemp80%jm_addContainerGap_0()
        jtemp81 => jtemp82%jm_addGroup_1(jtemp83%jm_addComponent_1(this%f_okJButton))
        jtemp78 => jtemp79%jm_addComponent_1(this%f_titleJLabel)
        jtemp77 => jtemp78%jm_addPreferredGap_1(jstatic_N74698%f_RELATED)
        jtemp76 => jtemp77%jm_addGroup_1(jtemp81%jm_addGroup_1(jtemp107%jm_addComponent_4(this%f_maxBlueJTextField, GroupLayout_jstatic_PREFERRED_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_PREFERRED_SIZE())))
        jtemp75 => j_colorAtActionJDialogLayout%jm_createParallelGroup_1(jstatic_N74604%f_LEADING)
        call j_colorAtActionJDialogLayout%jm_setVerticalGroup_1(jtemp75%jm_addGroup_1(jtemp76%jm_addContainerGap_0()))
        end associate
        call this%jm_setPreferredSize_1(Dimension_jnew_2(100, 0))
        call this%f_colorAtActionJButton%jm_setText_1('Edit')
        call this%f_colorAtActionJButton%jm_addActionListener_1(ActionListener_jnew_0())
        call this%f_jLabel1%jm_setText_1('Color At:')
        j_layout => GroupLayout_jnew_1(this)
        call this%jm_setLayout_1(j_layout)
        associate (jstatic_N76530 => GroupLayout_jstatic_Alignment(), jstatic_N76609 => LayoutStyle_jstatic_ComponentPlacement())
        jtemp120 => j_layout%jm_createSequentialGroup_0()
        jtemp119 => jtemp120%jm_addComponent_1(this%f_jLabel1)
        jtemp118 => jtemp119%jm_addPreferredGap_3(jstatic_N76609%f_RELATED, 15, Short_jstatic_MAX_VALUE())
        jtemp117 => j_layout%jm_createParallelGroup_1(jstatic_N76530%f_LEADING)
        call j_layout%jm_setHorizontalGroup_1(jtemp117%jm_addGroup_1(jtemp118%jm_addComponent_1(this%f_colorAtActionJButton)))
        end associate
        associate (jstatic_N76716 => GroupLayout_jstatic_Alignment(), jstatic_N76775 => GroupLayout_jstatic_Alignment())
        jtemp123 => j_layout%jm_createParallelGroup_1(jstatic_N76775%f_BASELINE)
        jtemp122 => jtemp123%jm_addComponent_1(this%f_jLabel1)
        jtemp121 => j_layout%jm_createParallelGroup_1(jstatic_N76716%f_LEADING)
        call j_layout%jm_setVerticalGroup_1(jtemp121%jm_addGroup_1(jtemp122%jm_addComponent_1(this%f_colorAtActionJButton)))
        end associate
  end subroutine

  recursive subroutine ColorAtActionScriptConditionJPanel_jm_okJButtonActionP_7ad62397(this, j_evt)
    class(ColorAtActionScriptConditionJPanel), target :: this
    class(ActionEvent), target, optional :: j_evt
    class(JDialog), pointer :: jtemp124
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_update_0()
        jtemp124 => this%jm_getColorAtActionJDialog_0()
        call jtemp124%jm_setVisible_1(.false.)
  end subroutine

  recursive subroutine ColorAtActionScriptConditionJPanel_jm_colorAtActionJBu_7cd76571(this, j_evt)
    class(ColorAtActionScriptConditionJPanel), target :: this
    class(ActionEvent), target, optional :: j_evt
    class(JDialog), pointer :: jtemp125
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp125 => this%jm_getColorAtActionJDialog_0()
        call jtemp125%jm_setVisible_1(.true.)
  end subroutine
end module ColorAtActionScriptConditionJPanel_m

