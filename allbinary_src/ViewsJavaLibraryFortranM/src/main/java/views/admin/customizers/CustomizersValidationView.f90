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
! package views.admin.customizers
module CustomizersValidationView_m
  use JR_m
  use LogUtil_m
  use ValidationComponentInterface_m
  use TransformInfoInterface_m
  use Document_m
  use Node_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Boolean_m
  use CustomizersView_m
  implicit none

  type, extends(CustomizersView) :: CustomizersValidationView
  contains
    procedure :: jm_isValid_0 => CustomizersValidationView_jm_isValid_0
    procedure :: jm_validationInfo_0 => CustomizersValidationView_jm_validationInfo_0
    procedure :: jm_toValidationInfoDoc_0 => CustomizersValidationView_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => CustomizersValidationView_jm_toValidationInfoNode_1
    procedure :: jm_getTransformInfoInterface_0 => CustomizersValidationView_jm_getTransformInfoInterface_0
  end type

  ! CustomizersValidationView used as a ValidationComponentInterface
  type, extends(ValidationComponentInterface) :: CustomizersValidationView_jas_ValidationComponentInterface
    class(CustomizersValidationView), pointer :: jtarget => null()
  end type


contains

  function CustomizersValidationView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CustomizersValidationView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CustomizersValidationView)
      jresult => object
    class is (CustomizersValidationView_jas_ValidationComponentInterface)
      jresult => object%jtarget
    end select
  end function

  function CustomizersValidationView_jas_ValidationComponentInterface_jnew(object) result(jresult)
    class(CustomizersValidationView), target :: object
    class(CustomizersValidationView_jas_ValidationComponentInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'CustomizersValidationView'
    jresult%jtarget => object
  end function

  recursive function CustomizersValidationView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(CustomizersValidationView), pointer :: this
    allocate(this)
    this%jclass = 'CustomizersValidationView'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! super()
  end function

  recursive function CustomizersValidationView_jm_isValid_0(this) result(jresult)
    class(CustomizersValidationView), target :: this
    logical :: jresult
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
            if ((this%f_customizersVector%jm_size_0() > 0)) then
                jresult = .true.
                return
            else
                jresult = .false.
            return
            end if
  end function

  recursive function CustomizersValidationView_jm_validationInfo_0(this) result(jresult)
    class(CustomizersValidationView), target :: this
    character(len=:), allocatable :: jresult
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
            jresult = 'No Customizers'
            return
  end function

  recursive function CustomizersValidationView_jm_toValidationInfoDoc_0(this) result(jresult)
    class(CustomizersValidationView), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function CustomizersValidationView_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(CustomizersValidationView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function CustomizersValidationView_jm_getTransformInfoInterface_0(this) result(jresult)
    class(CustomizersValidationView), target :: this
    class(TransformInfoInterface), pointer :: jresult
        jresult => this%CustomizersView%jm_getTransformInfoInterface_0()
        return
  end function
end module CustomizersValidationView_m

