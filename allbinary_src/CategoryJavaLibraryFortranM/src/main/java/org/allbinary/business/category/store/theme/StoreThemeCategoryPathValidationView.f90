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
module StoreThemeCategoryPathValidationView_m
  use JR_m
  use ValidationInterface_m
  use Document_m
  use Node_m
  use Boolean_m
  use StoreThemeCategoryPathView_m
  use StoreThemeCategoryInterface_m
  implicit none

  type, extends(StoreThemeCategoryPathView) :: StoreThemeCategoryPathValidationView
  contains
    procedure :: jm_isValid_0 => StoreThemeCategoryPathValidationView_jm_isValid_0
    procedure :: jm_toValidationInfoDoc_0 => StoreThemeCategoryPathValidationView_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => StoreThemeCategoryPathValidationView_jm_toValidationInfoNode_1
    procedure :: jm_validationInfo_0 => StoreThemeCategoryPathValidationView_jm_validationInfo_0
  end type

  ! StoreThemeCategoryPathValidationView used as a ValidationInterface
  type, extends(ValidationInterface) :: StoreThemeCategoryPathValidationView_jas_ValidationInterface
    class(StoreThemeCategoryPathValidationView), pointer :: jtarget => null()
  contains
    procedure :: jm_isValid_0 => StoreThemeCategoryPathValidationView_jas_ValidationInt_70f1b61f
    procedure :: jm_toValidationInfoDoc_0 => StoreThemeCategoryPathValidationView_jas_ValidationInt_10749be3
    procedure :: jm_toValidationInfoNode_1 => StoreThemeCategoryPathValidationView_jas_ValidationInt_0f2fe77a
    procedure :: jm_validationInfo_0 => StoreThemeCategoryPathValidationView_jas_ValidationInt_70f45d3c
  end type


contains

  function StoreThemeCategoryPathValidationView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StoreThemeCategoryPathValidationView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StoreThemeCategoryPathValidationView)
      jresult => object
    class is (StoreThemeCategoryPathValidationView_jas_ValidationInterface)
      jresult => object%jtarget
    end select
  end function

  function StoreThemeCategoryPathValidationView_jas_ValidationInt_d147a2ee(object) result(jresult)
    class(StoreThemeCategoryPathValidationView), target :: object
    class(StoreThemeCategoryPathValidationView_jas_ValidationInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'StoreThemeCategoryPathValidationView'
    jresult%jtarget => object
  end function

  recursive function StoreThemeCategoryPathValidationView_jas_ValidationInt_70f1b61f(this) result(jresult)
    class(StoreThemeCategoryPathValidationView_jas_ValidationInterface), target :: this
    logical :: jresult
    jresult = this%jtarget%jm_isValid_0()
  end function

  recursive function StoreThemeCategoryPathValidationView_jas_ValidationInt_10749be3(this) result(jresult)
    class(StoreThemeCategoryPathValidationView_jas_ValidationInterface), target :: this
    class(Document), pointer :: jresult
    jresult => this%jtarget%jm_toValidationInfoDoc_0()
  end function

  recursive function StoreThemeCategoryPathValidationView_jas_ValidationInt_0f2fe77a(this, j_document) result(jresult)
    class(StoreThemeCategoryPathValidationView_jas_ValidationInterface), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    jresult => this%jtarget%jm_toValidationInfoNode_1(j_document)
  end function

  recursive function StoreThemeCategoryPathValidationView_jas_ValidationInt_70f45d3c(this) result(jresult)
    class(StoreThemeCategoryPathValidationView_jas_ValidationInterface), target :: this
    character(len=:), allocatable :: jresult
    jresult = this%jtarget%jm_validationInfo_0()
  end function

  recursive function StoreThemeCategoryPathValidationView_jnew_1(j_categoryInterface) result(this)
    class(StoreThemeCategoryInterface), target, optional :: j_categoryInterface
    class(StoreThemeCategoryPathValidationView), pointer :: this
    allocate(this)
    this%jclass = 'StoreThemeCategoryPathValidationView'
        continue ! super()
  end function

  recursive function StoreThemeCategoryPathValidationView_jm_isValid_0(this) result(jresult)
    class(StoreThemeCategoryPathValidationView), target :: this
    logical :: jresult
        jresult = .true.
        return
  end function

  recursive function StoreThemeCategoryPathValidationView_jm_toValidationInfoDoc_0(this) result(jresult)
    class(StoreThemeCategoryPathValidationView), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function StoreThemeCategoryPathValidationView_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(StoreThemeCategoryPathValidationView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function StoreThemeCategoryPathValidationView_jm_validationInfo_0(this) result(jresult)
    class(StoreThemeCategoryPathValidationView), target :: this
    character(len=:), allocatable :: jresult
        jresult = 'Error'
        return
  end function
end module StoreThemeCategoryPathValidationView_m

