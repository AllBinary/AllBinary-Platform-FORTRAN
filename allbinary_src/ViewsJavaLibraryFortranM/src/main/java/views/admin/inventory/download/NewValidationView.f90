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
! package views.admin.inventory.download
module NewValidationView_m
  use JR_m
  use BasicItem_m
  use ItemInterface_m
  use DownloadableItem_m
  use ValidationComponentInterface_m
  use StringUtil_m
  use TransformInfoInterface_m
  use Document_m
  use Node_m
  use Boolean_m
  use DownloadableInventoryItemView_m
  implicit none

  type, extends(DownloadableInventoryItemView) :: NewValidationView
  contains
    procedure :: jm_isValid_0 => NewValidationView_jm_isValid_0
    procedure :: jm_toValidationInfoDoc_0 => NewValidationView_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => NewValidationView_jm_toValidationInfoNode_1
    procedure :: jm_validationInfo_0 => NewValidationView_jm_validationInfo_0
    procedure :: jm_getTransformInfoInterface_0 => NewValidationView_jm_getTransformInfoInterface_0
  end type

  ! NewValidationView used as a ValidationComponentInterface
  type, extends(ValidationComponentInterface) :: NewValidationView_jas_ValidationComponentInterface
    class(NewValidationView), pointer :: jtarget => null()
  end type


contains

  function NewValidationView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(NewValidationView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (NewValidationView)
      jresult => object
    class is (NewValidationView_jas_ValidationComponentInterface)
      jresult => object%jtarget
    end select
  end function

  function NewValidationView_jas_ValidationComponentInterface_jnew(object) result(jresult)
    class(NewValidationView), target :: object
    class(NewValidationView_jas_ValidationComponentInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'NewValidationView'
    jresult%jtarget => object
  end function

  recursive function NewValidationView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(NewValidationView), pointer :: this
    class(StringUtil), pointer :: jtemp1
    allocate(this)
    this%jclass = 'NewValidationView'
        jtemp1 => StringUtil_jm_getInstance_0()
        continue ! super()
        this%f_itemInterface => ItemInterface_jcast(BasicItem_jnew_0())
        this%f_downloadableItem => DownloadableItem_jnew_1(this%f_itemInterface%jm_getId_0())
  end function

  recursive function NewValidationView_jm_isValid_0(this) result(jresult)
    class(NewValidationView), target :: this
    logical :: jresult
        continue ! try
            jresult = .true.
            return
  end function

  recursive function NewValidationView_jm_toValidationInfoDoc_0(this) result(jresult)
    class(NewValidationView), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function NewValidationView_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(NewValidationView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function NewValidationView_jm_validationInfo_0(this) result(jresult)
    class(NewValidationView), target :: this
    character(len=:), allocatable :: jresult
        jresult = 'Error Creating New Downloadable Item'
        return
  end function

  recursive function NewValidationView_jm_getTransformInfoInterface_0(this) result(jresult)
    class(NewValidationView), target :: this
    class(TransformInfoInterface), pointer :: jresult
        jresult => this%DownloadableInventoryItemView%jm_getTransformInfoInterface_0()
        return
  end function
end module NewValidationView_m

