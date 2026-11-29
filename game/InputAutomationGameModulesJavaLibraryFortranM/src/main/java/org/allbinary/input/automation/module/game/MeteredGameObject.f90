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
! package org.allbinary.input.automation.module.game
module MeteredGameObject_m
  use JR_m
  use BufferedImage_m
  use StringMaker_m
  use CommonSeps_m
  use Integer_m
  use Double_m
  use MeteredGameObjectInterface_m
  use GraphicsAnalysisUtil_m
  implicit none

  type, extends(MeteredGameObjectInterface) :: MeteredGameObject
    real(8), allocatable :: f_ratios(:)
    logical :: f_good = .false.
    logical :: f_dropping = .false.
    integer(4) :: f_minX = 0
    integer(4) :: f_maxX = 0
    integer(4) :: f_y = 0
    integer(4) :: f_size = 0
    character(len=:), allocatable :: f_RATIOS_LABEL
    character(len=:), allocatable :: f_IS_GOOD_LABEL
    character(len=:), allocatable :: f_IS_DROPPPING_LABEL
  contains
    procedure :: jm_isGood_0 => MeteredGameObject_jm_isGood_0
    procedure :: jm_setGood_1 => MeteredGameObject_jm_setGood_1
    procedure :: jm_isDropping_0 => MeteredGameObject_jm_isDropping_0
    procedure :: jm_setDropping_1 => MeteredGameObject_jm_setDropping_1
    procedure :: jm_getRatios_0 => MeteredGameObject_jm_getRatios_0
    procedure :: jm_toString_0 => MeteredGameObject_jm_toString_0
    procedure :: jm_setRatios_1 => MeteredGameObject_jm_setRatios_1
    procedure :: jm_getMinX_0 => MeteredGameObject_jm_getMinX_0
    procedure :: jm_setMinX_1 => MeteredGameObject_jm_setMinX_1
    procedure :: jm_getMaxX_0 => MeteredGameObject_jm_getMaxX_0
    procedure :: jm_setMaxX_1 => MeteredGameObject_jm_setMaxX_1
    procedure :: jm_getY_0 => MeteredGameObject_jm_getY_0
    procedure :: jm_setY_1 => MeteredGameObject_jm_setY_1
    procedure :: jm_getSize_0 => MeteredGameObject_jm_getSize_0
    procedure :: jm_setSize_1 => MeteredGameObject_jm_setSize_1
  end type


