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
! package org.allbinary.logic.visual.transform.template
module TransformTemplateInterface_m
  use JR_m
  implicit none

  type, extends(JObject) :: TransformTemplateInterface
  contains
    procedure :: jm_getName_0 => TransformTemplateInterface_jm_getName_0
  end type


contains

  function TransformTemplateInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TransformTemplateInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TransformTemplateInterface)
      jresult => object
    end select
  end function

  function TransformTemplateInterface_jnew_0() result(this)
    class(TransformTemplateInterface), pointer :: this
    allocate(this)
    this%jclass = 'TransformTemplateInterface'
  end function

  recursive function TransformTemplateInterface_jm_getName_0(this) result(jresult)
    class(TransformTemplateInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: TransformTemplateInterface.getName'
  end function
end module TransformTemplateInterface_m

