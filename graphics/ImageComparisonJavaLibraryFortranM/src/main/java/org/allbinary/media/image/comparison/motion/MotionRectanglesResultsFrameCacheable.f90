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
! package org.allbinary.media.image.comparison.motion
module MotionRectanglesResultsFrameCacheable_m
  use JR_m
  use StringMaker_m
  use CacheableInterface_m
  use Long_m
  use MotionRectangles_m
  use Any_m
  implicit none

  type, extends(CacheableInterface) :: MotionRectanglesResultsFrameCacheable
    class(MotionRectangles), pointer :: f_motionRectangles => null()
    integer(8) :: f_frame = 0_8
  contains
    procedure :: jm_getKey_0 => MotionRectanglesResultsFrameCacheable_jm_getKey_0
    procedure :: jm_getMotionRectangles_0 => MotionRectanglesResultsFrameCacheable_jm_getMotionRectangles_0
    procedure :: jm_setMotionRectangles_1 => MotionRectanglesResultsFrameCacheable_jm_setMotionRectangles_1
    procedure :: jm_toString_0 => MotionRectanglesResultsFrameCacheable_jm_toString_0
  end type


contains

  function MotionRectanglesResultsFrameCacheable_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(MotionRectanglesResultsFrameCacheable), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (MotionRectanglesResultsFrameCacheable)
      jresult => object
    end select
  end function

  recursive function MotionRectanglesResultsFrameCacheable_jnew_2(j_motionRectangles, j_frame) result(this)
    class(MotionRectangles), target, optional :: j_motionRectangles
    integer(8), value :: j_frame
    class(MotionRectanglesResultsFrameCacheable), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'MotionRectanglesResultsFrameCacheable'
    
    
        this%f_frame = j_frame
        call this%jm_setMotionRectangles_1(j_motionRectangles)
  end function

  recursive function MotionRectanglesResultsFrameCacheable_jm_getKey_0(this) result(jresult)
    class(MotionRectanglesResultsFrameCacheable), target :: this
    class(JObject), pointer :: jresult
        jresult => this%f_frame
        return
  end function

  recursive function MotionRectanglesResultsFrameCacheable_jm_getMotionRectangles_0(this) result(jresult)
    class(MotionRectanglesResultsFrameCacheable), target :: this
    class(MotionRectangles), pointer :: jresult
        jresult => this%f_motionRectangles
        return
  end function

  recursive subroutine MotionRectanglesResultsFrameCacheable_jm_setMotionRectangles_1(this, j_motionRectangles)
    class(MotionRectanglesResultsFrameCacheable), target :: this
    class(MotionRectangles), target, optional :: j_motionRectangles
        this%f_motionRectangles => j_motionRectangles
  end subroutine

  recursive function MotionRectanglesResultsFrameCacheable_jm_toString_0(this) result(jresult)
    class(MotionRectanglesResultsFrameCacheable), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    character(len=:), allocatable :: jtemp1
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
        jtemp1 = JR_className(this)
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp1)
        jdiscardRef => j_stringBuffer%jm_append_1(' Frame: ')
        jtemp2 => this%jm_getKey_0()
        jdiscardRef => j_stringBuffer%jm_append_1(JR_toString(jtemp2))
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function
end module MotionRectanglesResultsFrameCacheable_m

