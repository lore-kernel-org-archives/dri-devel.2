Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17584606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 18:38:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KfKn66Uh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iADziUtT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6A7AB10E74C;
	Fri, 11 Dec 2026 18:38:10 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E953510EE81
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 18:37:58 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BBGuBWD787107
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 18:37:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 He9v0ddyuTxrmnMR5oNf7DDwOnjmUnGMuh8Kd+n5sNI=; b=KfKn66Uh1SbGpoAQ
 hr7LaqhWPdUEe+jpaG0KNr/kXEo1SqRB4oJa7QSsVrUUDYk88utnvtBU2k6XJBXh
 52Xy06mq3Dvjh0gP8RKunV9atwv8Zpz4lCwmcgD7B7DamRbwrhp+y6dIu7YhBA34
 Pfuyo0M9L4CfTh8oLtY9w50F39/AiyuB7QHxWvooULo87SaMCg7IbcQ5U3bo354W
 9Mmuo0jY32KMUWF8PZGHggyxtDFegi8NBV9VT5oM/rwnKla/kr8dQLlALG2PpxoT
 pccvXL8lmc9IqTvkMhQxPmgkSk9HN8f0nxSh+1YwggV4Afl129NU95O8IgaCLret
 MyHsCA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbsv2u33-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 18:37:48 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-55b9c13273dso18185881cf.1
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 10:37:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797014267; x=1797619067;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=He9v0ddyuTxrmnMR5oNf7DDwOnjmUnGMuh8Kd+n5sNI=;
 b=iADziUtTrkQGwnn6L6PPJaU3aNTvCNfmfxOhfXYXz0WFghL3vs/JQofeUNmNgof6fD
 5fBu6jc+BnAoeyAsvvSTtsdV7TKD+gYHZR7vRFlufTXxnqZRFeUzzHjMC20AJ8II+0+3
 B2qLYH2sZPthw+sWW2vka+2/kczMdYdcr9bIZekLynMjZ6vCpRc+tuRTzWM+T8F8kGBc
 bKkma2rnA0zfLb3H73ZeE2F5KgVHtB+58stUMvg6Mt1AFGRk1iDx8Qw0/mvnTvrueupe
 JIFnpxQdgdmoz6fs7r3PKlp+n5TUhA0CpVodhq7jtbfATOO/KQQEd/UHlIMATpQdDb71
 wwsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797014267; x=1797619067;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=He9v0ddyuTxrmnMR5oNf7DDwOnjmUnGMuh8Kd+n5sNI=;
 b=QW5lIsZ5X/K18qR1Xj/tryY8ZE4cTHoVvWVBphFpNeHE+QcMdz3K9l5O67Fr1k6XG6
 cnxpFQnZgq3UV9wDvOcH4VwNl9ZhqdNhLSNHnH1pCPFNpLtmpIWuR86tj2UWhFOLrYpt
 BF5hOcvVAD6rzHveKHfy+H2RqtY5NEou64swgy6W9tiIdY6b0X75VvfF95TeFaKor47w
 PhsleVUbIRUSy0VnooulTXizHaRih/X6Mrjk0gYUknsHNBlZSNNggtLoCbdGXKAA2sMP
 h46XcqQb+lVelH+P4C0gLkzsdFRr7fwZTfb4sK4nEKtigbh1ObdG1T6yWGpxPjUMwtiS
 RyNQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHUbM8Fmi2N8063n4HUSLKl4HysvIeuXxjhdhuJPafh45k3/vibiqR4u5H/2K4M1jJKhYbRvgxiuSs=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/nLNW6QnnUudRvnvDvOUv190Sf4xFhVxqTD36ZkTBPUBHwCowp
 o+m5BscfAEiz19VMu5qS0DnXwNqk7Tj7yuS0x+WmBj7N8mRX6QYFErRR963Kx/+BdW/ZHbZoNy+
 T0cdIIOR2lIZiw7Ehb+fzSNI+fWDAdOB9Y5skc4VumUuBrn4Hoi2QjL2wWZQfBgnEuH/mFHY=
