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
module TransformInfoEntityFactory_m
  use JR_m
  use LogUtil_m
  use TransformInfoFactoryInterface_m
  use TransformInfoObjectConfigAndManipulatorFactoryBase_m
  use TransformInfoObjectConfigGeneratorFactoryInterface_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use TransformInfoEntity_m
  implicit none

  type, extends(JObject) :: TransformInfoEntityFactory
  end type


contains

  function TransformInfoEntityFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TransformInfoEntityFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TransformInfoEntityFactory)
      jresult => object
    end select
  end function

  recursive function TransformInfoEntityFactory_jnew_0() result(this)
    class(TransformInfoEntityFactory), pointer :: this
    allocate(this)
    this%jclass = 'TransformInfoEntityFactory'
        continue
  end function

  recursive function TransformInfoEntityFactory_jm_getInstance_3(j_transformInfoObjectConfigGeneratorFactoryInterface, j_transformInfoObjectConfigAndManipulatorFactoryInterface, j_transformInfoFactoryInterface) result(jresult)
    class(TransformInfoObjectConfigGeneratorFactoryInterface), target, optional :: j_transformInfoObjectConfigGeneratorFactoryInterface
    class(TransformInfoObjectConfigAndManipulatorFactoryBase), target, optional :: j_transformInfoObjectConfigAndManipulatorFactoryInterface
    class(TransformInfoFactoryInterface), target, optional :: j_transformInfoFactoryInterface
    class(TransformInfoEntity), pointer :: jresult
    class(LogUtil), pointer :: j_logUtil
    class(CommonStrings), pointer :: j_commonStrings
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_logUtil => LogUtil_jm_getInstance_0()
        continue ! try
            jresult => TransformInfoEntity_jnew_3(j_transformInfoObjectConfigGeneratorFactoryInterface, j_transformInfoObjectConfigAndManipulatorFactoryInterface, j_transformInfoFactoryInterface)
            return
  end function
end module TransformInfoEntityFactory_m

