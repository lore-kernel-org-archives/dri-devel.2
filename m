Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C09E3606A31D
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 19:28:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jptKdK7k;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yao1UIm8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 30BF810EEA0;
	Fri, 11 Dec 2026 19:28:42 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E23BD10EEA1
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 19:28:30 +0000 (UTC)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BBGud2W1173572
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 19:28:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:reply-to:subject:to; s=
 qcppdkim1; bh=FJYQbVnd8GSFj5DDqenhsz3YZrhs57P7Klm68i1IuUM=; b=jp
 tKdK7kZRNztzVRWD7HjWUlIdPqIXzMnittJaSY2+ChDMV29RZ3MeROEV2ANoICtt
 Dn1IhGcOaxMwTy8zWH3tC2xwoVy+GQn6cKJLyUT1VNLS1n5ha+hOrc0B0YLgBHhf
 YXb5L+Dlf0Ouo4z+Vo6c7MSTJrV9LHvKqy2q2CqpYfgcPvqUYsxK3Hd9EVAn3CLr
 b5DwdouV3SWx+/6H0wbzuapmXlRIAdcYkC5SLaPEx0vml0Jt8f9M9iIMG50c29/B
 H8Y6cC6i8V74N6LNFf10Ktw6yn35H201nHKhF9MFuaOIlBBeoq+UsgKVVYX0M5ms
 GawP5W4iHXhgf+Y6quNg==
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com
 [209.85.161.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt92yef-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 19:28:29 +0000 (GMT)
Received: by mail-oo1-f72.google.com with SMTP id
 006d021491bc7-71b270fa756so1073335eaf.1
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 11:28:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797017309; cv=none;
 d=google.com; s=arc-20260327;
 b=WDHOpziR8rXLbLWq7tQDK80pnw5VUwHAmuYUcKCGKUvB65wawEQlYlAPlzOqSzwH+V
 MOfFQi+fMnYn1L12EPnDw2Xlzi+ff7yOInkf/VoogTml1eYgNUtCM0eJfw8p1ZpQfEDZ
 m5Pqfyar8ZkKoqPXx2IPdSqheaAeS9EWLOEkd91Nbd/VmuJrcs07cqMp3e6hPJkfpksx
 8M+XKE4g+dOvpY/dXDTvUCupIJsgnQvFT3IrU+mabypfPQDei2S0MZIRwUNdsU4Pcg3l
 CDgSwKcwpZ3ZNZ6epVuundc6yMZVC5/J/wSrgB3f7gOCY9Tl30JUFIOqvSF4bR99XUfe
 +fAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :reply-to:in-reply-to:references:mime-version:dkim-signature;
 bh=FJYQbVnd8GSFj5DDqenhsz3YZrhs57P7Klm68i1IuUM=;
 fh=dqOgD2k9BzQss3Dq2Qado3tHnevow0Gd955lsYyC62g=;
 b=OwDrb4298PDGVxFuZQNWvwANnIYq5ceJwrCX6hl1E3+TcEEoFmgDg4Fm/FflmtUdsX
 DPNjFO0WvBkUlWiOb7OYkHA7HZVJIUsnFf6wMUM4wGmXGKitPMFTWFEFYCdXDGZg7d+g
 GX/vAHoNmkinwrB8xXI0TkWvIUt+CSwL+0IK6sZZc0myddLKe1BDKELi6Hz4Gw45U5Me
 3Xfgh+m44PX25vrUsOl/kLrYH3WqpPCjyxj3pYv3NW6m0hE4ETP16XgM02uSkSknJs1Q
 VDJXAQuiLWKPr0tpGTKOKP6de074YQIIvCK6oRof72p9HZajzZEcOEwVMkIZ036XigCX
 JhkQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797017309; x=1797622109;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=FJYQbVnd8GSFj5DDqenhsz3YZrhs57P7Klm68i1IuUM=;
 b=Yao1UIm87DvkGKls9D61N7ohjxo0Z3nyVIYgySHyAUSVuim2S3QxAxYDtbxA+g2ktW
 yMsOO0Zdk63AdWLqT+YnG7dmmGkK04i0c2+9uhhv/UnciCB3TPeEYFFR5pLsU6XD65BW
 qIJW5xXkKfAnsjGuVJGJchkKk1YG/fYIER9K8zARfiqOLUy6LnzecM5GQ2oqvlE73D5U
 DVlYcl4cgMaongor2ubTT0Z0f2/QNj4PPv+YPKaZK48ZK3mTiBMs7erJD52bSk5LiJ/x
 VQszelqBSPE1uaADUBCbNzVuY07M/W3lqOjjrw9j2nFEPccOTfKq1T6I7h5DSIhdnuBD
 lzww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797017309; x=1797622109;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=FJYQbVnd8GSFj5DDqenhsz3YZrhs57P7Klm68i1IuUM=;
 b=G+XdBnFJ2hRQO8PzFIdZMLTJDhvk+e6ZvtoOhYzGq6rizw8+jmoOsqICJOdQThicDH
 VePoUrQqTq6AUOAi3bL0zDKkJH4ZvWLp009VFUGOYeMfbLvgRzDV0DYsgtFakHatCBEF
 yIefeZlXphfM0WUaopB2na+6VdWD8HIhnSuhYY54+a5lO3TOuXQkpjG4nwdi1XjIVqhd
 6Ub0GaqFAOHW+1bTUxGZJ13EksidP/6XI/cyBXa/kfBcPX4V+Re+VFXcTGpmneLedJZ4
 LAv98JwhFUyVs2tvMovSIuacziiAO/UYn7+BmKGQJoJgBiW4EU13k/Y3jms2dF11HSC6
 W9Rw==
X-Forwarded-Encrypted: i=1;
 AL+hErFNUHGJw9oBIQwVpEW0qQqhd5FY/Mmvt84mQQLgd+ppVn8QfUH1b1oj/m1wq813PPGl4KFoheymm6k=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/hGWVOHGx3B7E02LmrFOOdrVQwe70gmxs41c58xcbhewxuqcZZ
 Ecx5mO13RYTEdoAMVSjnou8HHlpUbUXxQxYDw2btzwoX+tMqxRi7Pcfvf7e9urcsnz/v0YXzERf
 FO2okSlXTKB7+GJfbJxeUvUNYdqi+8qCHevAEXE8iC7BicJDg+DtKbF5rrdMHjmJbb0HcHm3g9d
 aoh4pEkA7KI5vUGMDytq6OHUwNSBv7SD7YpMpINDqLwvNVVw==
X-Gm-Gg: AZFdTZfY2fpue6r18J7cZwb6Z2m9T5Z3GxLc0tS3VnVcgXdKmmdlxnoS9iaWXzFf2Vf
 anMNH1rqXg0+uIDPkuAlles5glpbB8teUGo0SWlCZ1zqdMoeCDLq4PPamn3OJWc3Bb0UkqWBRPy
 YEa8R8UV6qV25aUu+uKvuCv0vJ7yXjgmnC9vsh/Ya1g+jPrbctzK1thBxvGVKpMlB5gkGxU9sP+
 ZylU95s5xkNFfr3M8OCeQ==
X-Received: by 2002:a05:6820:f028:b0:71b:4a42:68bc with SMTP id
 006d021491bc7-71c4cfac1f7mr2715854eaf.70.1797017309097; 
 Fri, 11 Dec 2026 11:28:29 -0800 (PST)
X-Received: by 2002:a05:6820:f028:b0:71b:4a42:68bc with SMTP id
 006d021491bc7-71c4cfac1f7mr2715818eaf.70.1797017308627; Fri, 11 Dec 2026
 11:28:28 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261106-ubwc-format-docs-v2-0-82949f88f030@oss.qualcomm.com>
 <20261106-ubwc-format-docs-v2-5-82949f88f030@oss.qualcomm.com>
 <CACSVV032apuRvawudR1ZhPPhHYH9Pkur0JHruN3rVcRBD9A_qw@mail.gmail.com>
 <rs5t437t347kz4adrmcy5wiogldszqyc2gmj75gevwtlpwoks7@37oetntws7dp>
In-Reply-To: <rs5t437t347kz4adrmcy5wiogldszqyc2gmj75gevwtlpwoks7@37oetntws7dp>
From: Rob Clark <rob.clark@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:28:16 -0800
X-Gm-Features: Aa3M54rLAaPDOeGwrjsGTiyr_CnMWnC7ptjfVRknxlBNHzBqQRxszRRcRFF_jXk
Message-ID: <CACSVV02MtExmtAgSzJs+VfHe+VuGk_DknLsgCC6_iSyo-EBEnw@mail.gmail.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3NyBTYWx0ZWRfX4DR7BxG2J/w5
 rIt7W7APJ7QiNRbqIhqEApO479qPcOb3bhKh0Z2cb3gKP/oPGJ5ncv/gCcD5wZ4X0RX3DKOozlo
 BvCfXjqGIJKwESvo/d9sUjCEZz0PhB0=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1c4edd cx=c_pps
 a=wURt19dY5n+H4uQbQt9s7g==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8 a=rxND7Fh6baBw_7W2disA:9
 a=QEXdDO2ut3YA:10 a=-UhsvdU3ccFDOXFxFb4l:22
X-Proofpoint-GUID: qzXx3xu9aIVc5hQhAnt8q0MqDRBXqmEM
X-Proofpoint-ORIG-GUID: qzXx3xu9aIVc5hQhAnt8q0MqDRBXqmEM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3NyBTYWx0ZWRfX6IaDD9ZzoWHf
 Luol0lohKZmgQJwWHYZ6vq/vndpQt8MpqklMolnknJD4eGgymcf9j9PuvqjrMHsNBZ0LsfXNj/O
 IMEcZxETTiyaQ10rJycQzG+BB0xM2WmlFuC4rlvXJgeasCou1vu568eGFyJYiyKMHmdceEyeixQ
 A5HDv91Pg6bi6gRPBUI1LjuWCCCB8nibGJpuN224l4gJU9TfItDmgpAC5nSpfXm3A/PhKkX9J63
 AP8hdSiwf3y0hbg++nuEdASmglalqRHi/oixJDr33UnXOP3ep0wtO/XUtvHH20D5lgCVMjcfBst
 B6TOXScJ7QRlfEpVUK3Yx4Z7Uz9gJASH6hEi8fZJGJh3p8k6s9Af17oJPtoP0jpVKNHaWHuCU5u
 33sSKMUbviMe57oCCX3MeAmh2iHzH5cAwjZ6pWP3UofBu0uc7M4WzME8S6UsHuCnhvaW1a9biUC
 dHUHdXCqcvTRw0GgIHw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110077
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

On Fri, Dec 11, 2026 at 10:37=E2=80=AFAM Dmitry Baryshkov
<dmitry.baryshkov@oss.qualcomm.com> wrote:
>
> On Fri, Dec 11, 2026 at 10:05:18AM -0800, Rob Clark wrote:
> > On Fri, Nov 6, 2026 at 5:44=E2=80=AFAM Dmitry Baryshkov
> > <dmitry.baryshkov@oss.qualcomm.com> wrote:
> > >
> > > The DRM_FORMAT_MOD_QCOM_COMPRESSED description talks about macrotiles
> > > but does not say where the metadata is, what the pitch refers to or h=
ow
> > > large the planes are. The msm driver derives all of that from the wid=
th
> > > and the height, and the GPU drivers and video decoders allocate buffe=
rs
> > > to match, so the layout is uAPI whether it is written down or not.
> > >
> > > Document it for the formats the display controller supports: the
> > > metadata before the data in each plane, the tile sizes and alignments=
,
> > > and the CbCr plane following the Y plane in the first buffer. The
> > > display controller has always fetched it from there, ignoring
> > > offsets[1] and pitches[1], and existing userspace depends on it: turn=
ip
> > > reports offset 0 for both planes. V4L2_PIX_FMT_QC08C and
> > > V4L2_PIX_FMT_QC10C are the same layouts for NV12 and P030.
> > >
> > > The layout is stricter than the display controller or the camera need=
,
> > > as they can address the metadata and the data of each plane separatel=
y,
> > > but other users depend on it. The video firmware takes a single addre=
ss
> > > per frame and places all four sections itself, and the Adreno texture
> > > descriptor for multi-planar YUV has only one address per plane, findi=
ng
> > > the data after the metadata. Buffers shared with these devices have
> > > to follow it.
> > >
> > > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > > ---
> > >  include/uapi/drm/drm_fourcc.h | 64 +++++++++++++++++++++++++++++++++=
+++++-----
> > >  1 file changed, 57 insertions(+), 7 deletions(-)
> > >
> > > diff --git a/include/uapi/drm/drm_fourcc.h b/include/uapi/drm/drm_fou=
rcc.h
> > > index 0bb049f91524..2c9f56df64c0 100644
> > > --- a/include/uapi/drm/drm_fourcc.h
> > > +++ b/include/uapi/drm/drm_fourcc.h
> > > @@ -820,13 +820,63 @@ extern "C" {
> > >  /*
> > >   * Qualcomm Compressed Format
> > >   *
> > > - * Refers to a compressed variant of the base format that is compres=
sed.
> > > - * Implementation may be platform and base-format specific.
> > > - *
> > > - * Each macrotile consists of m x n (mostly 4 x 4) tiles.
> > > - * Pixel data pitch/stride is aligned with macrotile width.
> > > - * Pixel data height is aligned with macrotile height.
> > > - * Entire pixel data buffer is aligned with 4k(bytes).
> > > + * Universal Bandwidth Compression (UBWC), a lossless compression us=
ed by the
> > > + * GPU, display controller, video accelerators and camera. The compr=
essed
> > > + * contents depend on the UBWC version and memory configuration of t=
he
> > > + * platform and are only meant to be accessed by the hardware. The l=
ayout of
> > > + * the buffer depends only on the format and the size.
> > > + *
> > > + * Each plane consists of a metadata section followed by a data sect=
ion, and
> > > + * the planes follow each other, all in the buffer referenced by han=
dles[0],
> > > + * starting at offsets[0]. Each section starts on a 4096-byte bounda=
ry and its
> > > + * size is rounded up to a multiple of 4096 bytes. The metadata hold=
s one byte
> > > + * for each tile of the data. pitches[0] is the stride of the first =
plane's
> > > + * data and must match the value below; all other strides and offset=
s are
> > > + * computed from the width and height of the framebuffer.
> > > + *
> > > + * For a width x height framebuffer, with subsampled planes being
> > > + * DIV_ROUND_UP(width, 2) x DIV_ROUND_UP(height, 2) samples:
> > > + *
> > > + * RGB formats with 2 or 4 bytes per pixel (cpp), one plane:
> > > + *   data: pitch ALIGN(width * cpp, 256), ALIGN(height, 16) lines
> > > + *   metadata: 16x4 pixel tiles, stride ALIGN(DIV_ROUND_UP(width, 16=
), 64),
> > > + *   ALIGN(DIV_ROUND_UP(height, 4), 16) lines
> > > + *
> > > + * DRM_FORMAT_NV12, two planes, Y then CbCr (V4L2_PIX_FMT_QC08C):
> > > + *   Y data: pitch ALIGN(width, 128), ALIGN(height, 32) lines
> > > + *   Y metadata: 32x8 pixel tiles, stride ALIGN(DIV_ROUND_UP(width, =
32), 64),
> > > + *   ALIGN(DIV_ROUND_UP(height, 8), 16) lines
> > > + *   CbCr data: pitch ALIGN(width, 128),
> > > + *   ALIGN(DIV_ROUND_UP(height, 2), 32) lines
> > > + *   CbCr metadata: 16x8 sample tiles,
> > > + *   stride ALIGN(DIV_ROUND_UP(DIV_ROUND_UP(width, 2), 16), 64),
> > > + *   ALIGN(DIV_ROUND_UP(DIV_ROUND_UP(height, 2), 8), 16) lines
> > > + *
> > > + * DRM_FORMAT_P010, two planes, Y then CbCr, 16 bits per sample:
> > > + *   Y data: pitch ALIGN(width * 2, 256), ALIGN(height, 16) lines
> > > + *   Y metadata: 32x4 pixel tiles, stride ALIGN(DIV_ROUND_UP(width, =
32), 64),
> > > + *   ALIGN(DIV_ROUND_UP(height, 4), 16) lines
> > > + *   CbCr data: pitch ALIGN(width * 2, 256),
> > > + *   ALIGN(DIV_ROUND_UP(height, 2), 16) lines
> > > + *   CbCr metadata: 16x4 sample tiles,
> > > + *   stride ALIGN(DIV_ROUND_UP(DIV_ROUND_UP(width, 2), 16), 64),
> > > + *   ALIGN(DIV_ROUND_UP(DIV_ROUND_UP(height, 2), 4), 16) lines
> > > + *
> > > + * DRM_FORMAT_P030, two planes, Y then CbCr (V4L2_PIX_FMT_QC10C):
> > > + *   Y data: pitch DIV_ROUND_UP(width, 192) * 256, ALIGN(height, 16)=
 lines
> > > + *   Y metadata: 48x4 pixel tiles, stride ALIGN(DIV_ROUND_UP(width, =
48), 64),
> > > + *   ALIGN(DIV_ROUND_UP(height, 4), 16) lines
> > > + *   CbCr data: pitch DIV_ROUND_UP(width, 192) * 256,
> > > + *   ALIGN(DIV_ROUND_UP(height, 2), 16) lines
> > > + *   CbCr metadata: 24x4 sample tiles,
> > > + *   stride ALIGN(DIV_ROUND_UP(DIV_ROUND_UP(width, 2), 24), 64),
> > > + *   ALIGN(DIV_ROUND_UP(DIV_ROUND_UP(height, 2), 4), 16) lines
> > > + *
> > > + * Two-plane images are allocated as a single buffer holding both pl=
anes,
> > > + * with the CbCr metadata following the Y data, so the CbCr plane st=
arts at
> > > + * offsets[0] + Y metadata size + Y data size. handles[1] must refer=
 to the
> > > + * same buffer as handles[0]; offsets[1] and pitches[1] are ignored,=
 userspace
> > > + * should set them to the CbCr plane offset and the CbCr data stride=
.
> >
> > On the GPU side we have one pointer per plane (so two pointers for
> > semi-planar, three for planar), but each pointer points to UBWC meta
> > data, followed by color data at an offset as described above.  So
> > maybe for the last para, wording like:
> >
> > "For example, semi-planar images are allocated as a single buffer per
> > logical plane, with each buffer containing both metadata and pixel
> > data for that plane.
>
> As I wrote, this would break Venus/Iris. There the firmware expects a
> single address for the whole image.

Oh, ok.. that restriction doesn't cause a problem for the GPU, so it
is fine.  Idk if there is a sane way to document per-importer
restrictions.

Reviewed-by: Rob Clark <rob.clark@oss.qualcomm.com>

> > The pitches[n] is the pitch of the pixel data
> > for that plane, with the size and pitch of the metadata derived from
> > that.  For fully-planar (3 plane) images, the Cb and Cr planes must
> > have the same pitch."
>
> The patch doesn't document 3-plane formats, but I can add it.
>
> >
> > BR,
> > -R
> >
> > >   */
> > >  #define DRM_FORMAT_MOD_QCOM_COMPRESSED fourcc_mod_code(QCOM, 1)
> > >
> > >
> > > --
> > > 2.47.3
> > >
>
> --
> With best wishes
> Dmitry
