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
! package org.allbinary.input.automation.module.generic.configuration.profile
module GenericProfileDataWorkerTypeInterface_m
  use JR_m
  use Document_m
  use Node_m
  implicit none

  type, extends(JObject) :: GenericProfileDataWorkerTypeInterface
  contains
    procedure :: jm_getName_0 => GenericProfileDataWorkerTypeInterface_jm_getName_0
    procedure :: jm_setName_1 => GenericProfileDataWorkerTypeInterface_jm_setName_1
    procedure :: jm_toString_0 => GenericProfileDataWorkerTypeInterface_jm_toString_0
    procedure :: jm_toXmlNode_1 => GenericProfileDataWorkerTypeInterface_jm_toXmlNode_1
  end type


contains

  function GenericProfileDataWorkerTypeInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GenericProfileDataWorkerTypeInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GenericProfileDataWorkerTypeInterface)
      jresult => object
    end select
  end function

  function GenericProfileDataWorkerTypeInterface_jnew_0() result(this)
    class(GenericProfileDataWorkerTypeInterface), pointer :: this
    allocate(this)
    this%jclass = 'GenericProfileDataWorkerTypeInterface'
  end function

  recursive function GenericProfileDataWorkerTypeInterface_jm_getName_0(this) result(jresult)
    class(GenericProfileDataWorkerTypeInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: GenericProfileDataWorkerTypeInterface.getName'
  end function

  recursive subroutine GenericProfileDataWorkerTypeInterface_jm_setName_1(this, j_name)
    class(GenericProfileDataWorkerTypeInterface), target :: this
    character(len=*), intent(in) :: j_name
    error stop 'AbstractMethodError: GenericProfileDataWorkerTypeInterface.setName'
  end subroutine

  recursive function GenericProfileDataWorkerTypeInterface_jm_toString_0(this) result(jresult)
    class(GenericProfileDataWorkerTypeInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: GenericProfileDataWorkerTypeInterface.toString'
  end function

  recursive function GenericProfileDataWorkerTypeInterface_jm_toXmlNode_1(this, j_document) result(jresult)
    class(GenericProfileDataWorkerTypeInterface), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    error stop 'AbstractMethodError: GenericProfileDataWorkerTypeInterface.toXmlNode'
  end function
end module GenericProfileDataWorkerTypeInterface_m

