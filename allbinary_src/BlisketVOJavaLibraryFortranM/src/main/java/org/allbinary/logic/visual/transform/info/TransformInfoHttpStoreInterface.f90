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
module TransformInfoHttpStoreInterface_m
  use JR_m
  use TransformInfoHttpInterface_m
  implicit none

  type, extends(TransformInfoHttpInterface) :: TransformInfoHttpStoreInterface
  contains
    procedure :: jm_setStoreName_1 => TransformInfoHttpStoreInterface_jm_setStoreName_1
    procedure :: jm_getStoreName_0 => TransformInfoHttpStoreInterface_jm_getStoreName_0
  end type


contains

  function TransformInfoHttpStoreInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TransformInfoHttpStoreInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TransformInfoHttpStoreInterface)
      jresult => object
    end select
  end function

  function TransformInfoHttpStoreInterface_jnew_0() result(this)
    class(TransformInfoHttpStoreInterface), pointer :: this
    allocate(this)
    this%jclass = 'TransformInfoHttpStoreInterface'
  end function

  recursive subroutine TransformInfoHttpStoreInterface_jm_setStoreName_1(this, j_value)
    class(TransformInfoHttpStoreInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: TransformInfoHttpStoreInterface.setStoreName'
  end subroutine

  recursive function TransformInfoHttpStoreInterface_jm_getStoreName_0(this) result(jresult)
    class(TransformInfoHttpStoreInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: TransformInfoHttpStoreInterface.getStoreName'
  end function
end module TransformInfoHttpStoreInterface_m

