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
! package org.allbinary.logic.math.vector
module YAxisMathVector_m
  use JR_m
  use BasicDecimal_m
  use MathVector_m
  use YAxisMathVectorUtil_m
  implicit none

  type, extends(MathVector) :: YAxisMathVector
  contains
    procedure :: jm_getResult_0 => YAxisMathVector_jm_getResult_0
    procedure :: jm_calculate_0 => YAxisMathVector_jm_calculate_0
  end type


contains

  function YAxisMathVector_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(YAxisMathVector), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (YAxisMathVector)
      jresult => object
    end select
  end function

  recursive function YAxisMathVector_jnew_2(j_magnitudeBasicDecimal, j_direction) result(this)
    class(BasicDecimal), target, optional :: j_magnitudeBasicDecimal
    integer(4), value :: j_direction
    class(YAxisMathVector), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'YAxisMathVector'
        continue ! super()
        call this%jm_calculate_0()
  end function

  recursive function YAxisMathVector_jm_getResult_0(this) result(jresult)
    class(YAxisMathVector), target :: this
    class(BasicDecimal), pointer :: jresult
        jresult => this%f_resultBasicDecimal
        return
  end function

  recursive subroutine YAxisMathVector_jm_calculate_0(this)
    class(YAxisMathVector), target :: this
    integer(8) :: j_result
    class(BasicDecimal), pointer :: jtemp1
        jtemp1 => this%jm_getMagnitude_0()
        j_result = YAxisMathVectorUtil_jm_calculate_2(jtemp1%jm_getUnscaled_0(), this%jm_getDirection_0())
        this%f_resultBasicDecimal => BasicDecimal_jnew_1(j_result)
  end subroutine
end module YAxisMathVector_m

