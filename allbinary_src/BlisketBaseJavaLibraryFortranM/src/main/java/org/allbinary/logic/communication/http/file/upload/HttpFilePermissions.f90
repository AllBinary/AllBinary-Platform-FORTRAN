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
! package org.allbinary.logic.communication.http.file.upload
module HttpFilePermissions_m
  use JR_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use BasicUserRoleFactory_m
  use LogUtil_m
  use AbFile_m
  use AbPath_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use FileUploadData_m
  implicit none

  type, extends(JObject) :: HttpFilePermissions
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(AbFile), pointer :: f_file => null()
    class(BasicArrayList), pointer :: f_userRoles => null()
  contains
    procedure :: jm_isFile_0 => HttpFilePermissions_jm_isFile_0
    procedure :: jm_getUserRoles_0 => HttpFilePermissions_jm_getUserRoles_0
  end type


contains

  function HttpFilePermissions_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(HttpFilePermissions), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (HttpFilePermissions)
      jresult => object
    end select
  end function

  recursive function HttpFilePermissions_jnew_1(j_fullPath) result(this)
    class(AbPath), target, optional :: j_fullPath
    class(HttpFilePermissions), pointer :: this
    class(FileUploadData), pointer :: jtemp1
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(BasicUserRoleFactory), pointer :: jtemp3
    class(LogConfigTypeFactory), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'HttpFilePermissions'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
    this%f_userRoles => BasicArrayListD_jnew_0()
        jtemp1 => FileUploadData_jm_getInstance_0()
        this%f_file => AbFile_jm_createAbFileFromAbPath_1(AbPath_jnew_2(j_fullPath%jm_toFileSystemString_0(), jtemp1%f_FILE))
        associate (jstatic_N70896 => LogConfigTypes_jstatic_LOGGING())
        jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N70896%jm_contains_1(jtemp2%f_VIEWERROR)) then
            call this%f_logUtil%jm_putF_3(('Loading Privileges: ' // j_fullPath%jm_toFileSystemString_0()), this, this%f_commonStrings%f_CONSTRUCTOR)
        end if
        end associate
        if (this%jm_isFile_0()) then
            jtemp3 => BasicUserRoleFactory_jm_getInstance_0()
            jdiscardBoolean = this%f_userRoles%jm_add_1(jtemp3%f_ADMINISTRATOR)
        end if
        associate (jstatic_N71107 => LogConfigTypes_jstatic_LOGGING())
        jtemp4 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N71107%jm_contains_1(jtemp4%f_VIEWERROR)) then
            call this%f_logUtil%jm_putF_3(('User Roles: ' // JR_toString(this%f_userRoles)), this, this%f_commonStrings%f_CONSTRUCTOR)
        end if
        end associate
  end function

  recursive function HttpFilePermissions_jm_isFile_0(this) result(jresult)
    class(HttpFilePermissions), target :: this
    logical :: jresult
        jresult = this%f_file%jm_isFile_0()
        return
  end function

  recursive function HttpFilePermissions_jm_getUserRoles_0(this) result(jresult)
    class(HttpFilePermissions), target :: this
    class(BasicArrayList), pointer :: jresult
        jresult => this%f_userRoles
        return
  end function
end module HttpFilePermissions_m

