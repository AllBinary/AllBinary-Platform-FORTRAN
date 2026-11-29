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
module TransformInfoHttpInterface_m
  use JR_m
  use HashMap_m
  use WeblisketSessionInterface_m
  use TransformInfoInterface_m
  implicit none

  type, extends(TransformInfoInterface) :: TransformInfoHttpInterface
  contains
    procedure :: jm_getWeblisketSession_0 => TransformInfoHttpInterface_jm_getWeblisketSession_0
    procedure :: jm_getPageContext_0 => TransformInfoHttpInterface_jm_getPageContext_0
    procedure :: jm_getPropertiesHashMap_0 => TransformInfoHttpInterface_jm_getPropertiesHashMap_0
  end type


contains

  function TransformInfoHttpInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TransformInfoHttpInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TransformInfoHttpInterface)
      jresult => object
    end select
  end function

  function TransformInfoHttpInterface_jnew_0() result(this)
    class(TransformInfoHttpInterface), pointer :: this
    allocate(this)
    this%jclass = 'TransformInfoHttpInterface'
  end function

  recursive function TransformInfoHttpInterface_jm_getWeblisketSession_0(this) result(jresult)
    class(TransformInfoHttpInterface), target :: this
    class(WeblisketSessionInterface), pointer :: jresult
    error stop 'AbstractMethodError: TransformInfoHttpInterface.getWeblisketSession'
  end function

  recursive function TransformInfoHttpInterface_jm_getPageContext_0(this) result(jresult)
    class(TransformInfoHttpInterface), target :: this
    class(PageContext), pointer :: jresult
    error stop 'AbstractMethodError: TransformInfoHttpInterface.getPageContext'
  end function

  recursive function TransformInfoHttpInterface_jm_getPropertiesHashMap_0(this) result(jresult)
    class(TransformInfoHttpInterface), target :: this
    class(HashMap), pointer :: jresult
    error stop 'AbstractMethodError: TransformInfoHttpInterface.getPropertiesHashMap'
  end function
end module TransformInfoHttpInterface_m

