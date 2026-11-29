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
module UpdateValidationStoreFrontView_m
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

  type, extends(StoreFrontComponent) :: UpdateValidationStoreFrontView
  contains
    procedure :: jm_isValid_0 => UpdateValidationStoreFrontView_jm_isValid_0
    procedure :: jm_validationInfo_0 => UpdateValidationStoreFrontView_jm_validationInfo_0
    procedure :: jm_toValidationInfoDoc_0 => UpdateValidationStoreFrontView_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => UpdateValidationStoreFrontView_jm_toValidationInfoNode_1
    procedure :: jm_getTransformInfoInterface_0 => UpdateValidationStoreFrontView_jm_getTransformInfoInterface_0
  end type

  ! UpdateValidationStoreFrontView used as a ValidationComponentInterface
  type, extends(ValidationComponentInterface) :: UpdateValidationStoreFrontView_jas_ValidationComponentInterface
    class(UpdateValidationStoreFrontView), pointer :: jtarget => null()
  end type


contains

  function UpdateValidationStoreFrontView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(UpdateValidationStoreFrontView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (UpdateValidationStoreFrontView)
      jresult => object
    class is (UpdateValidationStoreFrontView_jas_ValidationComponentInterface)
      jresult => object%jtarget
    end select
  end function

  function UpdateValidationStoreFrontView_jas_ValidationComponent_26137f8d(object) result(jresult)
    class(UpdateValidationStoreFrontView), target :: object
    class(UpdateValidationStoreFrontView_jas_ValidationComponentInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'UpdateValidationStoreFrontView'
    jresult%jtarget => object
  end function

  recursive function UpdateValidationStoreFrontView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(UpdateValidationStoreFrontView), pointer :: this
    allocate(this)
    this%jclass = 'UpdateValidationStoreFrontView'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! super()
  end function

  recursive function UpdateValidationStoreFrontView_jm_isValid_0(this) result(jresult)
    class(UpdateValidationStoreFrontView), target :: this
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
            if (JR_same(this%f_newStoreFrontInterface%jm_isValid_0(), .false.)) then
                j_valid = .false.
            end if
            if ((.not. associated(StoreFrontFactory_jm_getInstance_1(this%f_newStoreFrontInterface%jm_getName_0())))) then
                j_valid = .false.
            end if
            jresult = j_valid
            return
  end function

  recursive function UpdateValidationStoreFrontView_jm_validationInfo_0(this) result(jresult)
    class(UpdateValidationStoreFrontView), target :: this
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
            if (JR_same(this%f_newStoreFrontInterface%jm_isValid_0(), .false.)) then
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_newStoreFrontInterface%jm_validationInfo_0())
            end if
            if ((.not. associated(StoreFrontFactory_jm_getInstance_1(this%f_newStoreFrontInterface%jm_getName_0())))) then
                jdiscardRef => j_stringBuffer%jm_append_1('Store does not exist<br>')
            end if
            jresult = j_stringBuffer%jm_toString_0()
            return
  end function

  recursive function UpdateValidationStoreFrontView_jm_toValidationInfoDoc_0(this) result(jresult)
    class(UpdateValidationStoreFrontView), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function UpdateValidationStoreFrontView_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(UpdateValidationStoreFrontView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function UpdateValidationStoreFrontView_jm_getTransformInfoInterface_0(this) result(jresult)
    class(UpdateValidationStoreFrontView), target :: this
    class(TransformInfoInterface), pointer :: jresult
        jresult => this%StoreFrontComponent%jm_getTransformInfoInterface_0()
        return
  end function
end module UpdateValidationStoreFrontView_m

