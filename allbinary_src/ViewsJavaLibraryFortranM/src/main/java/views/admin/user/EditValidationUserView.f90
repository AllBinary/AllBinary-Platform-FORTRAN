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
! package views.admin.user
module EditValidationUserView_m
  use JR_m
  use HashMap_m
  use UserName_m
  use UserEntityFactory_m
  use RequestParams_m
  use LogUtil_m
  use ValidationComponentInterface_m
  use StringMaker_m
  use TransformInfoInterface_m
  use Document_m
  use Node_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Boolean_m
  use UserView_m
  use UserEntity_m
  implicit none

  type, extends(UserView) :: EditValidationUserView
    character(len=:), allocatable :: f_userName
  contains
    procedure :: jm_isValid_0 => EditValidationUserView_jm_isValid_0
    procedure :: jm_validationInfo_0 => EditValidationUserView_jm_validationInfo_0
    procedure :: jm_toValidationInfoDoc_0 => EditValidationUserView_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => EditValidationUserView_jm_toValidationInfoNode_1
    procedure :: jm_getTransformInfoInterface_0 => EditValidationUserView_jm_getTransformInfoInterface_0
  end type

  ! EditValidationUserView used as a ValidationComponentInterface
  type, extends(ValidationComponentInterface) :: EditValidationUserView_jas_ValidationComponentInterface
    class(EditValidationUserView), pointer :: jtarget => null()
  end type


contains

  function EditValidationUserView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(EditValidationUserView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (EditValidationUserView)
      jresult => object
    class is (EditValidationUserView_jas_ValidationComponentInterface)
      jresult => object%jtarget
    end select
  end function

  function EditValidationUserView_jas_ValidationComponentInterface_jnew(object) result(jresult)
    class(EditValidationUserView), target :: object
    class(EditValidationUserView_jas_ValidationComponentInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'EditValidationUserView'
    jresult%jtarget => object
  end function

  recursive function EditValidationUserView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(EditValidationUserView), pointer :: this
    class(HttpServletRequest), pointer :: j_httpServletRequest
    class(HashMap), pointer :: j_hashMap
    class(PageContext), pointer :: jtemp1
    class(RequestParams), pointer :: jtemp2
    class(UserName), pointer :: jtemp3
    allocate(this)
    this%jclass = 'EditValidationUserView'
    this%f_userName = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        continue ! super()
        jtemp1 => this%jm_getPageContext_0()
        j_httpServletRequest => HttpServletRequest_jcast(jtemp1%jm_getRequest_0())
        jtemp2 => RequestParams_jnew_1(j_httpServletRequest)
        j_hashMap => jtemp2%jm_toHashMap_0()
        jtemp3 => UserName_jnew_1(j_hashMap)
        this%f_userName = jtemp3%jm_get_0()
  end function

  recursive function EditValidationUserView_jm_isValid_0(this) result(jresult)
    class(EditValidationUserView), target :: this
    logical :: jresult
    class(UserName), pointer :: jtemp4
    class(UserEntity), pointer :: jtemp5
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
            jtemp4 => UserName_jm_getInstance_0()
            if (JR_same(jtemp4%jm_isValid_1(this%f_userName), .true.)) then
                jtemp5 => UserEntityFactory_jm_getInstance_0()
                this%f_user => jtemp5%jm_getUser_1(this%f_userName)
                if ((.not. associated(this%f_user))) then
                    jresult = .false.
                    return
                end if
            else
                jresult = .false.
                return
            end if
            jresult = this%f_user%jm_isValid_0()
            return
  end function

  recursive function EditValidationUserView_jm_validationInfo_0(this) result(jresult)
    class(EditValidationUserView), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(UserName), pointer :: jtemp7
    class(LogConfigTypeFactory), pointer :: jtemp8
    class(UserEntity), pointer :: jtemp9
    class(LogConfigTypeFactory), pointer :: jtemp10
    class(LogConfigTypeFactory), pointer :: jtemp11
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
            jtemp7 => UserName_jm_getInstance_0()
            if (JR_same(jtemp7%jm_isValid_1(this%f_userName), .true.)) then
                associate (jstatic_N72383 => LogConfigTypes_jstatic_LOGGING())
                jtemp8 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N72383%jm_contains_1(jtemp8%f_VIEW)) then
                    call this%f_logUtil%jm_putF_3('User Name is valid', this, 'validationInfo()')
                end if
                end associate
                jtemp9 => UserEntityFactory_jm_getInstance_0()
                this%f_user => jtemp9%jm_getUser_1(this%f_userName)
                if ((.not. associated(this%f_user))) then
                    jdiscardRef => j_stringBuffer%jm_append_1('User does not exist.<br />')
                    jresult = j_stringBuffer%jm_toString_0()
                    return
                end if
            else
                jdiscardRef => j_stringBuffer%jm_append_1('User Name is not valid.<br />')
                jresult = j_stringBuffer%jm_toString_0()
                return
            end if
            if (JR_same(this%f_user%jm_isValid_0(), .false.)) then
                associate (jstatic_N72668 => LogConfigTypes_jstatic_LOGGING())
                jtemp10 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N72668%jm_contains_1(jtemp10%f_VIEW)) then
                    call this%f_logUtil%jm_putF_3('User exists but is invalid - Probably manually modified', this, 'validationInfo()')
                end if
                end associate
                jdiscardRef => j_stringBuffer%jm_append_1('User data is not valid - Please call administrator.<br />')
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_user%jm_validationInfo_0())
            end if
            jresult = j_stringBuffer%jm_toString_0()
            return
  end function

  recursive function EditValidationUserView_jm_toValidationInfoDoc_0(this) result(jresult)
    class(EditValidationUserView), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function EditValidationUserView_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(EditValidationUserView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function EditValidationUserView_jm_getTransformInfoInterface_0(this) result(jresult)
    class(EditValidationUserView), target :: this
    class(TransformInfoInterface), pointer :: jresult
        jresult => this%UserView%jm_getTransformInfoInterface_0()
        return
  end function
end module EditValidationUserView_m

