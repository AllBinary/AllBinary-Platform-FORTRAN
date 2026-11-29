! 
! AllBinary Open License Version 1 
! Copyright (c) 2002 AllBinary 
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
! package org.allbinary.data.tables.generator
module IdGeneratorEntityFactory_m
  use JR_m
  use LogUtil_m
  use CommonStrings_m
  use IdGeneratorEntity_m
  use IdGeneratorEntityInterface_m
  implicit none

  type, extends(JObject) :: IdGeneratorEntityFactory
  end type


contains

  function IdGeneratorEntityFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(IdGeneratorEntityFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (IdGeneratorEntityFactory)
      jresult => object
    end select
  end function

  recursive function IdGeneratorEntityFactory_jnew_0() result(this)
    class(IdGeneratorEntityFactory), pointer :: this
    allocate(this)
    this%jclass = 'IdGeneratorEntityFactory'
        continue
  end function

  recursive function IdGeneratorEntityFactory_jm_getInstance_0() result(jresult)
    class(IdGeneratorEntityInterface), pointer :: jresult
    class(LogUtil), pointer :: j_logUtil
    class(CommonStrings), pointer :: j_commonStrings
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jresult => IdGeneratorEntityInterface_jcast(IdGeneratorEntity_jnew_0())
            return
  end function
end module IdGeneratorEntityFactory_m

