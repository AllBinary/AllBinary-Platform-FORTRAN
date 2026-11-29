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
! package org.allbinary.logic.visual.transform.info.objectConfig
module TransformInfoObjectConfigAndManipulatorFactoryInterface_m
  use JR_m
  use AbPath_m
  use AbeClientInformationInterface_m
  use TransformInfoInterface_m
  use Document_m
  use TransformInfoObjectConfigInterface_m
  implicit none

  type, extends(JObject) :: TransformInfoObjectConfigAndManipulatorFactoryInterface
  contains
    procedure :: jm_getInstance_3 => TransformInfoObjectConfigAndManipulatorFactoryInterfac_b14be141
    procedure :: jm_getInstance_2 => TransformInfoObjectConfigAndManipulatorFactoryInterfac_b14be140
    procedure :: jm_getInstance_3b => TransformInfoObjectConfigAndManipulatorFactoryInterfac_78304741
  end type


contains

  function TransformInfoObjectConfigAndManipulatorFactoryInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TransformInfoObjectConfigAndManipulatorFactoryInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TransformInfoObjectConfigAndManipulatorFactoryInterface)
      jresult => object
    end select
  end function

  function TransformInfoObjectConfigAndManipulatorFactoryInterface_jnew_0() result(this)
    class(TransformInfoObjectConfigAndManipulatorFactoryInterface), pointer :: this
    allocate(this)
    this%jclass = 'TransformInfoObjectConfigAndManipulatorFactoryInterface'
  end function

  recursive function TransformInfoObjectConfigAndManipulatorFactoryInterfac_b14be141(this, j_abeClientInformation, j_transformInfoInterface, j_objectConfigFileAbPath) result(jresult)
    class(TransformInfoObjectConfigAndManipulatorFactoryInterface), target :: this
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(AbPath), target, optional :: j_objectConfigFileAbPath
    class(TransformInfoObjectConfigInterface), pointer :: jresult
    error stop 'AbstractMethodError: TransformInfoObjectConfigAndManipulatorFactoryInterface.getInstance'
  end function

  recursive function TransformInfoObjectConfigAndManipulatorFactoryInterfac_b14be140(this, j_abeClientInformation, j_transformInfoInterface) result(jresult)
    class(TransformInfoObjectConfigAndManipulatorFactoryInterface), target :: this
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(TransformInfoObjectConfigInterface), pointer :: jresult
    error stop 'AbstractMethodError: TransformInfoObjectConfigAndManipulatorFactoryInterface.getInstance'
  end function

  recursive function TransformInfoObjectConfigAndManipulatorFactoryInterfac_78304741(this, j_abeClientInformation, j_transformInfoInterface, j_document) result(jresult)
    class(TransformInfoObjectConfigAndManipulatorFactoryInterface), target :: this
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(Document), target, optional :: j_document
    class(TransformInfoObjectConfigInterface), pointer :: jresult
    error stop 'AbstractMethodError: TransformInfoObjectConfigAndManipulatorFactoryInterface.getInstance'
  end function
end module TransformInfoObjectConfigAndManipulatorFactoryInterface_m

