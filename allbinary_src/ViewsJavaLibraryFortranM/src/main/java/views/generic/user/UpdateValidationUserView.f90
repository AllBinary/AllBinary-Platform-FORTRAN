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
! package views.generic.user
module UpdateValidationUserView_m
  use JR_m
  use NewUserFactory_m
  use UserInterface_m
  use UserEntityFactory_m
  use LogUtil_m
  use ValidationComponentInterface_m
  use StringMaker_m
  use TransformInfoInterface_m
  use Document_m
  use Node_m
  use HttpStoreComponentView_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use ValidationOnlyTempUtil_m
  use Boolean_m
  use UserEntity_m
  implicit none

  type, extends(HttpStoreComponentView) :: UpdateValidationUserView
    class(UserInterface), pointer :: f_user => null()
  contains
    procedure :: jm_isValid_0 => UpdateValidationUserView_jm_isValid_0
    procedure :: jm_validationInfo_0 => UpdateValidationUserView_jm_validationInfo_0
    procedure :: jm_toValidationInfoDoc_0 => UpdateValidationUserView_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => UpdateValidationUserView_jm_toValidationInfoNode_1
    procedure :: jm_view_0 => UpdateValidationUserView_jm_view_0
    procedure :: jm_getTransformInfoInterface_0 => UpdateValidationUserView_jm_getTransformInfoInterface_0
  end type

  ! UpdateValidationUserView used as a ValidationComponentInterface
  type, extends(ValidationComponentInterface) :: UpdateValidationUserView_jas_ValidationComponentInterface
    class(UpdateValidationUserView), pointer :: jtarget => null()
  end type


contains

  function UpdateValidationUserView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(UpdateValidationUserView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (UpdateValidationUserView)
      jresult => object
    class is (UpdateValidationUserView_jas_ValidationComponentInterface)
      jresult => object%jtarget
    end select
  end function

  function UpdateValidationUserView_jas_ValidationComponentInterface_jnew(object) result(jresult)
    class(UpdateValidationUserView), target :: object
    class(UpdateValidationUserView_jas_ValidationComponentInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'UpdateValidationUserView'
    jresult%jtarget => object
  end function

  recursive function UpdateValidationUserView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(UpdateValidationUserView), pointer :: this
    allocate(this)
    this%jclass = 'UpdateValidationUserView'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        continue ! super()
        this%f_user => NewUserFactory_jm_getInstance_1(j_transformInfoInterface)
  end function

  recursive function UpdateValidationUserView_jm_isValid_0(this) result(jresult)
    class(UpdateValidationUserView), target :: this
    logical :: jresult
    class(UserEntity), pointer :: jtemp1
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(LogConfigTypeFactory), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp1 => UserEntityFactory_jm_getInstance_0()
            if ((.not. associated(jtemp1%jm_getUser_1(this%f_user%jm_getUserName_0())))) then
                associate (jstatic_N71667 => LogConfigTypes_jstatic_LOGGING())
                jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N71667%jm_contains_1(jtemp2%f_VIEW)) then
                    call this%f_logUtil%jm_putF_3('User does not exist', this, this%f_commonStrings%f_IS_VALID)
                end if
                end associate
                jresult = .false.
                return
            end if
            if (JR_same(this%f_user%jm_isValid_0(), .false.)) then
                jresult = .false.
                return
            end if
            jresult = .true.
            return
  end function

  recursive function UpdateValidationUserView_jm_validationInfo_0(this) result(jresult)
    class(UpdateValidationUserView), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(UserEntity), pointer :: jtemp4
    class(LogConfigTypeFactory), pointer :: jtemp5
    class(LogConfigTypeFactory), pointer :: jtemp6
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
            jtemp4 => UserEntityFactory_jm_getInstance_0()
            if ((.not. associated(jtemp4%jm_getUser_1(this%f_user%jm_getUserName_0())))) then
                associate (jstatic_N72210 => LogConfigTypes_jstatic_LOGGING())
                jtemp5 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N72210%jm_contains_1(jtemp5%f_VIEW)) then
                    call this%f_logUtil%jm_putF_3('User does not exist', this, 'validationInfo()')
                end if
                end associate
                jdiscardRef => j_stringBuffer%jm_append_1('Unable to update user that does not exist.<br />')
            end if
            if (JR_same(this%f_user%jm_isValid_0(), .false.)) then
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_user%jm_validationInfo_0())
            end if
            jresult = j_stringBuffer%jm_toString_0()
            return
  end function

  recursive function UpdateValidationUserView_jm_toValidationInfoDoc_0(this) result(jresult)
    class(UpdateValidationUserView), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function UpdateValidationUserView_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(UpdateValidationUserView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function UpdateValidationUserView_jm_view_0(this) result(jresult)
    class(UpdateValidationUserView), target :: this
    character(len=:), allocatable :: jresult
    class(ValidationOnlyTempUtil), pointer :: jtemp7
        jtemp7 => ValidationOnlyTempUtil_jm_getInstance_0()
        jresult = jtemp7%jm_view_1(UpdateValidationUserView_jas_ValidationComponentInterface_jnew(this))
        return
  end function

  recursive function UpdateValidationUserView_jm_getTransformInfoInterface_0(this) result(jresult)
    class(UpdateValidationUserView), target :: this
    class(TransformInfoInterface), pointer :: jresult
        jresult => this%HttpStoreComponentView%jm_getTransformInfoInterface_0()
        return
  end function
end module UpdateValidationUserView_m