X-Gm-Gg: AZFdTZcbqZJzog5BJ4bVLxPfyQ6b6yeJhpG8VSkdMNNiJB32/Z8o3B1vGF4l/LpSggv
 wEM++uw6apToJgs+hLW2Ut53tRiO6IP9E6icfoKBWHuiPBUndvxdJY4iEMCd6i8JZsDkQUfseVM
 s2S2Q8gx8DNl9tbFocf8wkpyPhgFaZlf5dCRBZsDmRonLWothbsACo7uDHTT7OaDSLlJnhetcsg
 xO5Cy2b1K/jvAyWxFPW0OkOtWBp4YdXPnEQd57mkJHeOM1JzUwkrXRDSTXdWtJkojPosSQXbjSR
 6gbdN52kOLUxxlY9kRMwrY9siMOULs7fXeB/IDEKNE0W+0nn/wPDPt4TEinIKldFSLjBoI27Let
 ye0Ref0EFlYBkNK5xQcWVdyt5Ii+h+PqJ89ZfF3xD87z9LG2RFH78lBEsCVF/MVi21oEtnOdG4t
 Hr1C2LZPO6PVBxR1Ajk42UO2M8fbXZgjD+cMtHTV1ilOaSatG229i2N0EAwpeTbg==
X-Received: by 2002:a05:622a:34b:b0:55a:5056:d3b9 with SMTP id
 d75a77b69052e-55e990ee911mr63622781cf.19.1797014266540; 
 Fri, 11 Dec 2026 10:37:46 -0800 (PST)
X-Received: by 2002:a05:622a:34b:b0:55a:5056:d3b9 with SMTP id
 d75a77b69052e-55e990ee911mr63622261cf.19.1797014265897; 
 Fri, 11 Dec 2026 10:37:45 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c504a67e41sm671539e87.83.2026.12.11.10.37.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:37:43 -0800 (PST)
Date: Fri, 11 Dec 2026 20:37:41 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Rob Clark <rob.clark@oss.qualcomm.com>
Cc: Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 Bryan O'Donoghue <bod@kernel.org>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Jordan Crouse <jordan@cosmicpenguin.net>,
 linux-media@vger.kernel.org,
 Nicolas Dufresne <nicolas.dufresne@collabora.com>,
 Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
 Robert Mader <robert.mader@collabora.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Tupili Krishna Gowtham Reddy <tupilikr@qti.qualcomm.com>
Subject: Re: [PATCH v2 5/8] drm/fourcc: describe the Qualcomm UBWC layout
Message-ID: <rs5t437t347kz4adrmcy5wiogldszqyc2gmj75gevwtlpwoks7@37oetntws7dp>
References: <20261106-ubwc-format-docs-v2-0-82949f88f030@oss.qualcomm.com>
 <20261106-ubwc-format-docs-v2-5-82949f88f030@oss.qualcomm.com>
 <CACSVV032apuRvawudR1ZhPPhHYH9Pkur0JHruN3rVcRBD9A_qw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CACSVV032apuRvawudR1ZhPPhHYH9Pkur0JHruN3rVcRBD9A_qw@mail.gmail.com>
X-Proofpoint-GUID: gQttNNuj-T3YSL8-Bj_I6m0ifuSzTIbT
X-Authority-Analysis: v=2.4 cv=EttHPicA c=1 sm=1 tr=0 ts=6b1c42fc cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=nrNJsVwv3dqPWtM2-JcA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3NCBTYWx0ZWRfX3O1ljVtYJ25U
 gNMrPfNwa1idIqQdVGJqUeVIjRDk6MmQUkJT2M/kQQTTPqbLoNRDZ/2njpSWRYRkKHuy6TkKUJi
 O6bOv+S+14GqnSPGxVCyq7hOSE7gihNxFCW+nAa5XoT+cdBZfCLQmMgkaltSCYJRv1n2FJU8j2m
 fnAhxQfH2hXp3CI5PF/oekOWkRPVT/mv7Zoe43+pMm9M2Xv8aRY2br5OTygtLDkSEpEDQNcfh4n
 4frSfT0sZ5s+XhoLqzY2ogaus862odPrUUTN7f+mzgNvET8hMkcIKzTiPh4PfpM5YWiw54R2UgT
 wS2gQY0N1CT5RixUzxrujBycGRdSpuj3KQaWkOCdJcZei5OMsjkOcdklWyiNCk+NnUdJAxHyFai
 SzjgY0rykh8dSCoZdRZlHvibGjl+ew==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3NCBTYWx0ZWRfX7GSLGoZy2Ulg
 szk30UTVWULRlUoxrqZdaTI4TmcPAuqnLIV8cvBtBQYpRw2ywmcFSe6radE7PO1z3wQPp4Q0pjV
 d6keOkAdKe061Vo7sJOSbx2FGbpH98M=
