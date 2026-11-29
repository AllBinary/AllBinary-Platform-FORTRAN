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
! package views.business.context.modules.storefront.customizer.includes.globals
module EditGlobalsValidationView_m
  use JR_m
  use LogUtil_m
  use ValidationComponentInterface_m
  use StringMaker_m
  use TransformInfoInterface_m
  use Document_m
  use Node_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Boolean_m
  use GlobalsView_m
  implicit none

  type, extends(GlobalsView) :: EditGlobalsValidationView
  contains
    procedure :: jm_isValid_0 => EditGlobalsValidationView_jm_isValid_0
    procedure :: jm_validationInfo_0 => EditGlobalsValidationView_jm_validationInfo_0
    procedure :: jm_toValidationInfoDoc_0 => EditGlobalsValidationView_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => EditGlobalsValidationView_jm_toValidationInfoNode_1
    procedure :: jm_getTransformInfoInterface_0 => EditGlobalsValidationView_jm_getTransformInfoInterface_0
  end type

  ! EditGlobalsValidationView used as a ValidationComponentInterface
  type, extends(ValidationComponentInterface) :: EditGlobalsValidationView_jas_ValidationComponentInterface
    class(EditGlobalsValidationView), pointer :: jtarget => null()
  end type


contains

  function EditGlobalsValidationView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(EditGlobalsValidationView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (EditGlobalsValidationView)
      jresult => object
    class is (EditGlobalsValidationView_jas_ValidationComponentInterface)
      jresult => object%jtarget
    end select
  end function

  function EditGlobalsValidationView_jas_ValidationComponentInterface_jnew(object) result(jresult)
    class(EditGlobalsValidationView), target :: object
    class(EditGlobalsValidationView_jas_ValidationComponentInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'EditGlobalsValidationView'
    jresult%jtarget => object
  end function

  recursive function EditGlobalsValidationView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(EditGlobalsValidationView), pointer :: this
    allocate(this)
    this%jclass = 'EditGlobalsValidationView'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! super()
  end function

  recursive function EditGlobalsValidationView_jm_isValid_0(this) result(jresult)
    class(EditGlobalsValidationView), target :: this
    logical :: jresult
    logical :: j_isValid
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
            j_isValid = .true.
            jresult = j_isValid
            return
  end function

  recursive function EditGlobalsValidationView_jm_validationInfo_0(this) result(jresult)
    class(EditGlobalsValidationView), target :: this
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
            jresult = j_stringBuffer%jm_toString_0()
            return
  end function

  recursive function EditGlobalsValidationView_jm_toValidationInfoDoc_0(this) result(jresult)
    class(EditGlobalsValidationView), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function EditGlobalsValidationView_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(EditGlobalsValidationView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function EditGlobalsValidationView_jm_getTransformInfoInterface_0(this) result(jresult)
    class(EditGlobalsValidationView), target :: this
    class(TransformInfoInterface), pointer :: jresult
        jresult => this%GlobalsView%jm_getTransformInfoInterface_0()
        return
  end function
end module EditGlobalsValidationView_m

