@ECHO OFF
SET COPYCMD=/Y
ECHO **********************************************************
ECHO *                                                        *
ECHO *  Ready to copy Compensation parameter and              *
ECHO *                   configutation file to Hard Disk.     *
ECHO *  C:\GENE                                               *
ECHO *  C:\GEO                                                *
ECHO **********************************************************
PAUSE
MKDIR C:\GENE
MKDIR C:\GEO
IF NOT EXIST A:\CDF\CMMCOMP.DAT GOTO FD_ERR
IF NOT EXIST C:\GENE\NUL GOTO HD_ERR
IF NOT EXIST C:\GEO\NUL GOTO HD_ERR
IF NOT EXIST C:\GENE\CMMCOMP.DAT GOTO CPY
ATTRIB -R C:\GENE\CMMCOMP.DAT
COPY C:\GENE\CMMCOMP.DAT C:\GENE\CMMCOMP.BAK
:CPY
COPY A:\CDF\CMMCOMP.DAT C:\GENE
IF ERRORLEVEL 1 GOTO CPY_ERR
ATTRIB +R C:\GENE\CMMCOMP.DAT
IF NOT EXIST C:\GEO\DPROCUST.FIL GOTO CPY1
COPY C:\GEO\DPROCUST.FIL C:\GEO\DPROCUST.BAK
:CPY1
COPY A:DPROCUST.FIL C:\GEO
CLS
ECHO **********************************************************
ECHO *                                                        *
ECHO *  Parameter file is copied properly.                    *
ECHO *                                                        *
ECHO *   This Diskette is important.                          *
ECHO *    Please keep this Diskette carefully.                *
ECHO *                                                        *
ECHO **********************************************************
GOTO END
:FD_ERR
ECHO **********************************************************
ECHO *                                                        *
ECHO *  Error occurred.                                       *
ECHO *   Parameter file not found in Maintenance Diskette.    *
ECHO *                                                        *
ECHO **********************************************************
GOTO END
:HD_ERR
ECHO **********************************************************
ECHO *                                                        *
ECHO *  Error occurred.                                       *
ECHO *   Directory not found in Hard Disk.                    *
ECHO *                                                        *
ECHO **********************************************************
GOTO END
:CPY_ERR
ECHO **********************************************************
ECHO *                                                        *
ECHO *  Error occurred.                                       *
ECHO *   Can't copy to Hard Disk.                             *
ECHO *                                                        *
ECHO **********************************************************
:END
