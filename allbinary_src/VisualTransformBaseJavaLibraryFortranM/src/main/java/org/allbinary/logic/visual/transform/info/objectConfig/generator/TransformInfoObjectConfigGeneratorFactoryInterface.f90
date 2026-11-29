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
! package org.allbinary.logic.visual.transform.info.objectConfig.generator
module TransformInfoObjectConfigGeneratorFactoryInterface_m
  use JR_m
  use TransformInfoInterface_m
  use TransformInfoObjectConfigGenerator_m
  implicit none

  type, extends(JObject) :: TransformInfoObjectConfigGeneratorFactoryInterface
  contains
    procedure :: jm_getInstance_1 => TransformInfoObjectConfigGeneratorFactoryInterface_jm__dea19059
  end type


contains

  function TransformInfoObjectConfigGeneratorFactoryInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TransformInfoObjectConfigGeneratorFactoryInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TransformInfoObjectConfigGeneratorFactoryInterface)
      jresult => object
    end select
  end function

  function TransformInfoObjectConfigGeneratorFactoryInterface_jnew_0() result(this)
    class(TransformInfoObjectConfigGeneratorFactoryInterface), pointer :: this
    allocate(this)
    this%jclass = 'TransformInfoObjectConfigGeneratorFactoryInterface'
  end function

  recursive function TransformInfoObjectConfigGeneratorFactoryInterface_jm__dea19059(this, j_transformInfoInterface) result(jresult)
    class(TransformInfoObjectConfigGeneratorFactoryInterface), target :: this
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(TransformInfoObjectConfigGenerator), pointer :: jresult
    error stop 'AbstractMethodError: TransformInfoObjectConfigGeneratorFactoryInterface.getInstance'
  end function
end module TransformInfoObjectConfigGeneratorFactoryInterface_m

