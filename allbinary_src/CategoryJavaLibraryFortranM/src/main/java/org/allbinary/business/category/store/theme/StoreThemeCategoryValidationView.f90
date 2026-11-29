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
! package org.allbinary.business.category.store.theme
module StoreThemeCategoryValidationView_m
  use JR_m
  use ValidationInterface_m
  use Document_m
  use Node_m
  use Boolean_m
  use StoreThemeCategoryView_m
  use StoreThemeCategoryInterface_m
  implicit none

  type, extends(StoreThemeCategoryView) :: StoreThemeCategoryValidationView
  contains
    procedure :: jm_isValid_0 => StoreThemeCategoryValidationView_jm_isValid_0
    procedure :: jm_toValidationInfoDoc_0 => StoreThemeCategoryValidationView_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => StoreThemeCategoryValidationView_jm_toValidationInfoNode_1
    procedure :: jm_validationInfo_0 => StoreThemeCategoryValidationView_jm_validationInfo_0
  end type

  ! StoreThemeCategoryValidationView used as a ValidationInterface
  type, extends(ValidationInterface) :: StoreThemeCategoryValidationView_jas_ValidationInterface
    class(StoreThemeCategoryValidationView), pointer :: jtarget => null()
  contains
    procedure :: jm_isValid_0 => StoreThemeCategoryValidationView_jas_ValidationInterfa_d98c4f84
    procedure :: jm_toValidationInfoDoc_0 => StoreThemeCategoryValidationView_jas_ValidationInterfa_caa345c8
    procedure :: jm_toValidationInfoNode_1 => StoreThemeCategoryValidationView_jas_ValidationInterfa_9ad67a35
    procedure :: jm_validationInfo_0 => StoreThemeCategoryValidationView_jas_ValidationInterfa_96c25837
  end type


contains

  function StoreThemeCategoryValidationView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StoreThemeCategoryValidationView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StoreThemeCategoryValidationView)
      jresult => object
    class is (StoreThemeCategoryValidationView_jas_ValidationInterface)
      jresult => object%jtarget
    end select
  end function

  function StoreThemeCategoryValidationView_jas_ValidationInterface_jnew(object) result(jresult)
    class(StoreThemeCategoryValidationView), target :: object
    class(StoreThemeCategoryValidationView_jas_ValidationInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'StoreThemeCategoryValidationView'
    jresult%jtarget => object
  end function

  recursive function StoreThemeCategoryValidationView_jas_ValidationInterfa_d98c4f84(this) result(jresult)
    class(StoreThemeCategoryValidationView_jas_ValidationInterface), target :: this
    logical :: jresult
    jresult = this%jtarget%jm_isValid_0()
  end function

  recursive function StoreThemeCategoryValidationView_jas_ValidationInterfa_caa345c8(this) result(jresult)
    class(StoreThemeCategoryValidationView_jas_ValidationInterface), target :: this
    class(Document), pointer :: jresult
    jresult => this%jtarget%jm_toValidationInfoDoc_0()
  end function

  recursive function StoreThemeCategoryValidationView_jas_ValidationInterfa_9ad67a35(this, j_document) result(jresult)
    class(StoreThemeCategoryValidationView_jas_ValidationInterface), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    jresult => this%jtarget%jm_toValidationInfoNode_1(j_document)
  end function

  recursive function StoreThemeCategoryValidationView_jas_ValidationInterfa_96c25837(this) result(jresult)
    class(StoreThemeCategoryValidationView_jas_ValidationInterface), target :: this
    character(len=:), allocatable :: jresult
    jresult = this%jtarget%jm_validationInfo_0()
  end function

  recursive function StoreThemeCategoryValidationView_jnew_1(j_categoryInterface) result(this)
    class(StoreThemeCategoryInterface), target, optional :: j_categoryInterface
    class(StoreThemeCategoryValidationView), pointer :: this
    allocate(this)
    this%jclass = 'StoreThemeCategoryValidationView'
        continue ! super()
  end function

  recursive function StoreThemeCategoryValidationView_jm_isValid_0(this) result(jresult)
    class(StoreThemeCategoryValidationView), target :: this
    logical :: jresult
        jresult = .true.
        return
  end function

  recursive function StoreThemeCategoryValidationView_jm_toValidationInfoDoc_0(this) result(jresult)
    class(StoreThemeCategoryValidationView), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function StoreThemeCategoryValidationView_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(StoreThemeCategoryValidationView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function StoreThemeCategoryValidationView_jm_validationInfo_0(this) result(jresult)
    class(StoreThemeCategoryValidationView), target :: this
    character(len=:), allocatable :: jresult
        jresult = 'Error'
        return
  end function
end module StoreThemeCategoryValidationView_m

