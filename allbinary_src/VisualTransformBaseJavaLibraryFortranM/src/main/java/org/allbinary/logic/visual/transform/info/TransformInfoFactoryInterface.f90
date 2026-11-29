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
module TransformInfoFactoryInterface_m
  use JR_m
  use HashMap_m
  use TransformInfoInterface_m
  implicit none

  type, extends(JObject) :: TransformInfoFactoryInterface
  contains
    procedure :: jm_getInstance_3 => TransformInfoFactoryInterface_jm_getInstance_3
  end type


contains

  function TransformInfoFactoryInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TransformInfoFactoryInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TransformInfoFactoryInterface)
      jresult => object
    end select
  end function

  function TransformInfoFactoryInterface_jnew_0() result(this)
    class(TransformInfoFactoryInterface), pointer :: this
    allocate(this)
    this%jclass = 'TransformInfoFactoryInterface'
  end function

  recursive function TransformInfoFactoryInterface_jm_getInstance_3(this, j_databaseHashMap, j_propertiesHashMap, j_pageContext) result(jresult)
    class(TransformInfoFactoryInterface), target :: this
    class(HashMap), target, optional :: j_databaseHashMap
    class(HashMap), target, optional :: j_propertiesHashMap
    class(PageContext), target, optional :: j_pageContext
    class(TransformInfoInterface), pointer :: jresult
    error stop 'AbstractMethodError: TransformInfoFactoryInterface.getInstance'
  end function
end module TransformInfoFactoryInterface_m

