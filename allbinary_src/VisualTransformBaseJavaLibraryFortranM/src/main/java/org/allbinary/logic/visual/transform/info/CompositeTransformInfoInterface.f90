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
! package org.allbinary.logic.visual.transform.info
module CompositeTransformInfoInterface_m
  use JR_m
  use TransformInfoInterface_m
  implicit none

  type, extends(JObject) :: CompositeTransformInfoInterface
  contains
    procedure :: jm_getTransformInfoInterface_0 => CompositeTransformInfoInterface_jm_getTransformInfoInterface_0
  end type


contains

  function CompositeTransformInfoInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CompositeTransformInfoInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CompositeTransformInfoInterface)
      jresult => object
    end select
  end function

  function CompositeTransformInfoInterface_jnew_0() result(this)
    class(CompositeTransformInfoInterface), pointer :: this
    allocate(this)
    this%jclass = 'CompositeTransformInfoInterface'
  end function

  recursive function CompositeTransformInfoInterface_jm_getTransformInfoInterface_0(this) result(jresult)
    class(CompositeTransformInfoInterface), target :: this
    class(TransformInfoInterface), pointer :: jresult
    error stop 'AbstractMethodError: CompositeTransformInfoInterface.getTransformInfoInterface'
  end function
end module CompositeTransformInfoInterface_m

