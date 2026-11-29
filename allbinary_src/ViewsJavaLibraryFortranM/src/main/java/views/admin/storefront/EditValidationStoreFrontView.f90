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
! package views.admin.storefront
module EditValidationStoreFrontView_m
  use JR_m
  use StoreFrontFactory_m
  use LogUtil_m
  use ValidationComponentInterface_m
  use StringMaker_m
  use TransformInfoInterface_m
  use Document_m
  use Node_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Boolean_m
  use StoreFrontComponent_m
  implicit none

  type, extends(StoreFrontComponent) :: EditValidationStoreFrontView
  contains
    procedure :: jm_isValid_0 => EditValidationStoreFrontView_jm_isValid_0
    procedure :: jm_validationInfo_0 => EditValidationStoreFrontView_jm_validationInfo_0
    procedure :: jm_toValidationInfoDoc_0 => EditValidationStoreFrontView_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => EditValidationStoreFrontView_jm_toValidationInfoNode_1
    procedure :: jm_getTransformInfoInterface_0 => EditValidationStoreFrontView_jm_getTransformInfoInterface_0
  end type

  ! EditValidationStoreFrontView used as a ValidationComponentInterface
  type, extends(ValidationComponentInterface) :: EditValidationStoreFrontView_jas_ValidationComponentInterface
    class(EditValidationStoreFrontView), pointer :: jtarget => null()
  end type


contains

  function EditValidationStoreFrontView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(EditValidationStoreFrontView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (EditValidationStoreFrontView)
      jresult => object
    class is (EditValidationStoreFrontView_jas_ValidationComponentInterface)
      jresult => object%jtarget
    end select
  end function

  function EditValidationStoreFrontView_jas_ValidationComponentIn_f5a3110e(object) result(jresult)
    class(EditValidationStoreFrontView), target :: object
    class(EditValidationStoreFrontView_jas_ValidationComponentInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'EditValidationStoreFrontView'
    jresult%jtarget => object
  end function

  recursive function EditValidationStoreFrontView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(EditValidationStoreFrontView), pointer :: this
    allocate(this)
    this%jclass = 'EditValidationStoreFrontView'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! super()
  end function

  recursive function EditValidationStoreFrontView_jm_isValid_0(this) result(jresult)
    class(EditValidationStoreFrontView), target :: this
    logical :: jresult
    logical :: j_valid
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_valid = .true.
            if (JR_same(this%f_newStoreFrontInterface%jm_isNameValid_0(), .false.)) then
                j_valid = .false.
            end if
            if ((.not. associated(StoreFrontFactory_jm_getInstance_1(this%f_newStoreFrontInterface%jm_getName_0())))) then
                j_valid = .false.
            end if
            this%f_newStoreFrontInterface => StoreFrontFactory_jm_getInstance_1(this%f_newStoreFrontInterface%jm_getName_0())
            jresult = j_valid
            return
  end function

  recursive function EditValidationStoreFrontView_jm_validationInfo_0(this) result(jresult)
    class(EditValidationStoreFrontView), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_stringBuffer => StringMaker_jnew_0()
            if (JR_same(this%f_newStoreFrontInterface%jm_isNameValid_0(), .false.)) then
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_newStoreFrontInterface%jm_nameValidationInfo_0())
            end if
            if ((.not. associated(StoreFrontFactory_jm_getInstance_1(this%f_newStoreFrontInterface%jm_getName_0())))) then
                jdiscardRef => j_stringBuffer%jm_append_1((this%f_newStoreFrontInterface // ' does not exist.<br>'))
            end if
            jresult = 'Unkown Error'
            return
  end function

  recursive function EditValidationStoreFrontView_jm_toValidationInfoDoc_0(this) result(jresult)
    class(EditValidationStoreFrontView), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function EditValidationStoreFrontView_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(EditValidationStoreFrontView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function EditValidationStoreFrontView_jm_getTransformInfoInterface_0(this) result(jresult)
    class(EditValidationStoreFrontView), target :: this
    class(TransformInfoInterface), pointer :: jresult
        jresult => this%StoreFrontComponent%jm_getTransformInfoInterface_0()
        return
  end function
end module EditValidationStoreFrontView_m

