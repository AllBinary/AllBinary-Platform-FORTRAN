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
module AutoValidationInventoryView_m
  use JR_m
  use ValidationComponentInterface_m
  use TransformInfoInterface_m
  use Document_m
  use Node_m
  use Boolean_m
  use InventoryView_m
  implicit none

  type, extends(InventoryView) :: AutoValidationInventoryView
  contains
    procedure :: jm_isValid_0 => AutoValidationInventoryView_jm_isValid_0
    procedure :: jm_toValidationInfoDoc_0 => AutoValidationInventoryView_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => AutoValidationInventoryView_jm_toValidationInfoNode_1
    procedure :: jm_validationInfo_0 => AutoValidationInventoryView_jm_validationInfo_0
    procedure :: jm_getTransformInfoInterface_0 => AutoValidationInventoryView_jm_getTransformInfoInterface_0
  end type

  ! AutoValidationInventoryView used as a ValidationComponentInterface
  type, extends(ValidationComponentInterface) :: AutoValidationInventoryView_jas_ValidationComponentInterface
    class(AutoValidationInventoryView), pointer :: jtarget => null()
  end type


contains

  function AutoValidationInventoryView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AutoValidationInventoryView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AutoValidationInventoryView)
      jresult => object
    class is (AutoValidationInventoryView_jas_ValidationComponentInterface)
      jresult => object%jtarget
    end select
  end function

  function AutoValidationInventoryView_jas_ValidationComponentInt_b8b48bf7(object) result(jresult)
    class(AutoValidationInventoryView), target :: object
    class(AutoValidationInventoryView_jas_ValidationComponentInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'AutoValidationInventoryView'
    jresult%jtarget => object
  end function

  recursive function AutoValidationInventoryView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(AutoValidationInventoryView), pointer :: this
    allocate(this)
    this%jclass = 'AutoValidationInventoryView'
        continue ! super()
  end function

  recursive function AutoValidationInventoryView_jm_isValid_0(this) result(jresult)
    class(AutoValidationInventoryView), target :: this
    logical :: jresult
        jresult = .true.
        return
  end function

  recursive function AutoValidationInventoryView_jm_toValidationInfoDoc_0(this) result(jresult)
    class(AutoValidationInventoryView), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function AutoValidationInventoryView_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(AutoValidationInventoryView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function AutoValidationInventoryView_jm_validationInfo_0(this) result(jresult)
    class(AutoValidationInventoryView), target :: this
    character(len=:), allocatable :: jresult
        jresult = null()
        return
  end function

  recursive function AutoValidationInventoryView_jm_getTransformInfoInterface_0(this) result(jresult)
    class(AutoValidationInventoryView), target :: this
    class(TransformInfoInterface), pointer :: jresult
        jresult => this%InventoryView%jm_getTransformInfoInterface_0()
        return
  end function
end module AutoValidationInventoryView_m

