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
module MathVector_m
  use JR_m
  use BasicDecimal_m
  use MathVectorInterface_m
  implicit none

  type, extends(MathVectorInterface) :: MathVector
    class(BasicDecimal), pointer :: f_magnitudeBasicDecimal => null()
    integer(4) :: f_direction = 0
    class(BasicDecimal), pointer :: f_resultBasicDecimal => null()
  contains
    procedure :: jm_getMagnitude_0 => MathVector_jm_getMagnitude_0
    procedure :: jm_getDirection_0 => MathVector_jm_getDirection_0
    procedure :: jm_getResult_0 => MathVector_jm_getResult_0
  end type


contains

  function MathVector_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(MathVector), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (MathVector)
      jresult => object
    end select
  end function

  recursive function MathVector_jnew_2(j_magnitudeBasicDecimal, j_direction) result(this)
    class(BasicDecimal), target, optional :: j_magnitudeBasicDecimal
    integer(4), value :: j_direction
    class(MathVector), pointer :: this
    allocate(this)
    this%jclass = 'MathVector'
    
    
    
        this%f_magnitudeBasicDecimal => j_magnitudeBasicDecimal
        this%f_direction = j_direction
  end function

  recursive function MathVector_jm_getMagnitude_0(this) result(jresult)
    class(MathVector), target :: this
    class(BasicDecimal), pointer :: jresult
        jresult => this%f_magnitudeBasicDecimal
        return
  end function

  recursive function MathVector_jm_getDirection_0(this) result(jresult)
    class(MathVector), target :: this
    integer(4) :: jresult
        jresult = this%f_direction
        return
  end function

  recursive function MathVector_jm_getResult_0(this) result(jresult)
    class(MathVector), target :: this
    class(BasicDecimal), pointer :: jresult
        jresult => this%f_resultBasicDecimal
        return
  end function
end module MathVector_m

