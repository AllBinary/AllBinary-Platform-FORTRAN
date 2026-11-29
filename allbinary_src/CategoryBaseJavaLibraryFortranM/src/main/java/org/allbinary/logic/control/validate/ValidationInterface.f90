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
! package org.allbinary.logic.control.validate
module ValidationInterface_m
  use JR_m
  use Document_m
  use Node_m
  use Boolean_m
  implicit none

  type, extends(JObject) :: ValidationInterface
  contains
    procedure :: jm_isValid_0 => ValidationInterface_jm_isValid_0
    procedure :: jm_toValidationInfoNode_1 => ValidationInterface_jm_toValidationInfoNode_1
    procedure :: jm_toValidationInfoDoc_0 => ValidationInterface_jm_toValidationInfoDoc_0
    procedure :: jm_validationInfo_0 => ValidationInterface_jm_validationInfo_0
  end type


contains

  function ValidationInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ValidationInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ValidationInterface)
      jresult => object
    end select
  end function

  function ValidationInterface_jnew_0() result(this)
    class(ValidationInterface), pointer :: this
    allocate(this)
    this%jclass = 'ValidationInterface'
  end function

  recursive function ValidationInterface_jm_isValid_0(this) result(jresult)
    class(ValidationInterface), target :: this
    logical :: jresult
    error stop 'AbstractMethodError: ValidationInterface.isValid'
  end function

  recursive function ValidationInterface_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(ValidationInterface), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    error stop 'AbstractMethodError: ValidationInterface.toValidationInfoNode'
  end function

  recursive function ValidationInterface_jm_toValidationInfoDoc_0(this) result(jresult)
    class(ValidationInterface), target :: this
    class(Document), pointer :: jresult
    error stop 'AbstractMethodError: ValidationInterface.toValidationInfoDoc'
  end function

  recursive function ValidationInterface_jm_validationInfo_0(this) result(jresult)
    class(ValidationInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: ValidationInterface.validationInfo'
  end function
end module ValidationInterface_m

