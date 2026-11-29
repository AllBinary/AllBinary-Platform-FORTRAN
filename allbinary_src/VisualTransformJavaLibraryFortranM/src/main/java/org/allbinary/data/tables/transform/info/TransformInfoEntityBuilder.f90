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
! package org.allbinary.data.tables.transform.info
module TransformInfoEntityBuilder_m
  use JR_m
  use TransformInfoHttpStoreFactory_m
  use TransformInfoObjectConfigAndManipulatorFactory_m
  use TransformInfoObjectConfigGeneratorFactory_m
  use TransformInfoEntityFactory_m
  use TransformInfoEntity_m
  implicit none

  type, extends(JObject) :: TransformInfoEntityBuilder
  end type


contains

  function TransformInfoEntityBuilder_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TransformInfoEntityBuilder), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TransformInfoEntityBuilder)
      jresult => object
    end select
  end function

  function TransformInfoEntityBuilder_jnew_0() result(this)
    class(TransformInfoEntityBuilder), pointer :: this
    allocate(this)
    this%jclass = 'TransformInfoEntityBuilder'
  end function

  recursive function TransformInfoEntityBuilder_jm_getInstance_0() result(jresult)
    class(TransformInfoEntity), pointer :: jresult
        jresult => TransformInfoEntityFactory_jm_getInstance_3(TransformInfoObjectConfigGeneratorFactory_jm_getInstance_0(), TransformInfoObjectConfigAndManipulatorFactory_jm_getInstance_0(), TransformInfoHttpStoreFactory_jm_getInstance_0())
        return
  end function
end module TransformInfoEntityBuilder_m