contains

  function MeteredGameObject_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(MeteredGameObject), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (MeteredGameObject)
      jresult => object
    end select
  end function

  recursive function MeteredGameObject_jnew_4(j_bufferedImage, j_minX, j_maxX, j_y) result(this)
    type(JRef) :: j_bufferedImage(:)
    integer(4), value :: j_minX
    integer(4), value :: j_maxX
    integer(4), value :: j_y
    class(MeteredGameObject), pointer :: this
    real(8) :: j_nominator
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'MeteredGameObject'
    this%f_RATIOS_LABEL = ''
    this%f_IS_GOOD_LABEL = ''
    this%f_IS_DROPPPING_LABEL = ''
    
    this%f_good = .false.
    this%f_dropping = .false.
    
    
    
    
    this%f_RATIOS_LABEL = 'Ratios: '
    this%f_IS_GOOD_LABEL = 'isGood: '
    this%f_IS_DROPPPING_LABEL = 'isDropping: '
        call this%jm_setRatios_1(JR_newDoubleArray(size(j_bufferedImage, 1)))
        call this%jm_setMinX_1(j_minX)
        call this%jm_setMaxX_1(j_maxX)
        call this%jm_setY_1(j_y)
        call this%jm_setSize_1((j_maxX - j_minX))
        j_index = 0
        do while ((j_index < size(j_bufferedImage, 1)))
            j_nominator = GraphicsAnalysisUtil_jm_getNominator_4(BufferedImage_jcast(j_bufferedImage((j_index) + 1)%v), this%jm_getMinX_0(), this%jm_getMaxX_0(), this%jm_getY_0())
            associate (jstaticref1 => this%jm_getRatios_0())
            jstaticref1((j_index) + 1) = (j_nominator / this%jm_getSize_0())
            end associate
            j_index = j_index + 1
        end do
        associate (jstaticref2 => this%jm_getRatios_0())
        if ((jstaticref2(((size(j_bufferedImage, 1) - 1)) + 1)%jm_doubleValue_0() > real(0.93, 8))) then
            call this%jm_setGood_1(.true.)
        else
            call this%jm_setGood_1(.false.)
        end if
        end associate
        associate (jstaticref3 => this%jm_getRatios_0())
        if ((jstaticref3(((size(j_bufferedImage, 1) - 1)) + 1)%jm_doubleValue_0() < jstaticref3((0) + 1)%jm_doubleValue_0())) then
            call this%jm_setDropping_1(.true.)
        else
            call this%jm_setDropping_1(.false.)
        end if
        end associate
  end function

  recursive function MeteredGameObject_jm_isGood_0(this) result(jresult)
    class(MeteredGameObject), target :: this
    logical :: jresult
        jresult = this%f_good
        return
  end function

  recursive subroutine MeteredGameObject_jm_setGood_1(this, j_good)
    class(MeteredGameObject), target :: this
    logical, value :: j_good
        this%f_good = j_good
  end subroutine

  recursive function MeteredGameObject_jm_isDropping_0(this) result(jresult)
    class(MeteredGameObject), target :: this
    logical :: jresult
        jresult = this%f_dropping
        return
  end function

  recursive subroutine MeteredGameObject_jm_setDropping_1(this, j_dropping)
    class(MeteredGameObject), target :: this
    logical, value :: j_dropping
        this%f_dropping = j_dropping
  end subroutine

  recursive function MeteredGameObject_jm_getRatios_0(this) result(jresult)
    class(MeteredGameObject), target :: this
    real(8), allocatable :: jresult(:)
        jresult = this%f_ratios
        return
  end function

  recursive function MeteredGameObject_jm_toString_0(this) result(jresult)
    class(MeteredGameObject), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(CommonSeps), pointer :: j_commonSeps
    integer(4) :: j_index
    class(JObject), pointer :: jtemp1
    class(JObject), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        j_commonSeps => CommonSeps_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(j_commonSeps%f_NEW_LINE)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_RATIOS_LABEL)
        j_index = 0
        do
            jtemp2 => this%jm_getRatios_0()
            if (.not. ((j_index < size(jtemp2, 1)))) exit
            associate (jstaticref4 => this%jm_getRatios_0())
            jdiscardRef => j_stringBuffer%jm_append_1(JR_toString(jstaticref4((j_index) + 1)))
            end associate
            jtemp1 => this%jm_getRatios_0()
            if ((j_index < (size(jtemp1, 1) - 1))) then
                jdiscardRef => j_stringBuffer%jm_append_1(j_commonSeps%f_COMMA_SEP)
            end if
            j_index = j_index + 1
        end do
        jdiscardRef => j_stringBuffer%jm_append_1(j_commonSeps%f_NEW_LINE)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_IS_GOOD_LABEL)
        jdiscardRef => j_stringBuffer%jm_appendboolean_1(this%jm_isGood_0())
        jdiscardRef => j_stringBuffer%jm_append_1(j_commonSeps%f_NEW_LINE)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_IS_DROPPPING_LABEL)
        jdiscardRef => j_stringBuffer%jm_appendboolean_1(this%jm_isDropping_0())
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function

  recursive subroutine MeteredGameObject_jm_setRatios_1(this, j_ratios)
    class(MeteredGameObject), target :: this
    real(8) :: j_ratios(:)
        this%f_ratios = j_ratios
  end subroutine

  recursive function MeteredGameObject_jm_getMinX_0(this) result(jresult)
    class(MeteredGameObject), target :: this
    integer(4) :: jresult
        jresult = this%f_minX
        return
  end function

  recursive subroutine MeteredGameObject_jm_setMinX_1(this, j_minX)
    class(MeteredGameObject), target :: this
    integer(4), value :: j_minX
        this%f_minX = j_minX
  end subroutine

  recursive function MeteredGameObject_jm_getMaxX_0(this) result(jresult)
    class(MeteredGameObject), target :: this
    integer(4) :: jresult
        jresult = this%f_maxX
        return
  end function

  recursive subroutine MeteredGameObject_jm_setMaxX_1(this, j_maxX)
    class(MeteredGameObject), target :: this
    integer(4), value :: j_maxX
        this%f_maxX = j_maxX
  end subroutine

  recursive function MeteredGameObject_jm_getY_0(this) result(jresult)
    class(MeteredGameObject), target :: this
    integer(4) :: jresult
        jresult = this%f_y
        return
  end function

  recursive subroutine MeteredGameObject_jm_setY_1(this, j_y)
    class(MeteredGameObject), target :: this
    integer(4), value :: j_y
        this%f_y = j_y
  end subroutine

  recursive function MeteredGameObject_jm_getSize_0(this) result(jresult)
    class(MeteredGameObject), target :: this
    integer(4) :: jresult
        jresult = this%f_size
        return
  end function

  recursive subroutine MeteredGameObject_jm_setSize_1(this, j_size)
    class(MeteredGameObject), target :: this
    integer(4), value :: j_size
        this%f_size = j_size
  end subroutine
end module MeteredGameObject_m

