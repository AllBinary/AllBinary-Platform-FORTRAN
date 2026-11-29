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
module TransformInfoHttpStoreNoManipulation_m
  use JR_m
  use HashMap_m
  use TransformInfoObjectConfigNoManipulationFactory_m
  use TransformInfoHttpStore_m
  implicit none

  type, extends(TransformInfoHttpStore) :: TransformInfoHttpStoreNoManipulation
  contains
    procedure :: jm_setObjectConfigFile_1 => TransformInfoHttpStoreNoManipulation_jm_setObjectConfigFile_1
    procedure :: jm_setObjectConfig_1 => TransformInfoHttpStoreNoManipulation_jm_setObjectConfig_1
  end type


contains

  function TransformInfoHttpStoreNoManipulation_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TransformInfoHttpStoreNoManipulation), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TransformInfoHttpStoreNoManipulation)
      jresult => object
    end select
  end function

  recursive function TransformInfoHttpStoreNoManipulation_jnew_2(j_propertiesHashMap, j_pageContext) result(this)
    class(HashMap), target, optional :: j_propertiesHashMap
    class(PageContext), target, optional :: j_pageContext
    class(TransformInfoHttpStoreNoManipulation), pointer :: this
    allocate(this)
    this%jclass = 'TransformInfoHttpStoreNoManipulation'
        continue ! super()
  end function

  recursive subroutine TransformInfoHttpStoreNoManipulation_jm_setObjectConfigFile_1(this, j_value)
    class(TransformInfoHttpStoreNoManipulation), target :: this
    character(len=*), intent(in) :: j_value
    class(TransformInfoObjectConfigNoManipulationFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_setObjectConfigFileName_1(j_value)
        jtemp1 => TransformInfoObjectConfigNoManipulationFactory_jm_getInstance_0()
        call this%jm_setObjectConfigInterface_1(jtemp1%jm_getInstance_2(this, this%jm_getObjectConfigFilePath_0()))
  end subroutine

  recursive subroutine TransformInfoHttpStoreNoManipulation_jm_setObjectConfig_1(this, j_value)
    class(TransformInfoHttpStoreNoManipulation), target :: this
    character(len=*), intent(in) :: j_value
        error stop JR_toString(JR_newJObject('Exception'))
  end subroutine
end module TransformInfoHttpStoreNoManipulation_m

