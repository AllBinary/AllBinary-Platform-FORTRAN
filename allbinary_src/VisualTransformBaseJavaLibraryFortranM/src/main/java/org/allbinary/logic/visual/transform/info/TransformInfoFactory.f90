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
module TransformInfoFactory_m
  use JR_m
  use TransformInfoInterface_m
  implicit none

  type, extends(JObject) :: TransformInfoFactory
  contains
    procedure :: jm_getInstance_0 => TransformInfoFactory_jm_getInstance_0
  end type


contains

  function TransformInfoFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TransformInfoFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TransformInfoFactory)
      jresult => object
    end select
  end function

  recursive function TransformInfoFactory_jnew_0() result(this)
    class(TransformInfoFactory), pointer :: this
    allocate(this)
    this%jclass = 'TransformInfoFactory'
        continue
  end function

  recursive function TransformInfoFactory_jm_getInstance_0(this) result(jresult)
    class(TransformInfoFactory), target :: this
    class(TransformInfoInterface), pointer :: jresult
        jresult => null()
        return
  end function
end module TransformInfoFactory_m

