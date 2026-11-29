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
module HitPointGameObject_m
  use JR_m
  use BufferedImage_m
  use StringMaker_m
  use CommonSeps_m
  use Integer_m
  use MeteredGameObject_m
  use HitPointGameObjectInterface_m
  implicit none

  type, extends(MeteredGameObject) :: HitPointGameObject
    logical :: f_damaged = .false.
    logical :: f_closeDeath = .false.
    character(len=:), allocatable :: f_HP_LABEL
    character(len=:), allocatable :: f_IS_DAMAGED_LABEL
    character(len=:), allocatable :: f_IS_CLOSE_DEATH_LABEL
  contains
    procedure :: jm_isMoreThan_1 => HitPointGameObject_jm_isMoreThan_1
    procedure :: jm_isCloseDeath_0 => HitPointGameObject_jm_isCloseDeath_0
    procedure :: jm_setCloseDeath_1 => HitPointGameObject_jm_setCloseDeath_1
    procedure :: jm_isDamaged_0 => HitPointGameObject_jm_isDamaged_0
    procedure :: jm_setDamaged_1 => HitPointGameObject_jm_setDamaged_1
    procedure :: jm_toString_0 => HitPointGameObject_jm_toString_0
  end type

  ! HitPointGameObject used as a HitPointGameObjectInterface
  type, extends(HitPointGameObjectInterface) :: HitPointGameObject_jas_HitPointGameObjectInterface
    class(HitPointGameObject), pointer :: jtarget => null()
  contains
    procedure :: jm_isMoreThan_1 => HitPointGameObject_jas_HitPointGameObjectInterface_jm__460fcbc6
    procedure :: jm_isCloseDeath_0 => HitPointGameObject_jas_HitPointGameObjectInterface_jm__b0495f8b
    procedure :: jm_isDamaged_0 => HitPointGameObject_jas_HitPointGameObjectInterface_jm__bcad7288
  end type


contains

  function HitPointGameObject_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(HitPointGameObject), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (HitPointGameObject)
      jresult => object
    class is (HitPointGameObject_jas_HitPointGameObjectInterface)
      jresult => object%jtarget
    end select
  end function

  function HitPointGameObject_jas_HitPointGameObjectInterface_jnew(object) result(jresult)
    class(HitPointGameObject), target :: object
    class(HitPointGameObject_jas_HitPointGameObjectInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'HitPointGameObject'
    jresult%jtarget => object
  end function

  recursive function HitPointGameObject_jas_HitPointGameObjectInterface_jm__460fcbc6(this, j_aFloat) result(jresult)
    class(HitPointGameObject_jas_HitPointGameObjectInterface), target :: this
    real(4), value :: j_aFloat
    logical :: jresult
    jresult = this%jtarget%jm_isMoreThan_1(j_aFloat)
  end function

  recursive function HitPointGameObject_jas_HitPointGameObjectInterface_jm__b0495f8b(this) result(jresult)
    class(HitPointGameObject_jas_HitPointGameObjectInterface), target :: this
    logical :: jresult
    jresult = this%jtarget%jm_isCloseDeath_0()
  end function

  recursive function HitPointGameObject_jas_HitPointGameObjectInterface_jm__bcad7288(this) result(jresult)
    class(HitPointGameObject_jas_HitPointGameObjectInterface), target :: this
    logical :: jresult
    jresult = this%jtarget%jm_isDamaged_0()
  end function

  recursive function HitPointGameObject_jnew_4(j_bufferedImage, j_minX, j_maxX, j_y) result(this)
    type(JRef) :: j_bufferedImage(:)
    integer(4), value :: j_minX
    integer(4), value :: j_maxX
    integer(4), value :: j_y
    class(HitPointGameObject), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'HitPointGameObject'
    this%f_HP_LABEL = ''
    this%f_IS_DAMAGED_LABEL = ''
    this%f_IS_CLOSE_DEATH_LABEL = ''
    this%f_damaged = .false.
    this%f_closeDeath = .false.
    this%f_HP_LABEL = 'HP: '
    this%f_IS_DAMAGED_LABEL = 'isDamaged: '
    this%f_IS_CLOSE_DEATH_LABEL = 'isCloseDeath: '
        continue ! super()
        associate (jstaticref1 => this%jm_getRatios_0())
        if ((jstaticref1(((size(j_bufferedImage, 1) - 1)) + 1)%jm_doubleValue_0() < real(1.0, 8))) then
            call this%jm_setDamaged_1(.true.)
        else
            call this%jm_setDamaged_1(.false.)
        end if
        end associate
        associate (jstaticref2 => this%jm_getRatios_0())
        if ((jstaticref2(((size(j_bufferedImage, 1) - 1)) + 1)%jm_doubleValue_0() > real(0.25, 8))) then
            this%f_closeDeath = .false.
        else
            this%f_closeDeath = .true.
        end if
        end associate
  end function

  recursive function HitPointGameObject_jm_isMoreThan_1(this, j_aFloat) result(jresult)
    class(HitPointGameObject), target :: this
    real(4), value :: j_aFloat
    logical :: jresult
    class(JObject), pointer :: jtemp1
        jtemp1 => this%jm_getRatios_0()
        associate (jstaticref3 => this%jm_getRatios_0())
        if ((jstaticref3(((size(jtemp1, 1) - 1)) + 1)%jm_doubleValue_0() > real(j_aFloat, 8))) then
            jresult = .true.
            return
        else
            jresult = .false.
            return
        end if
        end associate
  end function

  recursive function HitPointGameObject_jm_isCloseDeath_0(this) result(jresult)
    class(HitPointGameObject), target :: this
    logical :: jresult
        jresult = this%f_closeDeath
        return
  end function

  recursive subroutine HitPointGameObject_jm_setCloseDeath_1(this, j_closeDeath)
    class(HitPointGameObject), target :: this
    logical, value :: j_closeDeath
        this%f_closeDeath = j_closeDeath
  end subroutine

  recursive function HitPointGameObject_jm_isDamaged_0(this) result(jresult)
    class(HitPointGameObject), target :: this
    logical :: jresult
        jresult = this%f_damaged
        return
  end function

  recursive subroutine HitPointGameObject_jm_setDamaged_1(this, j_damaged)
    class(HitPointGameObject), target :: this
    logical, value :: j_damaged
        this%f_damaged = j_damaged
  end subroutine

  recursive function HitPointGameObject_jm_toString_0(this) result(jresult)
    class(HitPointGameObject), target :: this
    character(len=:), allocatable :: jresult
    class(CommonSeps), pointer :: j_commonSeps
    class(StringMaker), pointer :: j_stringBuffer
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_commonSeps => CommonSeps_jm_getInstance_0()
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_HP_LABEL)
        jdiscardRef => j_stringBuffer%jm_append_1(this%MeteredGameObject%jm_toString_0())
        jdiscardRef => j_stringBuffer%jm_append_1(j_commonSeps%f_NEW_LINE)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_IS_DAMAGED_LABEL)
        jdiscardRef => j_stringBuffer%jm_appendboolean_1(this%jm_isDamaged_0())
        jdiscardRef => j_stringBuffer%jm_append_1(j_commonSeps%f_NEW_LINE)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_IS_CLOSE_DEATH_LABEL)
        jdiscardRef => j_stringBuffer%jm_appendboolean_1(this%jm_isCloseDeath_0())
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function
end module HitPointGameObject_m

