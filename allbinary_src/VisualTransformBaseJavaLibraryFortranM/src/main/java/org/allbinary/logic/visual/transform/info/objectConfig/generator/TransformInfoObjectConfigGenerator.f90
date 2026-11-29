! 
! AllBinary Open License Version 1 
! Copyright (c) 2025 AllBinary 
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
module TransformInfoObjectConfigGenerator_m
  use JR_m
  use CommonStrings_m
  use TransformInfoObjectConfigGeneratorInterface_m
  implicit none

  type, extends(TransformInfoObjectConfigGeneratorInterface) :: TransformInfoObjectConfigGenerator
    class(CommonStrings), pointer :: f_commonStrings => null()
  contains
    procedure :: jm_process_1 => TransformInfoObjectConfigGenerator_jm_process_1
  end type


contains

  function TransformInfoObjectConfigGenerator_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TransformInfoObjectConfigGenerator), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TransformInfoObjectConfigGenerator)
      jresult => object
    end select
  end function

  function TransformInfoObjectConfigGenerator_jnew_0() result(this)
    class(TransformInfoObjectConfigGenerator), pointer :: this
    allocate(this)
    this%jclass = 'TransformInfoObjectConfigGenerator'
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
  end function

  recursive function TransformInfoObjectConfigGenerator_jm_process_1(this, j_input) result(jresult)
    class(TransformInfoObjectConfigGenerator), target :: this
    character(len=*), intent(in) :: j_input
    character(len=:), allocatable :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function
end module TransformInfoObjectConfigGenerator_m

