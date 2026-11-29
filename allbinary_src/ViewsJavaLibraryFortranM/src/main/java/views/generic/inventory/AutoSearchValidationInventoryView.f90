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
! package views.generic.inventory
module AutoSearchValidationInventoryView_m
  use JR_m
  use SearchRequest_m
  use Document_m
  use Node_m
  use Boolean_m
  use InventorySearch_m
  implicit none

  type, extends(InventorySearch) :: AutoSearchValidationInventoryView
  contains
    procedure :: jm_isValid_0 => AutoSearchValidationInventoryView_jm_isValid_0
    procedure :: jm_toValidationInfoDoc_0 => AutoSearchValidationInventoryView_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => AutoSearchValidationInventoryView_jm_toValidationInfoNode_1
    procedure :: jm_validationInfo_0 => AutoSearchValidationInventoryView_jm_validationInfo_0
  end type


contains

  function AutoSearchValidationInventoryView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AutoSearchValidationInventoryView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AutoSearchValidationInventoryView)
      jresult => object
    end select
  end function

  recursive function AutoSearchValidationInventoryView_jnew_1(j_searchRequest) result(this)
    class(SearchRequest), target, optional :: j_searchRequest
    class(AutoSearchValidationInventoryView), pointer :: this
    allocate(this)
    this%jclass = 'AutoSearchValidationInventoryView'
        continue ! super()
  end function

  recursive function AutoSearchValidationInventoryView_jm_isValid_0(this) result(jresult)
    class(AutoSearchValidationInventoryView), target :: this
    logical :: jresult
        jresult = .true.
        return
  end function

  recursive function AutoSearchValidationInventoryView_jm_toValidationInfoDoc_0(this) result(jresult)
    class(AutoSearchValidationInventoryView), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function AutoSearchValidationInventoryView_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(AutoSearchValidationInventoryView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function AutoSearchValidationInventoryView_jm_validationInfo_0(this) result(jresult)
    class(AutoSearchValidationInventoryView), target :: this
    character(len=:), allocatable :: jresult
        jresult = null()
        return
  end function
end module AutoSearchValidationInventoryView_m

