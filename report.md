# Kumquat corpus

**204 of 226 conversions pass (90.3 %)**, judged by ffprobe, FFmpeg SSIM, sips, qpdf, veraPDF and LibreOffice. 13 more were skipped and are listed below with the reason.

Tools: ffmpeg yes, ffprobe yes, qpdf yes, sips yes, soffice MISSING, verapdf yes

| Category | Pass | Total |
| --- | ---: | ---: |
| archive | 6 | 7 |
| audio | 35 | 35 |
| heic | 11 | 12 |
| image | 51 | 53 |
| iphone-video | 18 | 18 |
| office | 20 | 35 |
| other | 1 | 1 |
| pdf | 29 | 29 |
| vfr | 3 | 3 |
| video | 30 | 33 |

## Not passing

| File | Target | Verdict | Why | ms |
| --- | --- | --- | --- | ---: |
| heic-iphone13pro-hdr-gainmap | avif | fail | not-offered |  |
| webm-av1 | mp4 | fail | error: webm-av1.webm: ffmpeg: IOServiceMatchingfailed for: AppleM2ScalerParavirtDriver | 384 |
| webm-av1 | gif | fail | error: webm-av1.webm: ffmpeg: [out#0/gif @ 0x600003d18540] Error writing trailer: Invalid argument | 25 |
| asf-wmv-msmpeg4-wma | mp4 | fail | asf-wmv-msmpeg4-wma.mp4: SSIM 0.847 < 0.90 | 649 |
| pdf-progit-501-pages | docx | skipped | soffice not installed | 17256 |
| pdf-scanned-gutenberg-page | docx | skipped | soffice not installed | 3266 |
| pptx-google-slides-export | key | skipped | no app on this Mac writes Keynote |  |
| pptx-powerpoint-charts-tables-groups | odp | fail | not-offered |  |
| xls-biff8-real-world | xlsx | skipped | soffice not installed | 222 |
| xls-biff8-real-world | ods | skipped | soffice not installed | 201 |
| xlsx-formulas-merges-charts | ods | skipped | soffice not installed | 85 |
| docx-images-in-tables | odt | fail | error: docx-images-in-tables.docx: macOS couldn't write this document as ODT. With LibreOffice installed, Kumquat uses it instead. | 30 |
| docx-chartex | odt | skipped | soffice not installed | 20 |
| odt-text-document | docx | skipped | soffice not installed | 38 |
| ods-table-with-title | xlsx | skipped | soffice not installed | 137 |
| odp-presentation | pptx | fail | not-offered |  |
| odp-presentation | pdf | fail | not-offered |  |
| odp-presentation | png | fail | not-offered |  |
| keynote-2013-iwa | pdf | fail | not-offered |  |
| keynote-2013-iwa | pptx | fail | not-offered |  |
| keynote-2013-iwa | jpeg | fail | not-offered |  |
| keynote-2018-zipped-bundle | pdf | fail | not-offered |  |
| keynote-2018-zipped-bundle | pptx | fail | not-offered |  |
| pages-2013-iwa | pdf | fail | not-offered |  |
| pages-2013-iwa | docx | fail | not-offered |  |
| numbers-2013-iwa | pdf | fail | not-offered |  |
| numbers-2013-iwa | xlsx | fail | not-offered |  |
| numbers-2013-iwa | csv | fail | not-offered |  |
| zip-nested-office-docs | extract | skipped | soffice not installed | 22 |
| rar3-unicode-names | extract | fail | error: rar3-unicode-names.rar: tar: tar: Error exit delayed from previous errors. | 35 |
| png-16bit-hdr-room | avif | fail | not-offered |  |
| psd-cmyk-spot-channels | png | fail | psd-cmyk-spot-channels.png: SSIM 0.424 < 0.95 | 135 |
| gen-name-pdf | docx | skipped | soffice not installed | 19400 |
| gen-name-pdf | pptx | skipped | soffice not installed | 29731 |
| gen-name-pdf | xlsx | skipped | soffice not installed | 8894 |

## Every conversion

| File | Target | Verdict | ms | Notes |
| --- | --- | --- | ---: | --- |
| heic-iphone13pro-hdr-gainmap | jpeg | pass | 159 | SSIM 0.998 |
| heic-iphone13pro-hdr-gainmap | png | pass | 574 | SSIM 1.000 |
| heic-iphone13pro-hdr-gainmap | avif | fail |  |  |
| heic-iphone13pro-hdr-gainmap | tiff | pass | 179 | SSIM 1.000 |
| heic-iphone11pro-livephoto-still | jpeg | pass | 171 | SSIM 0.999 |
| heic-iphone11pro-livephoto-still | png | pass | 2259 | SSIM 1.000 |
| heic-iphone11pro-livephoto-still | tiff | pass | 1158 | SSIM 1.000 |
| heic-iphone11pro-livephoto-still | pdf | pass | 2833 | PDF/A not claimed |
| heic-iphone8-ios11 | jpeg | pass | 89 | SSIM 0.999 |
| heic-iphone8-ios11 | png | pass | 1713 | SSIM 1.000 |
| heic-visionpro-spatial-stereo | jpeg | pass | 177 | SSIM 0.999 |
| heic-visionpro-spatial-stereo | png | pass | 896 | SSIM 1.000 |
| mov-iphone12pro-hevc-hlg-dolbyvision-8.4 | mp4 | pass | 280 | SSIM 1.000 |
| mov-iphone12pro-hevc-hlg-dolbyvision-8.4 | hevc | pass | 6909 | SSIM 0.995 |
| mov-iphone12pro-hevc-hlg-dolbyvision-8.4 | gif | pass | 51528 |  |
| mov-iphone12pro-hevc-hlg-dolbyvision-8.4 | mp3 | pass | 435 |  |
| mov-iphone12pro-hevc-hlg-dolbyvision-8.4 | m4a | pass | 29 |  |
| mov-iphone14pro-livephoto-video | mp4 | pass | 49 | SSIM 1.000 |
| mov-iphone14pro-livephoto-video | gif | pass | 2461 |  |
| mov-iphone14pro-livephoto-video | snapshot | pass | 258 |  |
| mov-iphoneX-h264-rotated-vfr | mp4 | pass | 51 | SSIM 1.000 |
| mov-iphoneX-h264-rotated-vfr | gif | pass | 3615 |  |
| mov-iphoneX-h264-rotated-vfr | m4a | pass | 157 |  |
| mp4-dolbyvision-profile8.1 | mov | pass | 27 | SSIM 1.000 |
| mp4-dolbyvision-profile8.1 | hevc | pass | 61 | SSIM 1.000 |
| mp4-dolbyvision-profile8.1 | gif | pass | 1413 |  |
| mp4-dolbyvision-profile5 | mov | pass | 56 | SSIM 1.000 |
| mp4-dolbyvision-profile5 | hevc | pass | 940 | SSIM 0.991 |
| mp4-hevc-hdr10-pq | mov | pass | 91 | SSIM 1.000 |
| mp4-hevc-hdr10-pq | webm | pass | 3535 | SSIM 0.951 |
| mp4-obs-screen-recording-vfr | mov | pass | 80 | SSIM 1.000 |
| mp4-obs-screen-recording-vfr | gif | pass | 2948 |  |
| mp4-obs-screen-recording-vfr | m4a | pass | 50 |  |
| mkv-multi-audio-8-subtitles | mp4 | pass | 1021 | SSIM 1.000 |
| mkv-multi-audio-8-subtitles | mov | pass | 1104 | SSIM 1.000 |
| mkv-multi-audio-8-subtitles | m4a | pass | 994 |  |
| webm-vp9-720p | mp4 | pass | 2737 | SSIM 0.951 |
| webm-vp9-720p | gif | pass | 2340 |  |
| webm-av1 | mp4 | fail | 384 |  |
| webm-av1 | gif | fail | 25 |  |
| webm-multitrack-3video-2audio | mp4 | pass | 2935 | SSIM 1.000 |
| avi-canon-mjpeg-pcm | mp4 | pass | 627 | SSIM 0.980 |
| avi-canon-mjpeg-pcm | gif | pass | 1968 |  |
| avi-canon-mjpeg-pcm | m4a | pass | 253 |  |
| avi-mpeg4-asp-ac3 | mp4 | pass | 463 | SSIM 0.980 |
| avi-mpeg4-asp-ac3 | m4a | pass | 194 |  |
| asf-wmv-msmpeg4-wma | mp4 | fail | 649 | SSIM 0.847 |
| asf-wmv-msmpeg4-wma | m4a | pass | 132 |  |
| asf-wmv-msmpeg4-wma | mp3 | pass | 149 |  |
| mkv-wmv2-vorbis | mp4 | pass | 431 | SSIM 0.954 |
| mkv-wmv2-vorbis | m4a | pass | 196 |  |
| mp4-h264-high10 | mov | pass | 89 | SSIM 1.000 |
| mp4-android-rotated-90 | mov | pass | 48 | SSIM 1.000 |
| mp4-android-rotated-90 | gif | pass | 2640 |  |
| mp4-hevc-no-audio | mov | pass | 50 | SSIM 1.000 |
| mp4-hevc-no-audio | gif | pass | 1810 |  |
| mp4-2video-2audio | mov | pass | 139 | SSIM 1.000 |
| mp4-2video-2audio | m4a | pass | 195 |  |
| mp3-id3-png-cover | m4a | pass | 97 |  |
| mp3-id3-png-cover | wav | pass | 31 |  |
| mp3-id3-png-cover | flac | pass | 29 |  |
| mp3-id3-png-cover | ogg | pass | 53 |  |
| flac-24bit-96khz | alac | pass | 117 |  |
| flac-24bit-96khz | wav | pass | 44 |  |
| flac-24bit-96khz | mp3 | pass | 108 |  |
| flac-24bit-96khz | m4a | pass | 81 |  |
| flac-6ch-5.1 | m4a | pass | 53 |  |
| flac-6ch-5.1 | alac | pass | 65 |  |
| flac-6ch-5.1 | wav | pass | 84 |  |
| flac-6ch-5.1 | mp3 | pass | 56 |  |
| flac-8ch-7.1 | m4a | pass | 85 |  |
| flac-8ch-7.1 | wav | pass | 27 |  |
| ogg-vorbis-mono | mp3 | pass | 58 |  |
| ogg-vorbis-mono | m4a | pass | 109 |  |
| ogg-vorbis-mono | wav | pass | 29 |  |
| opus-stereo | mp3 | pass | 59 |  |
| opus-stereo | m4a | pass | 84 |  |
| opus-stereo | wav | pass | 27 |  |
| wma-v2 | mp3 | pass | 85 |  |
| wma-v2 | m4a | pass | 128 |  |
| wma-v2 | wav | pass | 55 |  |
| caf-alac | m4a | pass | 27 |  |
| caf-alac | flac | pass | 32 |  |
| caf-alac | wav | pass | 27 |  |
| caf-alac | mp3 | pass | 26 |  |
| pdf-progit-501-pages | png | pass | 86064 |  |
| pdf-progit-501-pages | jpeg | pass | 15662 |  |
| pdf-progit-501-pages | txt | pass | 9768 |  |
| pdf-progit-501-pages | docx | skipped | 17256 |  |
| pdf-password-libreoffice | png | pass | 34 |  |
| pdf-password-libreoffice | txt | pass | 27 |  |
| pdf-password-libreoffice | docx | pass | 39 |  |
| pdf-scanned-gutenberg-page | png | pass | 241 |  |
| pdf-scanned-gutenberg-page | jpeg | pass | 77 |  |
| pdf-scanned-gutenberg-page | txt | pass | 3058 |  |
| pdf-scanned-gutenberg-page | docx | skipped | 3266 |  |
| pdf-scanned-rotated-4pages | png | pass | 966 |  |
| pdf-scanned-rotated-4pages | txt | pass | 36663 |  |
| pdf-acroform-irs-1040 | png | pass | 502 |  |
| pdf-acroform-irs-1040 | txt | pass | 170 |  |
| pdf-xfa-dynamic-form | png | pass | 28 |  |
| pdf-xfa-dynamic-form | txt | pass | 153 |  |
| pdf-a1b-ghostscript | png | pass | 279 |  |
| pdf-a1b-ghostscript | txt | pass | 141 |  |
| pdf-a2b-verapdf-pass | png | pass | 140 |  |
| pptx-google-slides-export | pdf | pass | 117 | PDF/A not claimed |
| pptx-google-slides-export | png | pass | 177 |  |
| pptx-google-slides-export | key | skipped |  |  |
| pptx-powerpoint-charts-tables-groups | pdf | pass | 960 | PDF/A not claimed |
| pptx-powerpoint-charts-tables-groups | png | pass | 4342 |  |
| pptx-powerpoint-charts-tables-groups | odp | fail |  |  |
| xls-biff8-real-world | xlsx | skipped | 222 |  |
| xls-biff8-real-world | pdf | pass | 424 | PDF/A not claimed |
| xls-biff8-real-world | csv | pass | 44 |  |
| xls-biff8-real-world | ods | skipped | 201 |  |
| xlsx-formulas-merges-charts | pdf | pass | 135 | PDF/A not claimed |
| xlsx-formulas-merges-charts | csv | pass | 212 |  |
| xlsx-formulas-merges-charts | ods | skipped | 85 |  |
| xlsx-50000-merged-cells | pdf | pass | 968 | PDF/A not claimed |
| xlsx-50000-merged-cells | csv | pass | 910 |  |
| docx-images-in-tables | pdf | pass | 460 | PDF/A not claimed |
| docx-images-in-tables | odt | fail | 30 |  |
| docx-images-in-tables | txt | pass | 91 |  |
| docx-images-in-tables | html | pass | 152 |  |
| docx-chartex | pdf | pass | 24 | PDF/A not claimed |
| docx-chartex | odt | skipped | 20 |  |
| docx-truncated-zip | pdf | pass | 34 |  |
| docx-truncated-zip | txt | pass | 144 |  |
| odt-text-document | pdf | pass | 226 | PDF/A not claimed |
| odt-text-document | docx | skipped | 38 |  |
| odt-text-document | txt | pass | 25 |  |
| ods-table-with-title | xlsx | skipped | 137 |  |
| ods-table-with-title | pdf | pass | 33 | PDF/A not claimed |
| ods-table-with-title | csv | pass | 53 |  |
| odp-presentation | pptx | fail |  |  |
| odp-presentation | pdf | fail |  |  |
| odp-presentation | png | fail |  |  |
| keynote-2013-iwa | pdf | fail |  |  |
| keynote-2013-iwa | pptx | fail |  |  |
| keynote-2013-iwa | jpeg | fail |  |  |
| keynote-2018-zipped-bundle | pdf | fail |  |  |
| keynote-2018-zipped-bundle | pptx | fail |  |  |
| pages-2013-iwa | pdf | fail |  |  |
| pages-2013-iwa | docx | fail |  |  |
| numbers-2013-iwa | pdf | fail |  |  |
| numbers-2013-iwa | xlsx | fail |  |  |
| numbers-2013-iwa | csv | fail |  |  |
| zip-nested-office-docs | extract | skipped | 22 |  |
| targz-zlib-source | extract | pass | 119 | no checker for . |
| 7z-umlaut-solid | extract | pass | 58 |  |
| 7z-encrypted | extract | pass | 32 |  |
| 7z-data-corrupted | extract | pass | 33 |  |
| rar3-unicode-names | extract | fail | 35 |  |
| rar5-encrypted | extract | pass | 40 |  |
| jpeg-cmyk-adobe | png | pass | 158 | SSIM 1.000 |
| jpeg-cmyk-adobe | pdf | pass | 38 | PDF/A not claimed |
| jpeg-cmyk-adobe | heic | pass | 90 | SSIM 0.996 |
| jpeg-cmyk-adobe | webp | pass | 138 | SSIM 0.990 |
| jpeg-cmyk-small | png | pass | 33 | SSIM 1.000 |
| png-16bit-hdr-room | tiff | pass | 56 | SSIM 1.000 |
| png-16bit-hdr-room | jpeg | pass | 34 | SSIM 0.993 |
| png-16bit-hdr-room | heic | pass | 92 | SSIM 0.995 |
| png-16bit-hdr-room | avif | fail |  |  |
| gif-animated-42-frames | webp | pass | 406 | SSIM 0.969 |
| gif-animated-42-frames | png | pass | 99 | SSIM 1.000 |
| gif-animated-42-frames | heic | pass | 39 | SSIM 0.969 |
| webp-animated-42-frames | gif | pass | 27 | SSIM 1.000 |
| webp-animated-42-frames | png | pass | 173 | SSIM 1.000 |
| avif-10bit-hdr-p3 | jpeg | pass | 907 | SSIM 0.997 |
| avif-10bit-hdr-p3 | png | pass | 4248 | SSIM 1.000 |
| avif-10bit-hdr-p3 | heic | pass | 426 | SSIM 0.999 |
| avif-10bit-hdr-p3 | tiff | pass | 595 | SSIM 1.000 |
| avif-sequence-animated | gif | pass | 281 |  |
| avif-sequence-animated | png | pass | 65 |  |
| tiff-multipage | pdf | pass | 32 | PDF/A not claimed |
| tiff-multipage | png | pass | 35 | SSIM 1.000 |
| tiff-multipage | jpeg | pass | 134 | SSIM 1.000 |
| tiff-ifd-loop | pdf | pass | 158 |  |
| tiff-ifd-loop | png | pass | 159 |  |
| svg-inkscape-filters | png | pass | 12836 | SSIM not measured |
| svg-inkscape-filters | pdf | pass | 12664 | PDF/A not claimed |
| svg-inkscape-filters | jpeg | pass | 7660 | SSIM not measured |
| svg-inkscape-i18n-text | png | pass | 202 | SSIM 0.997 |
| svg-inkscape-i18n-text | pdf | pass | 99 | PDF/A not claimed |
| psd-layer-effects | png | pass | 44 | SSIM 1.000 |
| psd-layer-effects | jpeg | pass | 159 | SSIM 0.998 |
| psd-layer-effects | tiff | pass | 35 | SSIM 1.000 |
| psd-layer-effects | pdf | pass | 34 | PDF/A not claimed |
| psd-cmyk-spot-channels | png | fail | 135 | SSIM 0.424 |
| psd-cmyk-spot-channels | jpeg | pass | 33 | SSIM 1.000 |
| psd-cmyk-spot-channels | tiff | pass | 117 | SSIM 1.000 |
| heic-samsung-200mp-gainmap | jpeg | pass | 66693 | SSIM 0.998 |
| heic-samsung-200mp-gainmap | png | pass | 64326 | SSIM 1.000 |
| heic-samsung-200mp-gainmap | tiff | pass | 76650 | SSIM 1.000 |
| jpeg-exif-orientation-6 | png | pass | 220 | SSIM 1.000 |
| jpeg-exif-orientation-6 | heic | pass | 106 | SSIM 0.997 |
| jpeg-exif-orientation-6 | webp | pass | 435 | SSIM 0.996 |
| jpeg-exif-orientation-6 | pdf | pass | 200 | PDF/A not claimed |
| gif-decompression-bomb | png | pass | 108 |  |
| gif-decompression-bomb | jpeg | pass | 179 |  |
| gen-pdf-500-pages | png | pass | 68363 |  |
| gen-pdf-500-pages | jpeg | pass | 15559 |  |
| gen-pdf-password | png | pass | 47 |  |
| gen-pdf-password | txt | pass | 62 |  |
| gen-zip-truncated | extract | pass | 232 |  |
| gen-name-image | png | pass | 62 | SSIM 1.000 |
| gen-name-image | heic | pass | 59 | SSIM 0.996 |
| gen-name-image | webp | pass | 242 | SSIM 0.990 |
| gen-name-image | tiff | pass | 24 | SSIM 1.000 |
| gen-name-image | gif | pass | 39 | SSIM 0.999 |
| gen-name-image | bmp | pass | 140 | SSIM 1.000 |
| gen-name-image | pdf | pass | 26 | PDF/A not claimed |
| gen-name-video | mp4 | pass | 1248 | SSIM 1.000 |
| gen-name-video | mov | pass | 1040 | SSIM 1.000 |
| gen-name-video | webm | pass | 36214 | SSIM 0.980 |
| gen-name-video | avi | pass | 6517 | SSIM 0.947 |
| gen-name-video | wmv | pass | 5931 | SSIM 0.986 |
| gen-name-video | gif | pass | 23558 |  |
| gen-name-video | mp3 | pass | 653 |  |
| gen-name-video | m4a | pass | 973 |  |
| gen-name-pdf | png | pass | 86932 |  |
| gen-name-pdf | jpeg | pass | 16600 |  |
| gen-name-pdf | docx | skipped | 19400 |  |
| gen-name-pdf | txt | pass | 8411 |  |
| gen-name-pdf | markdown | pass | 8214 |  |
| gen-name-pdf | rtf | pass | 8779 |  |
| gen-name-pdf | html | pass | 18625 |  |
| gen-name-pdf | epub | pass | 18836 |  |
| gen-name-pdf | pptx | skipped | 29731 |  |
| gen-name-pdf | xlsx | skipped | 8894 |  |
| gen-name-audio | m4a | pass | 122 |  |
| gen-name-audio | wav | pass | 26 |  |
| gen-name-audio | aiff | pass | 58 |  |
| gen-name-audio | flac | pass | 139 |  |
| gen-name-audio | ogg | pass | 430 |  |
| gen-name-audio | opus | pass | 332 |  |
| gen-name-audio | wma | pass | 249 |  |
| gen-name-audio | alac | pass | 31 |  |
| gen-icloud-stub | png | pass |  |  |
