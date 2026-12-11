Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16E8C606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 18:05:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cSUi2C9J;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BSmelO0x
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7560810EE50;
	Fri, 11 Dec 2026 18:05:43 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C867210EE44
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 18:05:31 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BBH48uj4071031
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 18:05:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:reply-to:subject:to; s=
 qcppdkim1; bh=pfTXmzi8hcgYYV2j1Cu0VcPZtg+oh5yq/QQJ8SsTQTk=; b=cS
 Ui2C9Jono3dvHMj7Xquweta9/BF0ecQwm+AXpzqgZJ8xdWQUp2UqrJ68/JJnPoFl
 4DMK8UoLvcmKGSXii9tNbhXN8erP4CovDXiUFFn+gpKh/Wj791mYRB8/Xj1jlsZe
 5pBMQ//7uK7Ppu15/aqj8BP9AnqAkXkrzt2cf71okIp3ykpDoDwzssmGcY00DpZd
 IVFjzzWDr3TLCeDqDLNN8Ca40Zp1Tbnx/NUiRzv3dcfvIJsdMbV03tAVsWaA/DqB
 3SKLD8xgLpCXERPWnrMBxnFH6w1n7fWPZvEJqflZ44OutQpAcI19ZpfP8CDJjgYQ
 2Oob0uUR8XXjYs+sh+Bg==
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com
 [209.85.161.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgn8h08au-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 18:05:30 +0000 (GMT)
Received: by mail-oo1-f69.google.com with SMTP id
 006d021491bc7-71ad1fd4f2eso1140730eaf.3
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 10:05:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797012330; cv=none;
 d=google.com; s=arc-20260327;
 b=LA2rnskkQTBGuBJBU8/fhhbz83RfjGSNurkjadnmYbR2s7KrL96SN71seKQ2TA5K38
 ifU9BhXfc7M5D5GypFVz00JrVxoYZHNfphktICs/gSPsb5WaVySB/ddnV9a1AGX7Heq/
 EStn7ITBO9evAm0zAukexMm1tQlI/OXxQmvPEXwL+t9UJ/n6IMP56lUNk2TYQP7x0/EB
 ppPI7J+xa8qCVmr2hXHozgp9+vA+Hm1dBsIXiD47+Zjb61yTpgLt/Cy0c634uypcmwdX
 hS2WTUTiyX13H88iFS0x/bGW6lyQv23PsMz1Nw++d/dOGtnjlyfTG6lSgOyaeTnsrA/S
 h6/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :reply-to:in-reply-to:references:mime-version:dkim-signature;
 bh=pfTXmzi8hcgYYV2j1Cu0VcPZtg+oh5yq/QQJ8SsTQTk=;
 fh=OW77xjVXj7vQw4SYHgwwoV8JZV9qLnnCXf9SZT8b2Ww=;
 b=bcCVTSz5MuV7xtiS17AQVfLnuZppHRH4W9wWD0+7TVaTZirnANK58zEG1awvmyPWfh
 5Jnrx6B7a+H+7SYmaChXzDjUg9fDvICk+CZtblHZh5IH4hJn/Q+EMkiZIf1Dw3B/zuZs
 s7SgsZXa6KpsKA+4S0SzBj04AGa97gJoAB57LIHNVJCTcl1njjbAHIjUZ+4BobauzEld
 9lGquyQtvyxTvBQNAWAnUEVBhioPMQ96RW2xBGNqJSKxgFU4B2u7fHlTatboC6s+5iso
 KeeBHwcL7vELj5/gYfkR89T+B3qcFl1DouVnUB6InMV/oUlz58QftdDF2VMPodMFspvM
 h8Cg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797012330; x=1797617130;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=pfTXmzi8hcgYYV2j1Cu0VcPZtg+oh5yq/QQJ8SsTQTk=;
 b=BSmelO0xLRMmXVERMqAlzwbCPTH3TPGs4ksHKQXzfC33iy/tFk+h8U5MtKGIwyPnJP
 kdlH/TqsZ6XYbffwANO7hRSnmo7YVifIlkZw0fbA46qKq231DKjH5i5Knt3qt+vTUvl/
 xjcUV7lv5cp6oCa4Y2Ys7nl6sEp7BCiBVAxc6M9jvE5B+wcRnyhH96MVFjn4KNtBccIQ
 AQFy3VVN5hKPWhe9YEH4kCgNYR23+/vkm2mUTZL76D3n9nya1D/v3fk611PUa9T0SN3+
 o1u6rGqprTgq+J4gFK4kuaSNxX7uTO/XXunmYOWlHbEAv8qrb5vEG5EAypBt1I06+w3f
 facg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797012330; x=1797617130;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=pfTXmzi8hcgYYV2j1Cu0VcPZtg+oh5yq/QQJ8SsTQTk=;
 b=NmN13e6iVtL1nPu2ytx0ZTMp6RiCDOGGl0Z4cteapoKOYSQ6yodB2zS8ocKqOH5M+E
 bxV8/xGbvxtWjTvpb8u3adsPzrmduup51JSCEDNZygKxSGxBu0OxJB7u2Q4/uKU9kTgD
 6Dcbv6pMOoNRSw70TUu1xGOxKd+gyqHu03VegW6Ocexlj1t7UsA8yONGILyNMixZRGmp
 9dCPkvbvswx6d2sTWHYn7OI+nSwWgQh4RJfWpDO2TGdXbsvnxnyUYNMMaovgHzGVsZBe
 rIqtLdQbA8KGooX7YcpNsDkUatEoHedVUMftYGd8wTtFOvfmbygYpTOzLZ2mdiGiHwzU
 JmbQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFC7xFNdgPWK+UKfOcQpH+vQuF9GBc7n5AuCkMudjyqB5+UbvUJ3Z21vbyPIZ0y3D9PUiu4FTt/niM=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8Gdrd8tQ33t1uGwKd7XJN56C0VmW+NGUpDPn9Z7cOA64dM6iNv
 shrxnprzV4y8uQ9Aox5GTboZLNpDoaeZ/I4TSMwHSFrW1g9sYvPO9nFZPiD7l34o78h6i3pgQdJ
 Ru+hGRdCN5M65fPvCECWuJecBddnHYhmjN4XAxz2U/n/FMaTBxB+r4T0re799aTghKFJr8yLigd
 tJbVZ7yXAHNgn6oLSFsMcP22HzuA8TtE8eUfDEm8mJG8v7sg==
X-Gm-Gg: AZFdTZdtMiyzBB2MdTCGU/LnLKpsG7Drb5y/VA2zk111ojPtJUNJm04HBhHzOHcsu93
 gkXoX2DSSfpglsLxZ5pQUJOFxmFUWT8PiCXpzFAiT0pxKLhQc7UX0qHzs/APkoANd7NSJC8vLcC
 QVz/NBuu7RWQm/D8+0QRRgJ4u0WqMlp95OyiISmvIpV/V1fSqOU8qgsTfnAKdzPVpkvNDEjZZ7/
 IvtZhMoRtFVBkPgfsD2Bw==
X-Received: by 2002:a05:6820:1f11:b0:708:c97f:5541 with SMTP id
 006d021491bc7-71c4cf2ca45mr2910618eaf.37.1797012330038; 
 Fri, 11 Dec 2026 10:05:30 -0800 (PST)
X-Received: by 2002:a05:6820:1f11:b0:708:c97f:5541 with SMTP id
 006d021491bc7-71c4cf2ca45mr2910572eaf.37.1797012329561; Fri, 11 Dec 2026
 10:05:29 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261106-ubwc-format-docs-v2-0-82949f88f030@oss.qualcomm.com>
 <20261106-ubwc-format-docs-v2-5-82949f88f030@oss.qualcomm.com>
In-Reply-To: <20261106-ubwc-format-docs-v2-5-82949f88f030@oss.qualcomm.com>
From: Rob Clark <rob.clark@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 10:05:18 -0800
X-Gm-Features: Aa3M54q9lSmbUxxNBntioSwOJhA7xOMYuHwTzdJnPi_d7B9-ftKlWRxR4dngLqs
Message-ID: <CACSVV032apuRvawudR1ZhPPhHYH9Pkur0JHruN3rVcRBD9A_qw@mail.gmail.com>
Subject: Re: [PATCH v2 5/8] drm/fourcc: describe the Qualcomm UBWC layout
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 "Bryan O'Donoghue" <bod@kernel.org>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Jordan Crouse <jordan@cosmicpenguin.net>,
 linux-media@vger.kernel.org,
 Nicolas Dufresne <nicolas.dufresne@collabora.com>,
 Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
 Robert Mader <robert.mader@collabora.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Tupili Krishna Gowtham Reddy <tupilikr@qti.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3MSBTYWx0ZWRfXx/r0yEqXOBeW
 v0oRFlfq4XsgThc7GskmTdSUdkkDjaF5DqGMJk/sbZWrpdaDJzJ7IHWoJtmQWgO/uMocFozM0C4
 Iyqir0Pn5URBkznsZ/kMVJ2EWzOyH84=
X-Authority-Analysis: v=2.4 cv=JfUpPkKV c=1 sm=1 tr=0 ts=6b1c3b6a cx=c_pps
 a=lVi5GcDxkcJcfCmEjVJoaw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8 a=8gS9gtLOVaDHrmEqHEYA:9
 a=QEXdDO2ut3YA:10 a=rBiNkAWo9uy_4UTK5NWh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3MSBTYWx0ZWRfX5rgo8KqhZ6Ct
 1yAjOTOB1qU3N0NCgav94LT7U3emmpfByLQ8jleltjRVb1aHZHwo+xOcWmUHvDAlbsyRUT053ND
 Gq+B4yy9TGyAD+LRWoW9HIbRSmw+uEDRKLP9c8OwTbj39Xlob8TbE4/x9X41O8MoZ3kWoGWmC29
 7pIvnZtjnXrVCjsfoUl2OmCCGFmwlwj5FdBdR//Lbe+eDAfrUAGAAC5CvIsHwo/6na+4t2TY7Uj
 lt5XA7X/Y96+g1qsh7LCue7Erp50EKqXWpWojP/+GqtdWpWZwyug6TkuRHVGYqL5kRGUrvAOA9A
 ADgKQzViKx6udy4JMX2fw89lL/SKnkam0piG0YXvWRaPODv0Xhfx1bVjff61bs2STUGa77VYcaI
 h6RcVwk2rlqedZT2rdlE/pYt5siTupXR/VdnnHactafxwIsh7Lj4GvZE9b93/7tIgPwXEs0c/2f
 shdTqr5DjrKtC9sMRZg==
X-Proofpoint-ORIG-GUID: 3PRs5yCZP-vxkjYLCVDLumjv3HuT9cPC
X-Proofpoint-GUID: 3PRs5yCZP-vxkjYLCVDLumjv3HuT9cPC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 suspectscore=0 impostorscore=0 phishscore=0
 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110071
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
Reply-To: rob.clark@oss.qualcomm.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 6, 2026 at 5:44=E2=80=AFAM Dmitry Baryshkov
<dmitry.baryshkov@oss.qualcomm.com> wrote:
>
> The DRM_FORMAT_MOD_QCOM_COMPRESSED description talks about macrotiles
> but does not say where the metadata is, what the pitch refers to or how
> large the planes are. The msm driver derives all of that from the width
> and the height, and the GPU drivers and video decoders allocate buffers
> to match, so the layout is uAPI whether it is written down or not.
>
> Document it for the formats the display controller supports: the
> metadata before the data in each plane, the tile sizes and alignments,
> and the CbCr plane following the Y plane in the first buffer. The
> display controller has always fetched it from there, ignoring
> offsets[1] and pitches[1], and existing userspace depends on it: turnip
> reports offset 0 for both planes. V4L2_PIX_FMT_QC08C and
> V4L2_PIX_FMT_QC10C are the same layouts for NV12 and P030.
>
> The layout is stricter than the display controller or the camera need,
> as they can address the metadata and the data of each plane separately,
> but other users depend on it. The video firmware takes a single address
> per frame and places all four sections itself, and the Adreno texture
> descriptor for multi-planar YUV has only one address per plane, finding
> the data after the metadata. Buffers shared with these devices have
> to follow it.
>
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  include/uapi/drm/drm_fourcc.h | 64 +++++++++++++++++++++++++++++++++++++=
+-----
>  1 file changed, 57 insertions(+), 7 deletions(-)
>
> diff --git a/include/uapi/drm/drm_fourcc.h b/include/uapi/drm/drm_fourcc.=
h
> index 0bb049f91524..2c9f56df64c0 100644
> --- a/include/uapi/drm/drm_fourcc.h
> +++ b/include/uapi/drm/drm_fourcc.h
> @@ -820,13 +820,63 @@ extern "C" {
>  /*
>   * Qualcomm Compressed Format
>   *
> - * Refers to a compressed variant of the base format that is compressed.
> - * Implementation may be platform and base-format specific.
> - *
> - * Each macrotile consists of m x n (mostly 4 x 4) tiles.
> - * Pixel data pitch/stride is aligned with macrotile width.
> - * Pixel data height is aligned with macrotile height.
> - * Entire pixel data buffer is aligned with 4k(bytes).
> + * Universal Bandwidth Compression (UBWC), a lossless compression used b=
y the
> + * GPU, display controller, video accelerators and camera. The compresse=
d
> + * contents depend on the UBWC version and memory configuration of the
> + * platform and are only meant to be accessed by the hardware. The layou=
t of
> + * the buffer depends only on the format and the size.
> + *
> + * Each plane consists of a metadata section followed by a data section,=
 and
> + * the planes follow each other, all in the buffer referenced by handles=
[0],
> + * starting at offsets[0]. Each section starts on a 4096-byte boundary a=
nd its
> + * size is rounded up to a multiple of 4096 bytes. The metadata holds on=
e byte
> + * for each tile of the data. pitches[0] is the stride of the first plan=
e's
> + * data and must match the value below; all other strides and offsets ar=
e
> + * computed from the width and height of the framebuffer.
> + *
> + * For a width x height framebuffer, with subsampled planes being
> + * DIV_ROUND_UP(width, 2) x DIV_ROUND_UP(height, 2) samples:
> + *
> + * RGB formats with 2 or 4 bytes per pixel (cpp), one plane:
> + *   data: pitch ALIGN(width * cpp, 256), ALIGN(height, 16) lines
> + *   metadata: 16x4 pixel tiles, stride ALIGN(DIV_ROUND_UP(width, 16), 6=
4),
> + *   ALIGN(DIV_ROUND_UP(height, 4), 16) lines
> + *
> + * DRM_FORMAT_NV12, two planes, Y then CbCr (V4L2_PIX_FMT_QC08C):
> + *   Y data: pitch ALIGN(width, 128), ALIGN(height, 32) lines
> + *   Y metadata: 32x8 pixel tiles, stride ALIGN(DIV_ROUND_UP(width, 32),=
 64),
> + *   ALIGN(DIV_ROUND_UP(height, 8), 16) lines
> + *   CbCr data: pitch ALIGN(width, 128),
> + *   ALIGN(DIV_ROUND_UP(height, 2), 32) lines
> + *   CbCr metadata: 16x8 sample tiles,
> + *   stride ALIGN(DIV_ROUND_UP(DIV_ROUND_UP(width, 2), 16), 64),
> + *   ALIGN(DIV_ROUND_UP(DIV_ROUND_UP(height, 2), 8), 16) lines
> + *
> + * DRM_FORMAT_P010, two planes, Y then CbCr, 16 bits per sample:
> + *   Y data: pitch ALIGN(width * 2, 256), ALIGN(height, 16) lines
> + *   Y metadata: 32x4 pixel tiles, stride ALIGN(DIV_ROUND_UP(width, 32),=
 64),
> + *   ALIGN(DIV_ROUND_UP(height, 4), 16) lines
> + *   CbCr data: pitch ALIGN(width * 2, 256),
> + *   ALIGN(DIV_ROUND_UP(height, 2), 16) lines
> + *   CbCr metadata: 16x4 sample tiles,
> + *   stride ALIGN(DIV_ROUND_UP(DIV_ROUND_UP(width, 2), 16), 64),
> + *   ALIGN(DIV_ROUND_UP(DIV_ROUND_UP(height, 2), 4), 16) lines
> + *
> + * DRM_FORMAT_P030, two planes, Y then CbCr (V4L2_PIX_FMT_QC10C):
> + *   Y data: pitch DIV_ROUND_UP(width, 192) * 256, ALIGN(height, 16) lin=
es
> + *   Y metadata: 48x4 pixel tiles, stride ALIGN(DIV_ROUND_UP(width, 48),=
 64),
> + *   ALIGN(DIV_ROUND_UP(height, 4), 16) lines
> + *   CbCr data: pitch DIV_ROUND_UP(width, 192) * 256,
> + *   ALIGN(DIV_ROUND_UP(height, 2), 16) lines
> + *   CbCr metadata: 24x4 sample tiles,
> + *   stride ALIGN(DIV_ROUND_UP(DIV_ROUND_UP(width, 2), 24), 64),
> + *   ALIGN(DIV_ROUND_UP(DIV_ROUND_UP(height, 2), 4), 16) lines
> + *
> + * Two-plane images are allocated as a single buffer holding both planes=
,
> + * with the CbCr metadata following the Y data, so the CbCr plane starts=
 at
> + * offsets[0] + Y metadata size + Y data size. handles[1] must refer to =
the
> + * same buffer as handles[0]; offsets[1] and pitches[1] are ignored, use=
rspace
> + * should set them to the CbCr plane offset and the CbCr data stride.

On the GPU side we have one pointer per plane (so two pointers for
semi-planar, three for planar), but each pointer points to UBWC meta
data, followed by color data at an offset as described above.  So
maybe for the last para, wording like:

"For example, semi-planar images are allocated as a single buffer per
logical plane, with each buffer containing both metadata and pixel
data for that plane.  The pitches[n] is the pitch of the pixel data
for that plane, with the size and pitch of the metadata derived from
that.  For fully-planar (3 plane) images, the Cb and Cr planes must
have the same pitch."

BR,
-R

>   */
>  #define DRM_FORMAT_MOD_QCOM_COMPRESSED fourcc_mod_code(QCOM, 1)
>
>
> --
> 2.47.3
>
