# Kumquat corpus

**231 of 238 conversions pass (97.1 %)**, judged by ffprobe, FFmpeg SSIM, sips, qpdf, veraPDF and LibreOffice. 1 more were skipped and are listed below with the reason.

Tools: ffmpeg yes, ffprobe yes, qpdf yes, sips yes, soffice yes, verapdf yes

| Category | Pass | Total |
| --- | ---: | ---: |
| archive | 7 | 8 |
| audio | 35 | 35 |
| heic | 11 | 12 |
| image | 51 | 53 |
| iphone-video | 18 | 18 |
| office | 41 | 41 |
| other | 1 | 1 |
| pdf | 34 | 34 |
| vfr | 3 | 3 |
| video | 30 | 33 |

## Not passing

| File | Target | Verdict | Why | ms |
| --- | --- | --- | --- | ---: |
| heic-iphone13pro-hdr-gainmap | avif | fail | not-offered |  |
| webm-av1 | mp4 | fail | error: webm-av1.webm: ffmpeg: IOServiceMatchingfailed for: AppleM2ScalerParavirtDriver | 392 |
| webm-av1 | gif | fail | error: webm-av1.webm: ffmpeg: [out#0/gif @ 0x6000025b0540] Error writing trailer: Invalid argument | 25 |
| asf-wmv-msmpeg4-wma | mp4 | fail | asf-wmv-msmpeg4-wma.mp4: SSIM 0.847 < 0.90 | 418 |
| pptx-google-slides-export | key | skipped | no app on this Mac writes Keynote |  |
| rar3-unicode-names | extract | fail | error: rar3-unicode-names.rar: tar: tar: Error exit delayed from previous errors. | 39 |
| png-16bit-hdr-room | avif | fail | not-offered |  |
| psd-cmyk-spot-channels | png | fail | psd-cmyk-spot-channels.png: SSIM 0.424 < 0.95 | 39 |

## Every conversion

| File | Target | Verdict | ms | Notes |
| --- | --- | --- | ---: | --- |
| heic-iphone13pro-hdr-gainmap | jpeg | pass | 200 | SSIM 0.998 |
| heic-iphone13pro-hdr-gainmap | png | pass | 763 | SSIM 1.000 |
| heic-iphone13pro-hdr-gainmap | avif | fail |  |  |
| heic-iphone13pro-hdr-gainmap | tiff | pass | 185 | SSIM 1.000 |
| heic-iphone11pro-livephoto-still | jpeg | pass | 164 | SSIM 0.999 |
| heic-iphone11pro-livephoto-still | png | pass | 1749 | SSIM 1.000 |
| heic-iphone11pro-livephoto-still | tiff | pass | 875 | SSIM 1.000 |
| heic-iphone11pro-livephoto-still | pdf | pass | 2438 | PDF/A not claimed |
| heic-iphone8-ios11 | jpeg | pass | 77 | SSIM 0.999 |
| heic-iphone8-ios11 | png | pass | 1716 | SSIM 1.000 |
| heic-visionpro-spatial-stereo | jpeg | pass | 157 | SSIM 0.999 |
| heic-visionpro-spatial-stereo | png | pass | 714 | SSIM 1.000 |
| mov-iphone12pro-hevc-hlg-dolbyvision-8.4 | mp4 | pass | 144 | SSIM 1.000 |
| mov-iphone12pro-hevc-hlg-dolbyvision-8.4 | hevc | pass | 6914 | SSIM 0.995 |
| mov-iphone12pro-hevc-hlg-dolbyvision-8.4 | gif | pass | 30994 |  |
| mov-iphone12pro-hevc-hlg-dolbyvision-8.4 | mp3 | pass | 302 |  |
| mov-iphone12pro-hevc-hlg-dolbyvision-8.4 | m4a | pass | 37 |  |
| mov-iphone14pro-livephoto-video | mp4 | pass | 32 | SSIM 1.000 |
| mov-iphone14pro-livephoto-video | gif | pass | 2379 |  |
| mov-iphone14pro-livephoto-video | snapshot | pass | 217 |  |
| mov-iphoneX-h264-rotated-vfr | mp4 | pass | 79 | SSIM 1.000 |
| mov-iphoneX-h264-rotated-vfr | gif | pass | 3860 |  |
| mov-iphoneX-h264-rotated-vfr | m4a | pass | 152 |  |
| mp4-dolbyvision-profile8.1 | mov | pass | 32 | SSIM 1.000 |
| mp4-dolbyvision-profile8.1 | hevc | pass | 42 | SSIM 1.000 |
| mp4-dolbyvision-profile8.1 | gif | pass | 1109 |  |
| mp4-dolbyvision-profile5 | mov | pass | 53 | SSIM 1.000 |
| mp4-dolbyvision-profile5 | hevc | pass | 901 | SSIM 0.991 |
| mp4-hevc-hdr10-pq | mov | pass | 26 | SSIM 1.000 |
| mp4-hevc-hdr10-pq | webm | pass | 3285 | SSIM 0.951 |
| mp4-obs-screen-recording-vfr | mov | pass | 108 | SSIM 1.000 |
| mp4-obs-screen-recording-vfr | gif | pass | 2461 |  |
| mp4-obs-screen-recording-vfr | m4a | pass | 28 |  |
| mkv-multi-audio-8-subtitles | mp4 | pass | 946 | SSIM 1.000 |
| mkv-multi-audio-8-subtitles | mov | pass | 1048 | SSIM 1.000 |
| mkv-multi-audio-8-subtitles | m4a | pass | 1156 |  |
| webm-vp9-720p | mp4 | pass | 2521 | SSIM 0.951 |
| webm-vp9-720p | gif | pass | 2246 |  |
| webm-av1 | mp4 | fail | 392 |  |
| webm-av1 | gif | fail | 25 |  |
| webm-multitrack-3video-2audio | mp4 | pass | 2690 | SSIM 1.000 |
| avi-canon-mjpeg-pcm | mp4 | pass | 320 | SSIM 0.980 |
| avi-canon-mjpeg-pcm | gif | pass | 895 |  |
| avi-canon-mjpeg-pcm | m4a | pass | 102 |  |
| avi-mpeg4-asp-ac3 | mp4 | pass | 251 | SSIM 0.980 |
| avi-mpeg4-asp-ac3 | m4a | pass | 76 |  |
| asf-wmv-msmpeg4-wma | mp4 | fail | 418 | SSIM 0.847 |
| asf-wmv-msmpeg4-wma | m4a | pass | 199 |  |
| asf-wmv-msmpeg4-wma | mp3 | pass | 221 |  |
| mkv-wmv2-vorbis | mp4 | pass | 267 | SSIM 0.954 |
| mkv-wmv2-vorbis | m4a | pass | 220 |  |
| mp4-h264-high10 | mov | pass | 42 | SSIM 1.000 |
| mp4-android-rotated-90 | mov | pass | 31 | SSIM 1.000 |
| mp4-android-rotated-90 | gif | pass | 2524 |  |
| mp4-hevc-no-audio | mov | pass | 41 | SSIM 1.000 |
| mp4-hevc-no-audio | gif | pass | 1514 |  |
| mp4-2video-2audio | mov | pass | 109 | SSIM 1.000 |
| mp4-2video-2audio | m4a | pass | 184 |  |
| mp3-id3-png-cover | m4a | pass | 24 |  |
| mp3-id3-png-cover | wav | pass | 35 |  |
| mp3-id3-png-cover | flac | pass | 70 |  |
| mp3-id3-png-cover | ogg | pass | 135 |  |
| flac-24bit-96khz | alac | pass | 215 |  |
| flac-24bit-96khz | wav | pass | 70 |  |
| flac-24bit-96khz | mp3 | pass | 109 |  |
| flac-24bit-96khz | m4a | pass | 85 |  |
| flac-6ch-5.1 | m4a | pass | 53 |  |
| flac-6ch-5.1 | alac | pass | 48 |  |
| flac-6ch-5.1 | wav | pass | 26 |  |
| flac-6ch-5.1 | mp3 | pass | 136 |  |
| flac-8ch-7.1 | m4a | pass | 99 |  |
| flac-8ch-7.1 | wav | pass | 25 |  |
| ogg-vorbis-mono | mp3 | pass | 107 |  |
| ogg-vorbis-mono | m4a | pass | 134 |  |
| ogg-vorbis-mono | wav | pass | 50 |  |
| opus-stereo | mp3 | pass | 42 |  |
| opus-stereo | m4a | pass | 68 |  |
| opus-stereo | wav | pass | 96 |  |
| wma-v2 | mp3 | pass | 112 |  |
| wma-v2 | m4a | pass | 111 |  |
| wma-v2 | wav | pass | 58 |  |
| caf-alac | m4a | pass | 26 |  |
| caf-alac | flac | pass | 25 |  |
| caf-alac | wav | pass | 30 |  |
| caf-alac | mp3 | pass | 26 |  |
| pdf-progit-501-pages | png | pass | 69627 |  |
| pdf-progit-501-pages | jpeg | pass | 10483 |  |
| pdf-progit-501-pages | txt | pass | 7734 |  |
| pdf-progit-501-pages | docx | pass | 17157 |  |
| pdf-password-libreoffice | png | pass | 97 |  |
| pdf-password-libreoffice | txt | pass | 57 |  |
| pdf-password-libreoffice | docx | pass | 33 |  |
| pdf-scanned-gutenberg-page | png | pass | 311 |  |
| pdf-scanned-gutenberg-page | jpeg | pass | 68 |  |
| pdf-scanned-gutenberg-page | txt | pass | 3349 |  |
| pdf-scanned-gutenberg-page | docx | pass | 3159 |  |
| pdf-scanned-rotated-4pages | png | pass | 997 |  |
| pdf-scanned-rotated-4pages | txt | pass | 30326 |  |
| pdf-acroform-irs-1040 | png | pass | 425 |  |
| pdf-acroform-irs-1040 | txt | pass | 150 |  |
| pdf-xfa-dynamic-form | png | pass | 99 |  |
| pdf-xfa-dynamic-form | txt | pass | 82 |  |
| pdf-a1b-ghostscript | png | pass | 405 |  |
| pdf-a1b-ghostscript | txt | pass | 108 |  |
| pdf-a2b-verapdf-pass | png | pass | 207 |  |
| pptx-google-slides-export | pdf | pass | 187 | PDF/A not claimed |
| pptx-google-slides-export | png | pass | 187 |  |
| pptx-google-slides-export | key | skipped |  |  |
| pptx-powerpoint-charts-tables-groups | pdf | pass | 828 | PDF/A not claimed |
| pptx-powerpoint-charts-tables-groups | png | pass | 3143 |  |
| pptx-powerpoint-charts-tables-groups | odp | pass | 5489 |  |
| xls-biff8-real-world | xlsx | pass | 167 |  |
| xls-biff8-real-world | pdf | pass | 447 | PDF/A not claimed |
| xls-biff8-real-world | csv | pass | 159 |  |
| xls-biff8-real-world | ods | pass | 230 |  |
| xlsx-formulas-merges-charts | pdf | pass | 51 | PDF/A not claimed |
| xlsx-formulas-merges-charts | csv | pass | 37 |  |
| xlsx-formulas-merges-charts | ods | pass | 55 |  |
| xlsx-50000-merged-cells | pdf | pass | 1176 | PDF/A not claimed |
| xlsx-50000-merged-cells | csv | pass | 745 |  |
| docx-images-in-tables | pdf | pass | 355 | PDF/A not claimed |
| docx-images-in-tables | odt | pass | 2107 |  |
| docx-images-in-tables | txt | pass | 166 |  |
| docx-images-in-tables | html | pass | 53 |  |
| docx-chartex | pdf | pass | 37 | PDF/A not claimed |
| docx-chartex | odt | pass | 1870 |  |
| docx-truncated-zip | pdf | pass | 43 |  |
| docx-truncated-zip | txt | pass | 167 |  |
| odt-text-document | pdf | pass | 205 | PDF/A not claimed |
| odt-text-document | docx | pass | 39 |  |
| odt-text-document | txt | pass | 32 |  |
| ods-table-with-title | xlsx | pass | 169 |  |
| ods-table-with-title | pdf | pass | 65 | PDF/A not claimed |
| ods-table-with-title | csv | pass | 40 |  |
| odp-presentation | pptx | pass | 1858 |  |
| odp-presentation | pdf | pass | 1705 | PDF/A not claimed |
| odp-presentation | png | pass | 1699 |  |
| keynote-2013-iwa | pdf | pass | 1628 | PDF/A not claimed |
| keynote-2013-iwa | pptx | pass | 1556 |  |
| keynote-2013-iwa | jpeg | pass | 1756 |  |
| keynote-2018-zipped-bundle | pdf | pass | 1599 | PDF/A not claimed |
| keynote-2018-zipped-bundle | pptx | pass | 1632 |  |
| pages-2013-iwa | pdf | pass | 1531 | PDF/A not claimed |
| pages-2013-iwa | docx | pass | 1541 |  |
| numbers-2013-iwa | pdf | pass | 1643 | PDF/A not claimed |
| numbers-2013-iwa | xlsx | pass | 1632 |  |
| numbers-2013-iwa | csv | pass | 1511 |  |
| zip-nested-office-docs | extract | pass | 127 |  |
| targz-zlib-source | extract | pass | 36 | no checker for . |
| 7z-umlaut-solid | extract | pass | 40 |  |
| 7z-encrypted | extract | pass | 39 |  |
| 7z-data-corrupted | extract | pass | 121 |  |
| rar3-unicode-names | extract | fail | 39 |  |
| rar5-encrypted | extract | pass | 163 |  |
| jpeg-cmyk-adobe | png | pass | 51 | SSIM 1.000 |
| jpeg-cmyk-adobe | pdf | pass | 33 | PDF/A not claimed |
| jpeg-cmyk-adobe | heic | pass | 77 | SSIM 0.996 |
| jpeg-cmyk-adobe | webp | pass | 108 | SSIM 0.990 |
| jpeg-cmyk-small | png | pass | 39 | SSIM 1.000 |
| png-16bit-hdr-room | tiff | pass | 33 | SSIM 1.000 |
| png-16bit-hdr-room | jpeg | pass | 36 | SSIM 0.993 |
| png-16bit-hdr-room | heic | pass | 56 | SSIM 0.995 |
| png-16bit-hdr-room | avif | fail |  |  |
| gif-animated-42-frames | webp | pass | 276 | SSIM 0.969 |
| gif-animated-42-frames | png | pass | 35 | SSIM 1.000 |
| gif-animated-42-frames | heic | pass | 39 | SSIM 0.969 |
| webp-animated-42-frames | gif | pass | 41 | SSIM 1.000 |
| webp-animated-42-frames | png | pass | 161 | SSIM 1.000 |
| avif-10bit-hdr-p3 | jpeg | pass | 357 | SSIM 0.997 |
| avif-10bit-hdr-p3 | png | pass | 3891 | SSIM 1.000 |
| avif-10bit-hdr-p3 | heic | pass | 513 | SSIM 0.999 |
| avif-10bit-hdr-p3 | tiff | pass | 476 | SSIM 1.000 |
| avif-sequence-animated | gif | pass | 159 |  |
| avif-sequence-animated | png | pass | 35 |  |
| tiff-multipage | pdf | pass | 38 | PDF/A not claimed |
| tiff-multipage | png | pass | 30 | SSIM 1.000 |
| tiff-multipage | jpeg | pass | 33 | SSIM 1.000 |
| tiff-ifd-loop | pdf | pass | 46 |  |
| tiff-ifd-loop | png | pass | 35 |  |
| svg-inkscape-filters | png | pass | 11608 | SSIM not measured |
| svg-inkscape-filters | pdf | pass | 12919 | PDF/A not claimed |
| svg-inkscape-filters | jpeg | pass | 6293 | SSIM not measured |
| svg-inkscape-i18n-text | png | pass | 312 | SSIM 0.997 |
| svg-inkscape-i18n-text | pdf | pass | 210 | PDF/A not claimed |
| psd-layer-effects | png | pass | 59 | SSIM 1.000 |
| psd-layer-effects | jpeg | pass | 30 | SSIM 0.998 |
| psd-layer-effects | tiff | pass | 33 | SSIM 1.000 |
| psd-layer-effects | pdf | pass | 32 | PDF/A not claimed |
| psd-cmyk-spot-channels | png | fail | 39 | SSIM 0.424 |
| psd-cmyk-spot-channels | jpeg | pass | 34 | SSIM 1.000 |
| psd-cmyk-spot-channels | tiff | pass | 33 | SSIM 1.000 |
| heic-samsung-200mp-gainmap | jpeg | pass | 108294 | SSIM 0.998 |
| heic-samsung-200mp-gainmap | png | pass | 86994 | SSIM 1.000 |
| heic-samsung-200mp-gainmap | tiff | pass | 84185 | SSIM 1.000 |
| jpeg-exif-orientation-6 | png | pass | 223 | SSIM 1.000 |
| jpeg-exif-orientation-6 | heic | pass | 119 | SSIM 0.997 |
| jpeg-exif-orientation-6 | webp | pass | 327 | SSIM 0.996 |
| jpeg-exif-orientation-6 | pdf | pass | 331 | PDF/A not claimed |
| gif-decompression-bomb | png | pass | 28 |  |
| gif-decompression-bomb | jpeg | pass | 101 |  |
| gen-pdf-500-pages | png | pass | 79433 |  |
| gen-pdf-500-pages | jpeg | pass | 7752 |  |
| gen-pdf-password | png | pass | 164 |  |
| gen-pdf-password | txt | pass | 75 |  |
| gen-zip-truncated | extract | pass | 167 |  |
| gen-name-image | png | pass | 49 | SSIM 1.000 |
| gen-name-image | heic | pass | 58 | SSIM 0.996 |
| gen-name-image | webp | pass | 57 | SSIM 0.990 |
| gen-name-image | tiff | pass | 169 | SSIM 1.000 |
| gen-name-image | gif | pass | 123 | SSIM 0.999 |
| gen-name-image | bmp | pass | 24 | SSIM 1.000 |
| gen-name-image | pdf | pass | 22 | PDF/A not claimed |
| gen-name-video | mp4 | pass | 986 | SSIM 1.000 |
| gen-name-video | mov | pass | 1022 | SSIM 1.000 |
| gen-name-video | webm | pass | 30948 | SSIM 0.980 |
| gen-name-video | avi | pass | 5395 | SSIM 0.947 |
| gen-name-video | wmv | pass | 5600 | SSIM 0.986 |
| gen-name-video | gif | pass | 25741 |  |
| gen-name-video | mp3 | pass | 642 |  |
| gen-name-video | m4a | pass | 1399 |  |
| gen-name-pdf | png | pass | 81007 |  |
| gen-name-pdf | jpeg | pass | 12192 |  |
| gen-name-pdf | docx | pass | 19996 |  |
| gen-name-pdf | txt | pass | 8513 |  |
| gen-name-pdf | markdown | pass | 7838 |  |
| gen-name-pdf | rtf | pass | 7762 |  |
| gen-name-pdf | html | pass | 16792 |  |
| gen-name-pdf | epub | pass | 17939 |  |
| gen-name-pdf | pptx | pass | 29239 |  |
| gen-name-pdf | xlsx | pass | 8404 |  |
| gen-name-audio | m4a | pass | 170 |  |
| gen-name-audio | wav | pass | 30 |  |
| gen-name-audio | aiff | pass | 29 |  |
| gen-name-audio | flac | pass | 47 |  |
| gen-name-audio | ogg | pass | 222 |  |
| gen-name-audio | opus | pass | 235 |  |
| gen-name-audio | wma | pass | 67 |  |
| gen-name-audio | alac | pass | 27 |  |
| gen-icloud-stub | png | pass |  |  |
