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
module TransformInfoHttpStoreFactory_m
  use JR_m
  use HashMap_m
  use TransformInfoFactoryInterface_m
  use TransformInfoHttpStore_m
  use TransformInfoInterface_m
  implicit none

  type, extends(TransformInfoFactoryInterface) :: TransformInfoHttpStoreFactory
  contains
    procedure :: jm_getInstance_3 => TransformInfoHttpStoreFactory_jm_getInstance_3
  end type

  class(TransformInfoHttpStoreFactory), pointer, save :: TransformInfoHttpStoreFactory_jcell_instance => null()
  logical, save :: TransformInfoHttpStoreFactory_jset_instance = .false.

contains

  function TransformInfoHttpStoreFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TransformInfoHttpStoreFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TransformInfoHttpStoreFactory)
      jresult => object
    end select
  end function

  function TransformInfoHttpStoreFactory_jstatic_instance() result(jresult)
    class(TransformInfoHttpStoreFactory), pointer :: jresult
    if (.not. TransformInfoHttpStoreFactory_jset_instance) then
      TransformInfoHttpStoreFactory_jset_instance = .true.
      TransformInfoHttpStoreFactory_jcell_instance => TransformInfoHttpStoreFactory_jnew_0()
    end if
    jresult => TransformInfoHttpStoreFactory_jcell_instance
  end function

  subroutine TransformInfoHttpStoreFactory_jsetstatic_instance(jvalue)
    class(TransformInfoHttpStoreFactory), target, optional :: jvalue
    TransformInfoHttpStoreFactory_jset_instance = .true.
    if (present(jvalue)) then
      TransformInfoHttpStoreFactory_jcell_instance => jvalue
    else
      TransformInfoHttpStoreFactory_jcell_instance => null()
    end if
  end subroutine

  recursive function TransformInfoHttpStoreFactory_jnew_0() result(this)
    class(TransformInfoHttpStoreFactory), pointer :: this
    allocate(this)
    this%jclass = 'TransformInfoHttpStoreFactory'
        continue
  end function

  recursive function TransformInfoHttpStoreFactory_jm_getInstance_0() result(jresult)
    class(TransformInfoHttpStoreFactory), pointer :: jresult
        jresult => TransformInfoHttpStoreFactory_jstatic_instance()
        return
  end function

  recursive function TransformInfoHttpStoreFactory_jm_getInstance_3(this, j_databaseHashMap, j_propertiesHashMap, j_pageContext) result(jresult)
    class(TransformInfoHttpStoreFactory), target :: this
    class(HashMap), target, optional :: j_databaseHashMap
    class(HashMap), target, optional :: j_propertiesHashMap
    class(PageContext), target, optional :: j_pageContext
    class(TransformInfoInterface), pointer :: jresult
        jresult => TransformInfoHttpStore_jnew_3(j_databaseHashMap, j_propertiesHashMap, j_pageContext)
        return
  end function
end module TransformInfoHttpStoreFactory_m

