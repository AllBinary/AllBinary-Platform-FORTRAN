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
! package org.allbinary.logic.visual.transform.info.objectConfig
module TransformInfoObjectConfigAndManipulatorFactoryBase_m
  use JR_m
  use AbPath_m
  use AbeClientInformationInterface_m
  use TransformInfoInterface_m
  use CommonStrings_m
  use Document_m
  use TransformInfoObjectConfigAndManipulatorFactoryInterface_m
  use TransformInfoObjectConfigInterface_m
  implicit none

  type, extends(TransformInfoObjectConfigAndManipulatorFactoryInterface) :: TransformInfoObjectConfigAndManipulatorFactoryBase
    class(CommonStrings), pointer :: f_commonStrings => null()
  contains
    procedure :: jm_getInstance_3 => TransformInfoObjectConfigAndManipulatorFactoryBase_jm__b82cd3b9
    procedure :: jm_getInstance_2 => TransformInfoObjectConfigAndManipulatorFactoryBase_jm__b82cd3b8
    procedure :: jm_getInstance_3b => TransformInfoObjectConfigAndManipulatorFactoryBase_jm__4d6da3c9
  end type


contains

  function TransformInfoObjectConfigAndManipulatorFactoryBase_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TransformInfoObjectConfigAndManipulatorFactoryBase), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TransformInfoObjectConfigAndManipulatorFactoryBase)
      jresult => object
    end select
  end function

  function TransformInfoObjectConfigAndManipulatorFactoryBase_jnew_0() result(this)
    class(TransformInfoObjectConfigAndManipulatorFactoryBase), pointer :: this
    allocate(this)
    this%jclass = 'TransformInfoObjectConfigAndManipulatorFactoryBase'
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
  end function

  recursive function TransformInfoObjectConfigAndManipulatorFactoryBase_jm__b82cd3b9(this, j_abeClientInformation, j_transformInfoInterface, j_objectConfigFileAbPath) result(jresult)
    class(TransformInfoObjectConfigAndManipulatorFactoryBase), target :: this
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(AbPath), target, optional :: j_objectConfigFileAbPath
    class(TransformInfoObjectConfigInterface), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function TransformInfoObjectConfigAndManipulatorFactoryBase_jm__b82cd3b8(this, j_abeClientInformation, j_transformInfoInterface) result(jresult)
    class(TransformInfoObjectConfigAndManipulatorFactoryBase), target :: this
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(TransformInfoObjectConfigInterface), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function TransformInfoObjectConfigAndManipulatorFactoryBase_jm__4d6da3c9(this, j_abeClientInformation, j_transformInfoInterface, j_document) result(jresult)
    class(TransformInfoObjectConfigAndManipulatorFactoryBase), target :: this
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(Document), target, optional :: j_document
    class(TransformInfoObjectConfigInterface), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function
end module TransformInfoObjectConfigAndManipulatorFactoryBase_m

