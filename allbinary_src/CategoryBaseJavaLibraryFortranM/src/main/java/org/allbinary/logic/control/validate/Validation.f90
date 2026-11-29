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
! package org.allbinary.logic.control.validate
module Validation_m
  use JR_m
  use CommonStrings_m
  use Document_m
  use Node_m
  use Boolean_m
  use ValidationInterface_m
  implicit none

  type, extends(ValidationInterface) :: Validation
    class(CommonStrings), pointer :: f_commonStrings => null()
  contains
    procedure :: jm_isValid_0 => Validation_jm_isValid_0
    procedure :: jm_toValidationInfoNode_1 => Validation_jm_toValidationInfoNode_1
    procedure :: jm_toValidationInfoDoc_0 => Validation_jm_toValidationInfoDoc_0
    procedure :: jm_validationInfo_0 => Validation_jm_validationInfo_0
  end type


contains

  function Validation_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(Validation), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (Validation)
      jresult => object
    end select
  end function

  function Validation_jnew_0() result(this)
    class(Validation), pointer :: this
    allocate(this)
    this%jclass = 'Validation'
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
  end function

  recursive function Validation_jm_isValid_0(this) result(jresult)
    class(Validation), target :: this
    logical :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function Validation_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(Validation), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function Validation_jm_toValidationInfoDoc_0(this) result(jresult)
    class(Validation), target :: this
    class(Document), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function Validation_jm_validationInfo_0(this) result(jresult)
    class(Validation), target :: this
    character(len=:), allocatable :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function
end module Validation_m