X-Proofpoint-ORIG-GUID: gQttNNuj-T3YSL8-Bj_I6m0ifuSzTIbT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 phishscore=0 spamscore=0 lowpriorityscore=0
 suspectscore=0 malwarescore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612110074
X-BeenThere: dri-devel@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Direct Rendering Infrastructure - Development
 <dri-devel.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/dri-devel>
List-Post: <mailto:dri-devel@lists.freedesktop.org>
List-Help: <mailto:dri-devel-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/dri-devel>,
 <mailto:dri-devel-request@lists.freedesktop.org?subject=subscribe>
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 10:05:18AM -0800, Rob Clark wrote:
> On Fri, Nov 6, 2026 at 5:44 AM Dmitry Baryshkov
> <dmitry.baryshkov@oss.qualcomm.com> wrote:
> >
> > The DRM_FORMAT_MOD_QCOM_COMPRESSED description talks about macrotiles
> > but does not say where the metadata is, what the pitch refers to or how
> > large the planes are. The msm driver derives all of that from the width
> > and the height, and the GPU drivers and video decoders allocate buffers
> > to match, so the layout is uAPI whether it is written down or not.
> >
> > Document it for the formats the display controller supports: the
> > metadata before the data in each plane, the tile sizes and alignments,
> > and the CbCr plane following the Y plane in the first buffer. The
> > display controller has always fetched it from there, ignoring
> > offsets[1] and pitches[1], and existing userspace depends on it: turnip
> > reports offset 0 for both planes. V4L2_PIX_FMT_QC08C and
> > V4L2_PIX_FMT_QC10C are the same layouts for NV12 and P030.
> >
> > The layout is stricter than the display controller or the camera need,
> > as they can address the metadata and the data of each plane separately,
> > but other users depend on it. The video firmware takes a single address
> > per frame and places all four sections itself, and the Adreno texture
> > descriptor for multi-planar YUV has only one address per plane, finding
> > the data after the metadata. Buffers shared with these devices have
> > to follow it.
> >
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > ---
> >  include/uapi/drm/drm_fourcc.h | 64 ++++++++++++++++++++++++++++++++++++++-----
> >  1 file changed, 57 insertions(+), 7 deletions(-)
> >
> > diff --git a/include/uapi/drm/drm_fourcc.h b/include/uapi/drm/drm_fourcc.h
> > index 0bb049f91524..2c9f56df64c0 100644
> > --- a/include/uapi/drm/drm_fourcc.h
> > +++ b/include/uapi/drm/drm_fourcc.h
> > @@ -820,13 +820,63 @@ extern "C" {
> >  /*
> >   * Qualcomm Compressed Format
> >   *
> > - * Refers to a compressed variant of the base format that is compressed.
> > - * Implementation may be platform and base-format specific.
> > - *
> > - * Each macrotile consists of m x n (mostly 4 x 4) tiles.
> > - * Pixel data pitch/stride is aligned with macrotile width.
> > - * Pixel data height is aligned with macrotile height.
> > - * Entire pixel data buffer is aligned with 4k(bytes).
> > + * Universal Bandwidth Compression (UBWC), a lossless compression used by the
> > + * GPU, display controller, video accelerators and camera. The compressed
> > + * contents depend on the UBWC version and memory configuration of the
> > + * platform and are only meant to be accessed by the hardware. The layout of
> > + * the buffer depends only on the format and the size.
> > + *
> > + * Each plane consists of a metadata section followed by a data section, and
> > + * the planes follow each other, all in the buffer referenced by handles[0],
> > + * starting at offsets[0]. Each section starts on a 4096-byte boundary and its
> > + * size is rounded up to a multiple of 4096 bytes. The metadata holds one byte
> > + * for each tile of the data. pitches[0] is the stride of the first plane's
> > + * data and must match the value below; all other strides and offsets are
> > + * computed from the width and height of the framebuffer.
> > + *
> > + * For a width x height framebuffer, with subsampled planes being
> > + * DIV_ROUND_UP(width, 2) x DIV_ROUND_UP(height, 2) samples:
> > + *
> > + * RGB formats with 2 or 4 bytes per pixel (cpp), one plane:
> > + *   data: pitch ALIGN(width * cpp, 256), ALIGN(height, 16) lines
> > + *   metadata: 16x4 pixel tiles, stride ALIGN(DIV_ROUND_UP(width, 16), 64),
> > + *   ALIGN(DIV_ROUND_UP(height, 4), 16) lines
> > + *
> > + * DRM_FORMAT_NV12, two planes, Y then CbCr (V4L2_PIX_FMT_QC08C):
> > + *   Y data: pitch ALIGN(width, 128), ALIGN(height, 32) lines
> > + *   Y metadata: 32x8 pixel tiles, stride ALIGN(DIV_ROUND_UP(width, 32), 64),
> > + *   ALIGN(DIV_ROUND_UP(height, 8), 16) lines
> > + *   CbCr data: pitch ALIGN(width, 128),
> > + *   ALIGN(DIV_ROUND_UP(height, 2), 32) lines
> > + *   CbCr metadata: 16x8 sample tiles,
> > + *   stride ALIGN(DIV_ROUND_UP(DIV_ROUND_UP(width, 2), 16), 64),
> > + *   ALIGN(DIV_ROUND_UP(DIV_ROUND_UP(height, 2), 8), 16) lines
> > + *
> > + * DRM_FORMAT_P010, two planes, Y then CbCr, 16 bits per sample:
> > + *   Y data: pitch ALIGN(width * 2, 256), ALIGN(height, 16) lines
> > + *   Y metadata: 32x4 pixel tiles, stride ALIGN(DIV_ROUND_UP(width, 32), 64),
> > + *   ALIGN(DIV_ROUND_UP(height, 4), 16) lines
> > + *   CbCr data: pitch ALIGN(width * 2, 256),
> > + *   ALIGN(DIV_ROUND_UP(height, 2), 16) lines
> > + *   CbCr metadata: 16x4 sample tiles,
> > + *   stride ALIGN(DIV_ROUND_UP(DIV_ROUND_UP(width, 2), 16), 64),
> > + *   ALIGN(DIV_ROUND_UP(DIV_ROUND_UP(height, 2), 4), 16) lines
> > + *
> > + * DRM_FORMAT_P030, two planes, Y then CbCr (V4L2_PIX_FMT_QC10C):
> > + *   Y data: pitch DIV_ROUND_UP(width, 192) * 256, ALIGN(height, 16) lines
> > + *   Y metadata: 48x4 pixel tiles, stride ALIGN(DIV_ROUND_UP(width, 48), 64),
> > + *   ALIGN(DIV_ROUND_UP(height, 4), 16) lines
> > + *   CbCr data: pitch DIV_ROUND_UP(width, 192) * 256,
> > + *   ALIGN(DIV_ROUND_UP(height, 2), 16) lines
> > + *   CbCr metadata: 24x4 sample tiles,
> > + *   stride ALIGN(DIV_ROUND_UP(DIV_ROUND_UP(width, 2), 24), 64),
> > + *   ALIGN(DIV_ROUND_UP(DIV_ROUND_UP(height, 2), 4), 16) lines
> > + *
> > + * Two-plane images are allocated as a single buffer holding both planes,
> > + * with the CbCr metadata following the Y data, so the CbCr plane starts at
> > + * offsets[0] + Y metadata size + Y data size. handles[1] must refer to the
> > + * same buffer as handles[0]; offsets[1] and pitches[1] are ignored, userspace
> > + * should set them to the CbCr plane offset and the CbCr data stride.
> 
> On the GPU side we have one pointer per plane (so two pointers for
> semi-planar, three for planar), but each pointer points to UBWC meta
> data, followed by color data at an offset as described above.  So
> maybe for the last para, wording like:
> 
> "For example, semi-planar images are allocated as a single buffer per
> logical plane, with each buffer containing both metadata and pixel
> data for that plane.

As I wrote, this would break Venus/Iris. There the firmware expects a
single address for the whole image.

> The pitches[n] is the pitch of the pixel data
> for that plane, with the size and pitch of the metadata derived from
> that.  For fully-planar (3 plane) images, the Cb and Cr planes must
> have the same pitch."

The patch doesn't document 3-plane formats, but I can add it.

> 
> BR,
> -R
> 
> >   */
> >  #define DRM_FORMAT_MOD_QCOM_COMPRESSED fourcc_mod_code(QCOM, 1)
> >
> >
> > --
> > 2.47.3
> >

-- 
With best wishes
Dmitry
