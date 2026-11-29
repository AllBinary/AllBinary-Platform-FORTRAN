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
! package org.allbinary.media.image.analysis
module ColorRangeInterface_m
  use JR_m
  use Color_m
  implicit none

  type, extends(JObject) :: ColorRangeInterface
  contains
    procedure :: jm_getMinRed_0 => ColorRangeInterface_jm_getMinRed_0
    procedure :: jm_setMinRed_1 => ColorRangeInterface_jm_setMinRed_1
    procedure :: jm_getMaxRed_0 => ColorRangeInterface_jm_getMaxRed_0
    procedure :: jm_setMaxRed_1 => ColorRangeInterface_jm_setMaxRed_1
    procedure :: jm_getMinGreen_0 => ColorRangeInterface_jm_getMinGreen_0
    procedure :: jm_setMinGreen_1 => ColorRangeInterface_jm_setMinGreen_1
    procedure :: jm_getMaxGreen_0 => ColorRangeInterface_jm_getMaxGreen_0
    procedure :: jm_setMaxGreen_1 => ColorRangeInterface_jm_setMaxGreen_1
    procedure :: jm_getMinBlue_0 => ColorRangeInterface_jm_getMinBlue_0
    procedure :: jm_setMinBlue_1 => ColorRangeInterface_jm_setMinBlue_1
    procedure :: jm_getMaxBlue_0 => ColorRangeInterface_jm_getMaxBlue_0
    procedure :: jm_setMaxBlue_1 => ColorRangeInterface_jm_setMaxBlue_1
    procedure :: jm_isInRange_1 => ColorRangeInterface_jm_isInRange_1
  end type


contains

  function ColorRangeInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ColorRangeInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ColorRangeInterface)
      jresult => object
    end select
  end function

  function ColorRangeInterface_jnew_0() result(this)
    class(ColorRangeInterface), pointer :: this
    allocate(this)
    this%jclass = 'ColorRangeInterface'
  end function

  recursive function ColorRangeInterface_jm_getMinRed_0(this) result(jresult)
    class(ColorRangeInterface), target :: this
    integer(4) :: jresult
    error stop 'AbstractMethodError: ColorRangeInterface.getMinRed'
  end function

  recursive subroutine ColorRangeInterface_jm_setMinRed_1(this, j_minRed)
    class(ColorRangeInterface), target :: this
    integer(4), value :: j_minRed
    error stop 'AbstractMethodError: ColorRangeInterface.setMinRed'
  end subroutine

  recursive function ColorRangeInterface_jm_getMaxRed_0(this) result(jresult)
    class(ColorRangeInterface), target :: this
    integer(4) :: jresult
    error stop 'AbstractMethodError: ColorRangeInterface.getMaxRed'
  end function

  recursive subroutine ColorRangeInterface_jm_setMaxRed_1(this, j_maxRed)
    class(ColorRangeInterface), target :: this
    integer(4), value :: j_maxRed
    error stop 'AbstractMethodError: ColorRangeInterface.setMaxRed'
  end subroutine

  recursive function ColorRangeInterface_jm_getMinGreen_0(this) result(jresult)
    class(ColorRangeInterface), target :: this
    integer(4) :: jresult
    error stop 'AbstractMethodError: ColorRangeInterface.getMinGreen'
  end function

  recursive subroutine ColorRangeInterface_jm_setMinGreen_1(this, j_minGreen)
    class(ColorRangeInterface), target :: this
    integer(4), value :: j_minGreen
    error stop 'AbstractMethodError: ColorRangeInterface.setMinGreen'
  end subroutine

  recursive function ColorRangeInterface_jm_getMaxGreen_0(this) result(jresult)
    class(ColorRangeInterface), target :: this
    integer(4) :: jresult
    error stop 'AbstractMethodError: ColorRangeInterface.getMaxGreen'
  end function

  recursive subroutine ColorRangeInterface_jm_setMaxGreen_1(this, j_maxGreen)
    class(ColorRangeInterface), target :: this
    integer(4), value :: j_maxGreen
    error stop 'AbstractMethodError: ColorRangeInterface.setMaxGreen'
  end subroutine

  recursive function ColorRangeInterface_jm_getMinBlue_0(this) result(jresult)
    class(ColorRangeInterface), target :: this
    integer(4) :: jresult
    error stop 'AbstractMethodError: ColorRangeInterface.getMinBlue'
  end function

  recursive subroutine ColorRangeInterface_jm_setMinBlue_1(this, j_minBlue)
    class(ColorRangeInterface), target :: this
    integer(4), value :: j_minBlue
    error stop 'AbstractMethodError: ColorRangeInterface.setMinBlue'
  end subroutine

  recursive function ColorRangeInterface_jm_getMaxBlue_0(this) result(jresult)
    class(ColorRangeInterface), target :: this
    integer(4) :: jresult
    error stop 'AbstractMethodError: ColorRangeInterface.getMaxBlue'
  end function

  recursive subroutine ColorRangeInterface_jm_setMaxBlue_1(this, j_maxBlue)
    class(ColorRangeInterface), target :: this
    integer(4), value :: j_maxBlue
    error stop 'AbstractMethodError: ColorRangeInterface.setMaxBlue'
  end subroutine

  recursive function ColorRangeInterface_jm_isInRange_1(this, j_color) result(jresult)
    class(ColorRangeInterface), target :: this
    class(Color), target, optional :: j_color
    logical :: jresult
    error stop 'AbstractMethodError: ColorRangeInterface.isInRange'
  end function
end module ColorRangeInterface_m

