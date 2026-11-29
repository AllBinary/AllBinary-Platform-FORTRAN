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
! package org.allbinary.input.automation.module.generic.constraints
module NoImageComparatorConstraints_m
  use JR_m
  use BufferedImage_m
  use GPoint_m
  use ImageComparatorConstraints_m
  use Integer_m
  use Color_m
  implicit none

  type, extends(ImageComparatorConstraints) :: NoImageComparatorConstraints
  contains
    procedure :: jm_isColorAllowed_3 => NoImageComparatorConstraints_jm_isColorAllowed_3
    procedure :: jm_isImageValid_1 => NoImageComparatorConstraints_jm_isImageValid_1
  end type


contains

  function NoImageComparatorConstraints_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(NoImageComparatorConstraints), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (NoImageComparatorConstraints)
      jresult => object
    end select
  end function

  recursive function NoImageComparatorConstraints_jnew_0() result(this)
    class(NoImageComparatorConstraints), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'NoImageComparatorConstraints'
        continue ! super()
        call this%jm_setMaxNonMatchingPixelDeltas_1(Integer_jstatic_MAX_VALUE())
  end function

  recursive function NoImageComparatorConstraints_jm_isColorAllowed_3(this, j_frame, j_point, j_color) result(jresult)
    class(NoImageComparatorConstraints), target :: this
    integer(4), value :: j_frame
    class(GPoint), target, optional :: j_point
    class(Color), target, optional :: j_color
    logical :: jresult
        jresult = .true.
        return
  end function

  recursive function NoImageComparatorConstraints_jm_isImageValid_1(this, j_bufferedImage) result(jresult)
    class(NoImageComparatorConstraints), target :: this
    class(BufferedImage), target, optional :: j_bufferedImage
    logical :: jresult
        jresult = .true.
        return
  end function
end module NoImageComparatorConstraints_m

function NoImageComparatorConstraints_jnew_0_jext() result(this)
  use NoImageComparatorConstraints_m, only: JObject, NoImageComparatorConstraints_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => NoImageComparatorConstraints_jnew_0()
end function

