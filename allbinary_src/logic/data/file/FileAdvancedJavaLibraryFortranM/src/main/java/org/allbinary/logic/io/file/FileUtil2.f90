! 
! AllBinary Open License Version 1 
! Copyright (c) 2022 AllBinary 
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
! package org.allbinary.logic.io.file
module FileUtil2_m
  use JR_m
  use LogUtil_m
  use AbFileInputStream_m
  use StreamUtil_m
  use CommonStrings_m
  use BasicArrayList_m
  use SimpleFileUtil_m
  use AbFile_m
  implicit none

  type, extends(JObject) :: FileUtil2
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(StreamUtil), pointer :: f_streamUtil => null()
  contains
    procedure :: jm_loadFileAsList_3 => FileUtil2_jm_loadFileAsList_3
  end type

  class(FileUtil2), pointer, save :: FileUtil2_jcell_instance => null()
  logical, save :: FileUtil2_jset_instance = .false.

contains

  function FileUtil2_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(FileUtil2), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (FileUtil2)
      jresult => object
    end select
  end function

  function FileUtil2_jstatic_instance() result(jresult)
    class(FileUtil2), pointer :: jresult
    if (.not. FileUtil2_jset_instance) then
      FileUtil2_jset_instance = .true.
      FileUtil2_jcell_instance => FileUtil2_jnew_0()
    end if
    jresult => FileUtil2_jcell_instance
  end function

  subroutine FileUtil2_jsetstatic_instance(jvalue)
    class(FileUtil2), target, optional :: jvalue
    FileUtil2_jset_instance = .true.
    if (present(jvalue)) then
      FileUtil2_jcell_instance => jvalue
    else
      FileUtil2_jcell_instance => null()
    end if
  end subroutine

  recursive function FileUtil2_jnew_0() result(this)
    class(FileUtil2), pointer :: this
    allocate(this)
    this%jclass = 'FileUtil2'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_streamUtil => StreamUtil_jm_getInstance_0()
        continue
  end function

  recursive function FileUtil2_jm_getInstance_0() result(jresult)
    class(FileUtil2), pointer :: jresult
        jresult => FileUtil2_jstatic_instance()
        return
  end function

  recursive function FileUtil2_jm_loadFileAsList_3(this, j_file, j_max, j_byteArray1) result(jresult)
    class(FileUtil2), target :: this
    class(AbFile), target, optional :: j_file
    integer(4), value :: j_max
    integer(4) :: j_byteArray1(:)
    class(BasicArrayList), pointer :: jresult
    class(AbFileInputStream), pointer :: j_inputStream
    class(SimpleFileUtil), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_inputStream => null()
        continue ! try
            j_inputStream => AbFileInputStream_jm_createFromAbFile_1(j_file)
        jtemp1 => SimpleFileUtil_jm_getInstance_0()
        jresult => jtemp1%jm_loadFileAsList_3(j_inputStream, j_max, j_byteArray1)
        return
  end function
end module FileUtil2_m

