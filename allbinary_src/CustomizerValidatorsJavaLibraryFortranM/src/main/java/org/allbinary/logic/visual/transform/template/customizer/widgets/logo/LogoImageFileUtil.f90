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
! package org.allbinary.logic.visual.transform.template.customizer.widgets.logo
module LogoImageFileUtil_m
  use JR_m
  use ByteArrayInputStream_m
  use AbFile_m
  use FileUtil_m
  use Directory_m
  use AbPath_m
  use FileItem_m
  implicit none

  type, extends(JObject) :: LogoImageFileUtil
    class(Directory), pointer :: f_directory => null()
    character(len=:), allocatable :: f_fileName
    class(AbPath), pointer :: f_imageFileAbPath => null()
  contains
    procedure :: jm_saveFiles_1 => LogoImageFileUtil_jm_saveFiles_1
  end type


contains

  function LogoImageFileUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(LogoImageFileUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (LogoImageFileUtil)
      jresult => object
    end select
  end function

  recursive function LogoImageFileUtil_jnew_2(j_imageAbPath, j_imageFile) result(this)
    class(AbPath), target, optional :: j_imageAbPath
    character(len=*), intent(in) :: j_imageFile
    class(LogoImageFileUtil), pointer :: this
    allocate(this)
    this%jclass = 'LogoImageFileUtil'
    this%f_fileName = ''
    this%f_directory => Directory_jm_getInstance_0()
    
    
        this%f_fileName = j_imageFile
        this%f_imageFileAbPath => j_imageAbPath
  end function

  recursive subroutine LogoImageFileUtil_jm_saveFiles_1(this, j_fileItem)
    class(LogoImageFileUtil), target :: this
    class(FileItem), target, optional :: j_fileItem
    class(AbFile), pointer :: j_originalImageFile
    class(FileUtil), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if (.false.) then
            error stop JR_toString(JR_newJObject('Exception'))
        end if
        if ((.not. this%f_directory%jm_create_1(this%f_imageFileAbPath))) then
            error stop JR_toString(JR_newJObject('Exception'))
        end if
        j_originalImageFile => AbFile_jm_createAbFile_1((this%f_imageFileAbPath%jm_toString_0() // this%f_fileName))
        jdiscardBoolean = j_originalImageFile%jm_createNewFile_0()
        jtemp1 => FileUtil_jm_getInstance_0()
        call jtemp1%jm_write_2(ByteArrayInputStream_jnew_1(j_fileItem%jm_get_0()), j_originalImageFile)
  end subroutine
end module LogoImageFileUtil_m

