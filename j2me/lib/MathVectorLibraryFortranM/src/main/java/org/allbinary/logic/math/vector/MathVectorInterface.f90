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
module MathVectorInterface_m
  use JR_m
  use BasicDecimal_m
  implicit none

  type, extends(JObject) :: MathVectorInterface
  contains
    procedure :: jm_getDirection_0 => MathVectorInterface_jm_getDirection_0
    procedure :: jm_getMagnitude_0 => MathVectorInterface_jm_getMagnitude_0
    procedure :: jm_getResult_0 => MathVectorInterface_jm_getResult_0
  end type


contains

  function MathVectorInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(MathVectorInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (MathVectorInterface)
      jresult => object
    end select
  end function

  function MathVectorInterface_jnew_0() result(this)
    class(MathVectorInterface), pointer :: this
    allocate(this)
    this%jclass = 'MathVectorInterface'
  end function

  recursive function MathVectorInterface_jm_getDirection_0(this) result(jresult)
    class(MathVectorInterface), target :: this
    integer(4) :: jresult
    error stop 'AbstractMethodError: MathVectorInterface.getDirection'
  end function

  recursive function MathVectorInterface_jm_getMagnitude_0(this) result(jresult)
    class(MathVectorInterface), target :: this
    class(BasicDecimal), pointer :: jresult
    error stop 'AbstractMethodError: MathVectorInterface.getMagnitude'
  end function

  recursive function MathVectorInterface_jm_getResult_0(this) result(jresult)
    class(MathVectorInterface), target :: this
    class(BasicDecimal), pointer :: jresult
    error stop 'AbstractMethodError: MathVectorInterface.getResult'
  end function
end module MathVectorInterface_m

