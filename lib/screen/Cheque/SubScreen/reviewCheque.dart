import 'dart:io';
import 'dart:ui';

import 'package:digital_cheque_platform/bloc/process_cheque/_bloc.dart';
import 'package:digital_cheque_platform/screen/Services/services.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:path_provider/path_provider.dart';
import 'package:rive/rive.dart' as Rive;

import '../../../bloc/config/_bloc.dart';
import '../../../model/chequeData.dart';
import '../../../utils/helper.dart';
import '../../../utils/styles.dart';
import '../../ChequeDetails/ChequeDetails.dart';
import '../../gradientBackground.dart';

class ReviewCheque extends StatefulWidget {
  const ReviewCheque({super.key, required this.chequeDetails});

  final Map<String, dynamic> chequeDetails;

  @override
  State<ReviewCheque> createState() => _ReviewChequeState();
}

class _ReviewChequeState extends State<ReviewCheque> {
  bool showBlurBackground = false;
  bool isLoading = false;
  int currentImageIndex = 0;
  List<File?> imagesFile = [];

  @override
  void initState() {
    super.initState();
    _prepareImages();
  }

  Future<void> _prepareImages() async {
    // Load image paths
    String frontImagePath = widget.chequeDetails['front'] ?? '';
    String backImagePath = widget.chequeDetails['back'] ?? '';

    // Create File objects
    File? frontImageFile =
        frontImagePath.isNotEmpty ? File(frontImagePath) : null;
    File? backImageFile = backImagePath.isNotEmpty ? File(backImagePath) : null;

    List<File?> imageFiles = [frontImageFile, backImageFile];

    // Compress the images
    List<File?> compressedFiles = await compressImages(imageFiles);

    setState(() {
      imagesFile = compressedFiles;
    });
  }

  Future<File?> compressImage(File? file, quality) async {
    if (file == null) return null;

    final tempDir = await getTemporaryDirectory();
    final targetPath =
        '${tempDir.path}/${DateTime.now().millisecondsSinceEpoch}.jpg';

    final XFile? compressedXFile =
        await FlutterImageCompress.compressAndGetFile(
      file.absolute.path,
      targetPath,
      quality: quality, // Compression quality (0-100)
    );

    return compressedXFile != null ? File(compressedXFile.path) : null;
  }

  Future<List<File?>> compressImages(List<File?> imageFiles) async {
    List<File?> compressedFiles = [];

    final compressionQualityString = context
        .read<ConfigBloc>()
        .state
        .configStateModel
        .configSetting?.environmentVariables?.imageCompression;

    final compressionQuality = int.tryParse(compressionQualityString ?? "60") ?? 60;
    for (File? file in imageFiles) {
      if (file != null) {
        compressedFiles.add(await compressImage(file, compressionQuality));
      }
    }
    return compressedFiles;
  }

