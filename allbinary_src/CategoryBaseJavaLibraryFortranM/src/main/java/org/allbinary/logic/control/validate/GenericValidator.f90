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
module GenericValidator_m
  use JR_m
  use Document_m
  use Node_m
  use ValidatorBase_m
  implicit none

  type, extends(ValidatorBase) :: GenericValidator
  contains
    procedure :: jm_toValidationInfoDoc_0 => GenericValidator_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => GenericValidator_jm_toValidationInfoNode_1
  end type


contains

  function GenericValidator_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GenericValidator), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GenericValidator)
      jresult => object
    end select
  end function

  recursive function GenericValidator_jnew_0() result(this)
    class(GenericValidator), pointer :: this
    allocate(this)
    this%jclass = 'GenericValidator'
        continue
  end function

  recursive function GenericValidator_jm_toValidationInfoDoc_0(this) result(jresult)
    class(GenericValidator), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function GenericValidator_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(GenericValidator), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function
end module GenericValidator_m

function GenericValidator_jnew_0_jext() result(this)
  use GenericValidator_m, only: JObject, GenericValidator_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => GenericValidator_jnew_0()
end function