  Widget riveSuccessAnimation(BuildContext context) {
    return SizedBox(
      height: 200,
      child: Rive.RiveAnimation.asset(
        'assets/animation/loading.riv',
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    ExtractMicrCodeStatus? micrCodeStatus = context.select(
      (ProcessChequeBloc bloc) =>
          bloc.state.processChequeStateModel.micrCodeProcessingStatus,
    );

    return GradientBackground(
      child: Stack(
        children: [
          Scaffold(
            backgroundColor: Colors.transparent,
            body: Center(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                // Adapted padding
                child: SizedBox(
                  height: 1.sh, // Full screen height
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      BlocListener<ProcessChequeBloc, ProcessChequeState>(
                          listener: (context, state) {
                            // if (state is ExtractMicrCodeLoading || state is ExtractMicrCodeLoaded ||state is ProcessChequeStateLoaded) {
                            //   setState(() {
                            //     isLoading = false;
                            //     isLoaded = true;
                            //   });
                            // }

                            // if((state is ExtractMicrCodeLoading || state is ExtractMicrCodeLoaded ||state is ProcessChequeStateLoaded) && isLoaded){
                            //   Future.delayed(const Duration(milliseconds: 500),
                            //       () {
                            //     Navigator.push(
                            //         context,
                            //         Helper.createRoute(ChequeDetails()));
                            //   });
                            // }

                            if(state is ExtractMicrCodeFailed){
                              setState(() {
                                isLoading = false;
                              });
                              Helper.showToast(
                                context: null,
                                message: "${state.processChequeStateModel.errorMessage}",
                                icon: Icons.error,
                                primaryColor: Colors.red,
                              );
                            }

                            if (state is ProcessChequeStateFailed) {
                              setState(() {
                                isLoading = false;
                              });
                              Helper.showToast(
                                context: null,
                                message: "${state.processChequeStateModel.errorMessage}",
                                icon: Icons.error,
                                primaryColor: Colors.red,
                              );
                            }
                            // if (state is ProcessChequeStateLoaded) {
                            //   setState(() {
                            //     isLoading = false;
                            //   });
                            //   Future.delayed(const Duration(milliseconds: 500),
                            //       () {
                            //     Navigator.push(
                            //         context,
                            //         Helper.createRoute(ChequeDetails()));
                            //   });
                            // }
                          },
                          child: Container()),
                      Text(
                        "Review Cheque \nImages",
                        style: GoogleFonts.roboto(
                          fontSize: 30.sp, // Adapted font size
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: 20.h), // Adapted height
                      Expanded(
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            vertical: 20.h, // Adapted padding
                            horizontal: 15.w, // Adapted padding
                          ),
                          decoration: BoxDecoration(
                            color: UtilsColors.white,
                            border:
                                Border.all(color: Colors.grey.withOpacity(0.4)),
                            borderRadius:
                                BorderRadius.circular(18.r), // Adapted radius
                          ),
                          child: Column(
                            children: [
                              Expanded(
                                child: Stack(
                                  clipBehavior: Clip.none,
                                  children: [
                                    GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          showBlurBackground = true;
                                        });
                                      },
                                      child: Container(
                                        width:
                                            MediaQuery.of(context).size.width,
                                        padding: EdgeInsets.symmetric(
                                          vertical: 7.h,
                                          horizontal: 7.w,
                                        ),
                                        decoration: BoxDecoration(
                                          color: UtilsColors.lightGray,
                                          borderRadius: BorderRadius.circular(12.r),
                                        ),
                                        child: ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(12.r),
                                          clipBehavior: Clip.antiAlias,
                                            child: imagesFile.isNotEmpty
                                                ? Image.file(
                                                    imagesFile[0] ?? File(''),
                                                    fit: BoxFit.cover,
                                                    errorBuilder:
                                                (context, error, stackTrace) {
                                              return Center(
                                                  child: Icon(Icons.error,
                                                      color: Colors.red));
                                            },
                                                  )
                                                : Center(
                                                    child:
                                                        CircularProgressIndicator(
                                                      color:
                                                          UtilsColors.primary,
                                                    ),
                                                  )),
                                      ),
                                    ),
                                    Positioned(
                                      bottom: 0.h, // Adapted position
                                      right: 50.w, // Adapted position
                                      left: 50.w, // Adapted position
                                      child: Container(
                                        width: 36.w, // Adapted size
                                        height: 36.h, // Adapted size
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: UtilsColors.white,
                                          boxShadow: [
                                            BoxShadow(
                                              color:
                                                  Colors.black.withOpacity(0.2),
                                              offset: Offset(0, 1),
                                              blurRadius: 2.r, // Adapted blur
                                              spreadRadius:
                                                  1.r, // Adapted spread
                                            ),
                                          ],
                                        ),
                                        child: ElevatedButton(
                                          style: ElevatedButton.styleFrom(
                                            shape: const CircleBorder(),
                                            overlayColor: UtilsColors.primary,
                                            elevation: 0,
                                          ),
                                          child: Image.asset(
                                            'assets/icons/expand.png',
                                            width: 15.w,
                                            height: 15.h,
                                            fit: BoxFit.contain,
                                          ),
                                          onPressed: () {
                                            setState(() {
                                              showBlurBackground = true;
                                            });
                                          },
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(height: 30.h), // Adapted height
                              Expanded(
                                child: Stack(
                                  clipBehavior: Clip.none,
                                  children: [
                                    GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          showBlurBackground = true;
                                        });
                                      },
                                      child: Container(
                                        width:
                                            MediaQuery.of(context).size.width,
                                        padding: EdgeInsets.symmetric(
                                          vertical: 7.h,
                                          horizontal: 7.w,
                                        ),
                                        decoration: BoxDecoration(
                                          color: UtilsColors.lightGray,
                                          borderRadius: BorderRadius.circular(
                                              12.r), // Adapted radius
                                        ),
                                        child: ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(12.r),
                                          clipBehavior: Clip.antiAlias,
                                            child: imagesFile.isNotEmpty
                                                ? Image.file(
                                                    imagesFile[1] ?? File(''),
                                                    fit: BoxFit.cover,
                                                    errorBuilder:
                                                (context, error, stackTrace) {
                                              return Center(
                                                  child: Icon(Icons.error,
                                                      color: Colors.red));
                                            },
                                                  )
                                                : Center(
                                                    child:
                                                        CircularProgressIndicator(
                                                      color:
                                                          UtilsColors.primary,
                                                    ),
                                                  )),
                                      ),
                                    ),
                                    Positioned(
                                      bottom: -10.h, // Adapted position
                                      right: 50.w, // Adapted position
                                      left: 50.w, // Adapted position
                                      child: Container(
                                        width: 36.w, // Adapted size
                                        height: 36.h, // Adapted size
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: UtilsColors.white,
                                          boxShadow: [
                                            BoxShadow(
                                              color:
                                                  Colors.black.withOpacity(0.2),
                                              offset: Offset(0, 1),
                                              blurRadius: 2.r, // Adapted blur
                                              spreadRadius:
                                                  1.r, // Adapted spread
                                            ),
                                          ],
                                        ),
                                        child: ElevatedButton(
                                          style: ElevatedButton.styleFrom(
                                            shape: const CircleBorder(),
                                            overlayColor: UtilsColors.primary,
                                            elevation: 0,
                                          ),
                                          child: Image.asset(
                                            'assets/icons/expand.png',
                                            width: 15.w, // Adapted width
                                            height: 15.h, // Adapted height
                                            fit: BoxFit.contain,
                                          ),
                                          onPressed: () {
                                            // Expand image action
                                            setState(() {
                                              showBlurBackground = true;
                                            });
                                          },
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(height: 40.h), // Adapted height
                              SizedBox(
                                width: 296.w, // Adapted width
                                height: 90.h, // Adapted height
                                child: Text(
                                  // 'Keep your cheque ready to scan\nTry to scan in good lighting for better visibility',
                                  'You\'re almost there!\nTake a moment to review your cheque\nimages before the final submission.',
                                  textAlign: TextAlign.center,
                                  style: GoogleFonts.inter(
                                    color: Color(0xFF121212),
                                    fontSize: 16.sp, // Adapted font size
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            appBar: AppBar(
              leading: Padding(
                padding: EdgeInsets.symmetric(horizontal: 12.w),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.of(context).pop();
                      },
                      child: Icon(
                        Icons.chevron_left,
                        color: Colors.black,
                        size: 24.sp,
                      ),
                    ),
                    Image.asset(
                      'assets/icons/meezanBank.png',
                      width: 136.w,
                    ),
                  ],
                ),
              ),
              title: SizedBox.shrink(),
              actions: [
                ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        shape: const CircleBorder(),
                        padding: EdgeInsets.symmetric(
                            horizontal: 10.w, vertical: 10.h),
                        // backgroundColor:                   UtilsColors.primary,
                        overlayColor: UtilsColors.primary),
                    onPressed: () {
                      Navigator.pushAndRemoveUntil(
                        context,
                        Helper.createRoute(const Service()),
                        (route) => false,
                      );
                    },
                    child: Image.asset(
                      'assets/icons/home.png',
                      width: 24.w,
                      height: 24.h,
                      fit: BoxFit.contain,
                    )),
              ],
            ),
            bottomNavigationBar: Padding(
              padding: EdgeInsets.only(
                top: 30.h,
                left: 20.w,
                right: 20.w,
                bottom: 20.h,
              ),
              child: ElevatedButton(
                onPressed: () async {
                  setState(() {
                    isLoading = true;
                  });

                  if (micrCodeStatus == ExtractMicrCodeStatus.loading ||
                      micrCodeStatus == ExtractMicrCodeStatus.loaded) {
                    // Future.delayed(const Duration(milliseconds: 500), () {
                    //   Navigator.push(
                    //     context,
                    //     Helper.createRoute(ChequeDetails()),
                    //   );
                    // });

                    Navigator.push(
                      context,
                      Helper.createRoute(ChequeDetails()),
                    );

                    setState(() {
                      isLoading = false;
                    });
                  }

                  // print("ss ${micrCodeStatus}");
                  // print("ss ${currentRoute}");
                  // if (imagesFile.isNotEmpty && imagesFile[0] != null) {;
                  //
                  //   final compressionQualityString = context
                  //       .read<ProcessChequeBloc>()
                  //       .state
                  //       .processChequeStateModel
                  //       .chequeDetailsParseWithGPT;
                  //
                  //   if (compressionQualityString != null) {
                  //     Future.delayed(const Duration(milliseconds: 500), () {
                  //       Navigator.push(
                  //           context, Helper.createRoute(ChequeDetails()));
                  //     });
                  //   } else {
                  //     context.read<ProcessChequeBloc>().add(
                  //           ProcessCheque(file: imagesFile[0]!),
                  //         );
                  //   }
                  // }
                },
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 16.h),
                  backgroundColor: UtilsColors.primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                ),
                child: Text('Continue',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.inter(
                      color: UtilsColors.white,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                    )),
              ),
            ),
          ),
          if (showBlurBackground || isLoading)
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20.r),
                color: Colors.black.withOpacity(0.3),
                backgroundBlendMode: BlendMode.overlay,
              ),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.6),
                  ),
                ),
              ),
            ),
          if (showBlurBackground)
            Positioned(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 12.w),
                child: Center(
                  child: Container(
                    height: 161.h,
                    width: MediaQuery.of(context).size.width,
                    // padding: EdgeInsets.symmetric(
                    //   vertical: 7.h, // Adapted padding
                    //   horizontal: 7.w,
                    // ),
                    decoration: BoxDecoration(
                      color: UtilsColors.lightGray,
                      borderRadius:
                          BorderRadius.circular(12.r), // Adapted radius
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12.r),
                      clipBehavior: Clip.antiAlias,
                      child: Image.file(
                        imagesFile[currentImageIndex] ?? File(''),
                        fit: BoxFit.fill,
                        errorBuilder: (context, error, stackTrace) {
                          return Center(
                              child: Icon(Icons.error, color: Colors.red));
                        },
                      ),
                    ),
                  ),
                ),
              ),
            ),
          if (showBlurBackground)
            Positioned(
              top: 60.h,
              right: 0.w,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 12.w),
                // Adapted padding
                child: Container(
                  width: 44.w,
                  height: 44.h,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: UtilsColors.white,
                  ),
                  child: IconButton(
                    icon: Icon(
                      Icons.close,
                      color: Colors.black,
                    ),
                    onPressed: () {
                      setState(() {
                        showBlurBackground = false;
                      });
                    },
                  ),
                ),
              ),
            ),
          if (showBlurBackground)
            Positioned(
              bottom: 0,
              right: 50,
              left: 50,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 44.w,
                        height: 44.h,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: currentImageIndex < imagesFile.length - 1
                              ? Colors.grey
                              : UtilsColors.white,
                        ),
                        child: IconButton(
                          icon: Icon(
                            Icons.arrow_back_ios_new,
                            color: Colors.black,
                            size: 20,
                          ),
                          onPressed: () {
                            setState(() {
                              if (currentImageIndex > 0) {
                                currentImageIndex--;
                              }
                            });
                          },
                        ),
                      ),
                      SizedBox(
                        width: 40.w,
                      ),
                      Container(
                        width: 44.w,
                        height: 44.h,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: currentImageIndex > 0
                              ? Colors.grey
                              : UtilsColors.white,
                        ),
                        child: IconButton(
                          icon: Icon(
                            Icons.arrow_forward_ios,
                            color: Colors.black,
                            size: 20,
                          ),
                          onPressed: () {
                            setState(() {
                              if (currentImageIndex < imagesFile.length - 1) {
                                currentImageIndex++;
                              }
                            });
                          },
                        ),
                      ),
                    ],
                  ),
                  Container(
                    height: 77.h,
                  )
                ],
              ),
            ),

          if (isLoading)
            Positioned(
              child: Center(
                child: riveSuccessAnimation(context),
              ),
            ),
        ],
      ),
    );
  }
}
