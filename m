Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0D7C606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 13:16:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HImLwR7/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=km7rWWGF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5DDFD1128B4;
	Wed, 16 Dec 2026 13:16:16 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DAF1B1128B5
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 13:16:04 +0000 (UTC)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGBbGG6258819
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 13:16:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 EYiByd4UYR7dQAZN1uKLkcyzXSWpuNCfB1Tvfvj/DVg=; b=HImLwR7/uFBOX+2Z
 DWMBxWfl1TKsF4RiCw54IseYLx81EC5LGFZBmQTkwq15dQk+AXbReiWK9CrNcyQU
 5WACROJF90ezDnfZPQGeQTY2xRMQ3LYORBM4li9yV6KMXrNxZMQRVid8hr4aPUiO
 wgcjsgmwj4/t4FX57Up0Le8NuQ3w/cPCyMldxVlKa/K9L8rSJLCgOUuzOM9dXiFW
 eCvTGOWopbbc/bXLLWTKiUZbFYzTJGsQR3CIvZ+YerVemQzUlEwUWmpr+N+JgP1n
 +FViOUigEHQKH6hRSLJju1vdLRSTF1AR6Ty2Wkkgk+A82DIBAZ02zELymhzvzjJO
 o6LKEw==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com
 [209.85.128.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0gvyk-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 13:16:03 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id
 00721157ae682-8b7c87b7ebbso3756017b3.0
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 05:16:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797426963; cv=none;
 d=google.com; s=arc-20260327;
 b=QbvoDrWkUmLw4n6P89+mlrKmENkfIZnmgMZXMBqn2su3xpJqUcT9ulHGIz2mDJRRjj
 26h07hbH8cdY7Nu29S48CO4EgMRmocDLm/ZEsro0Om1gxXU+H9jrN6gzr9EPIiSumSpA
 nKGGjJfFfL7EUA7nFJorsmlty4+vZFTvaIrjvZLlm1oKzV6Uer+zYt/3Udg2EI8KIzAw
 7wm79zYtkIuWMaASxPlbx6uq2iPAW9gJ750hFJb78VQ2xcyVRskvUx7jkRrWcVk7c3Nn
 ez7LRsrwZXVg/14WK/76KCVdQyPl1eq8hf/4hrepbYHQ6mR4Z4SzvihagACXHba6qAA8
 XdHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=EYiByd4UYR7dQAZN1uKLkcyzXSWpuNCfB1Tvfvj/DVg=;
 fh=K4J3aoh4BAkFn9o1vUlGFoUVvF960R7aL7Tev6qZfdE=;
 b=ENhqO9MiNAR7CZCSXyoOd1fTlj5h1Bmb5jNIVbRKjko83CPGTonl7F1sISuXB1+z8m
 totaormkyz2koZhM3PZg6sALIcrXBEeLN1+l7eASyKxC+dwBSXJ6Ki9OJsjmTR7M45Tx
 uROngJyeoTYzT2qsTVjGTjSlsDsqC0FYMX7twMpWjCusXgJZuyqq1L/K/BLjnd+KwO4k
 CJvNtAXXyHxZ9gQLS6hopFNwyhEVXWZjunQpf3wbZdJ7iXkMfilQCE2iM/K004hu8xmX
 yc/POvbhKzfXpy8xhCK/nS0L9CDIJet6UV5Jt4iaQbacZ5Y/KwncN4JEFRPWGWO50te3
 seJw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797426963; x=1798031763;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=EYiByd4UYR7dQAZN1uKLkcyzXSWpuNCfB1Tvfvj/DVg=;
 b=km7rWWGFlnff8kMcx1bb8OwPwD7j4f9sQiHn/SiKthIwcgwnMeNICu91gkBg7vnjn1
 jI1BHSPtyVucQRAxnw6yrCpW/rxWmGDoBvxBhlKxubuIGqLZxf4ck+IyGgTI3JEF3iBd
 ZtIC0HDcYlJbSstHp7nlMLpuJvwbeHgW++HEWzNqmV+e207w6Q0ANoI5NhlwIpG8carr
 796CxMaoC1Nzn5YmOlEVXoGHvTlvkxWrjqZfQXtvSKf0vdzF0YLnI9seIgGpyhcNB+5q
 4gz7rf8+gTyy915YJNleGQjo2h9OfMoFckcnc+DeOQnUC89VSLqE/Es6BKozpYghVjDZ
 HKLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797426963; x=1798031763;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=EYiByd4UYR7dQAZN1uKLkcyzXSWpuNCfB1Tvfvj/DVg=;
 b=gRT+2GscTwjsyOZfkKWdtCiUeDGS0MeX9ftH102E2rw6lVkn0GYJoEU8FeKeGU76OS
 HSt3Xd0jJcJuwDB561lqQll4s7OP5vKePD0li49eESmsVCkPsebhWAtUzZJ+vLuX2L8S
 kv1TZPCllufuPG/iVj3c/KTsf48+F6yE1vwIh99iiv9Kx5aS2tgM9vKZsxRUK/T7kq2n
 FvXTTn6Ob5TvgGZIv3l1PJyHdCjAxhOof5z7y+5qm8JQcCrtaKY2zlIDLKMyTGROLToN
 y1UtaQaSWT6GT8a89laMjcHn5BYnTTVRaZy+CQkCE52435nb98IHBKxvcu4EIHDEkcxm
 L0Eg==
X-Forwarded-Encrypted: i=1;
 AL+hErET8dz+wlCdtg4L5pzPEJOI7sZFHxIPZWUA6KbWQ/U1imNo8smgBPmj1fJwIJ6RBhQ2WR+vvOW/xKM=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFB9YO2Qae58BDRh789m3/FoRHj3WApDuNIiVHU4ZqpMWjuV2mD
 ZPBqIRYRpTHnm4M1gIsdEHBDkCJsCDEBsJWasT2eN08oZlpoCfNj9DN4lHejfseJ0v9tx0ku5/3
 NUvYNyGVdk0LskP5nUPx0lzgIGon//+0qoWjkcVUsTvSuglmFapwuvGK2RhL8Yw6peXLlXFj8cf
 i3ea7biBJd/R9JlbMd5w6EHhYkxC2AVAI+2mpXE65eyqj8xg==
X-Gm-Gg: AZFdTZc3SV61gQB6FJ95B7Gu/gDqlbdhk4GAfYdA4bnUkchOEZr8Hc1cuIZC66Oago1
 Ni12pNH2GPoxGvZl0xssR+liGz+vfv7Yu1gQnJc5/ZN8MyTOa1TP7XLQ64SR30+m5zUjMENry/t
 A26R7fh+0NnlryBRCjlmuuDjz2zKo3YjYmsgyRYu4BaDLLEV5TcSMeylyJT+igMhb98bwYRQ==
X-Received: by 2002:a05:690c:c390:b0:8b5:658b:3b4b with SMTP id
 00721157ae682-8b7bf277b16mr6972087b3.43.1797426963125; 
 Wed, 16 Dec 2026 05:16:03 -0800 (PST)
X-Received: by 2002:a05:690c:c390:b0:8b5:658b:3b4b with SMTP id
 00721157ae682-8b7bf277b16mr6971877b3.43.1797426962659; Wed, 16 Dec 2026
 05:16:02 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261118-adreno-scm-fallback-v1-0-e99cdbf3121d@oss.qualcomm.com>
 <20261118-adreno-scm-fallback-v1-4-e99cdbf3121d@oss.qualcomm.com>
 <bbd36df7-ea7b-4c1d-a6bf-1c5ee2c5f205@oss.qualcomm.com>
In-Reply-To: <bbd36df7-ea7b-4c1d-a6bf-1c5ee2c5f205@oss.qualcomm.com>
From: Sumit Garg <sumit.garg@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 18:45:49 +0530
X-Gm-Features: Aa3M54pOOvsI84PX4-L4olFExDySEiiMzbw_ZRJB_be5oJ09P_tBXOqwsw-P8hA
Message-ID: <CAGptzHMSrh=wumzrxW+RszWw=6RPXPEd0BMfKSqrSBVrEP7tvg@mail.gmail.com>
Subject: Re: [PATCH 4/6] drm/msm/adreno: Program the SMMU aperture when the
 secure world can't
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Puranam V G Tejaswi <puranam.tejaswi@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: k_z_EIhYAWNZ9mlUQVvUICwkpNh2jMz8
X-Proofpoint-GUID: k_z_EIhYAWNZ9mlUQVvUICwkpNh2jMz8
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b228f13 cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8 a=nxMDrzxvL3XqwPi0o8cA:9
 a=QEXdDO2ut3YA:10 a=WgItmB6HBUc_1uVUp3mg:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MiBTYWx0ZWRfX/AZjhpgV5osC
 Fr1Cu6/rjh03qobmN9G7yDMn7I+ZuP2RouLBrkfK7CbLyooLajfAoCagA/eJbaj/eYRw0zv0rMI
 hTJGjlyWf9k3Rbn6HnUFqoWlG+cgv58=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MiBTYWx0ZWRfXy3xHlBNQNtpe
 Yc6d90XSZYi8hf68v6C/wrzBTrnws3Dzm2ApnLrxSZbVNALt2QfDn6EM3al0VJeJcJov7QirskG
 3CbsxAAb0tZF0fLR0amg+i9Nr4GVDRgzmdD3pUOLny6BIaFZRNfj4a2O2K1LVoKVcecJ6Z2d9s6
 i6n7zs1puhTnsUMJBDKn0ZLFoFGkMlzG6dbav8Nd5f4s+Q94XNUtzD8BWA53liQfAnHMoWwh5US
 dfaBMTFapKd2hbKO5CBLY9cgG/6hLpL5YvyQSfT0UFx4qk+KpXVm4b3Z+s82Og/xtipHQ1USawc
 3yRPnPw05WW2E+KnsWBTuLRnD+CwqkoLbe78/jVqSylU44/cb+nOfXZbp/og369YFnRHA7b4TD7
 pcFpJhCGI20DhpxUM4K+V4xkVRYCqzM73F66z8i5gffcIwi+rNBGvtZL8exmBm3XCcB32zwVDLo
 av8tVjfNUt0bMoYTNcQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160052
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

Hey Konrad,

On Wed, Dec 16, 2026 at 6:34=E2=80=AFPM Konrad Dybcio
<konrad.dybcio@oss.qualcomm.com> wrote:
>
> On 11/18/26 2:08 PM, Puranam V G Tejaswi wrote:
> > The CP switches pagetables by writing the GPU SMMU context bank
> > registers itself. It reaches them through the CX SMMU aperture, a
> > register block in the GPU, which has to point at context bank 0. The
> > secure world normally owns this block and programs it when
> > adreno_hw_init() calls qcom_scm_set_gpu_smmu_aperture().
> >
> > Some platforms have a secure world that does not implement this. Nothin=
g
> > programs the aperture on these platforms, so the CP cannot switch
> > pagetables.
> >
> > If the SCM call is not supported, program the aperture from
> > adreno_hw_init() instead. Point the GC aperture at context bank 0 and,
> > on GPUs with LPAC, the LPAC aperture at context bank 1, the same way
> > the secure world does. Disable the other apertures. The SCM call is
> > still used whenever it is supported.
> >
> > The values depend on where context bank 0 sits in the GPU register
> > space, which differs between GPUs, so they come from a register list in
> > the GPU catalog. The aperture region comes from DT. If DT describes the
> > region but it cannot be mapped, fail probe. Add the lists for A702,
> > whose entry Shikra's GPU also uses, and for A753.
> >
> > Signed-off-by: Puranam V G Tejaswi <puranam.tejaswi@oss.qualcomm.com>
> > ---
>
> Rob, Sumit - how does this fit in with the secure mode work?
>

I have already talked to the GPU team about this, with the open boot
stack on Shikra it's rather the TF-A which should configure this
special GPU aperture with appropriate xPU protections.

Doing it in kernel will rather not allow GPU to be involved in
security use-cases, so let's not merge this stuff in kernel which will
then become an ABI difficult to revert.

-Sumit

>
> >  drivers/gpu/drm/msm/adreno/a6xx_catalog.c |  9 ++++++++
> >  drivers/gpu/drm/msm/adreno/a7xx_catalog.c | 10 +++++++++
> >  drivers/gpu/drm/msm/adreno/adreno_gpu.c   | 37 +++++++++++++++++++++++=
++++++++
> >  drivers/gpu/drm/msm/adreno/adreno_gpu.h   | 21 ++++++++++++++++++
> >  4 files changed, 77 insertions(+)
> >
> > diff --git a/drivers/gpu/drm/msm/adreno/a6xx_catalog.c b/drivers/gpu/dr=
m/msm/adreno/a6xx_catalog.c
> > index 4ef2bd6e7ad2..fe1902b8de16 100644
> > --- a/drivers/gpu/drm/msm/adreno/a6xx_catalog.c
> > +++ b/drivers/gpu/drm/msm/adreno/a6xx_catalog.c
> > @@ -736,6 +736,14 @@ static const struct adreno_reglist a702_hwcg[] =3D=
 {
> >       {}
> >  };
> >
> > +/* GPU aperture: GC to CB0, other apertures disabled */
> > +static const struct adreno_reglist a702_aperture_reglist_regs[] =3D {
> > +     { 0x00, 0x000a8000 }, /* GC: CB0 */
> > +     { 0x08, 0x00000000 }, /* CTRL: GC only */
> > +};
> > +
> > +DECLARE_ADRENO_REGPAIR_LIST(a702_aperture_reglist);
> > +
> >  static const struct adreno_info a6xx_gpus[] =3D {
> >       {
> >               .chip_ids =3D ADRENO_CHIP_IDS(0x06010000),
> > @@ -1198,6 +1206,7 @@ static const struct adreno_info a6xx_gpus[] =3D {
> >               .quirks =3D ADRENO_QUIRK_HAS_HW_APRIV,
> >               .funcs =3D &a6xx_gmuwrapper_funcs,
> >               .zapfw =3D "a702_zap.mbn",
> > +             .aperture_reglist =3D &a702_aperture_reglist,
> >               .a6xx =3D &(const struct a6xx_info) {
> >                       .hwcg =3D a702_hwcg,
> >                       .protect =3D &a650_protect,
> > diff --git a/drivers/gpu/drm/msm/adreno/a7xx_catalog.c b/drivers/gpu/dr=
m/msm/adreno/a7xx_catalog.c
> > index 9465ffa3dd12..43d681aa3c2e 100644
> > --- a/drivers/gpu/drm/msm/adreno/a7xx_catalog.c
> > +++ b/drivers/gpu/drm/msm/adreno/a7xx_catalog.c
> > @@ -279,6 +279,15 @@ static const struct adreno_reglist_pipe a7xx_dyn_p=
wrup_reglist_regs[] =3D {
> >
> >  DECLARE_ADRENO_REGLIST_PIPE_LIST(a7xx_dyn_pwrup_reglist);
> >
> > +/* GPU aperture: GC to CB0, LPAC to CB1, other apertures disabled */
> > +static const struct adreno_reglist a753_aperture_reglist_regs[] =3D {
> > +     { 0x00, 0x000c0000 }, /* GC: CB0 */
> > +     { 0x04, 0x000c1000 }, /* LPAC: CB1 */
> > +     { 0x08, 0x00000002 }, /* CTRL: GC and LPAC */
> > +};
> > +
> > +DECLARE_ADRENO_REGPAIR_LIST(a753_aperture_reglist);
> > +
> >  static const struct adreno_info a7xx_gpus[] =3D {
> >       {
> >               .chip_ids =3D ADRENO_CHIP_IDS(0x07030001),
> > @@ -465,6 +474,7 @@ static const struct adreno_info a7xx_gpus[] =3D {
> >                         ADRENO_QUIRK_PREEMPTION |
> >                         ADRENO_QUIRK_IFPC,
> >               .funcs =3D &a7xx_gpu_funcs,
> > +             .aperture_reglist =3D &a753_aperture_reglist,
> >               .a6xx =3D &(const struct a6xx_info) {
> >                       .protect =3D &a730_protect,
> >                       .pwrup_reglist =3D &a7xx_pwrup_reglist,
> > diff --git a/drivers/gpu/drm/msm/adreno/adreno_gpu.c b/drivers/gpu/drm/=
msm/adreno/adreno_gpu.c
> > index 54f337475231..c3c84629c5f4 100644
> > --- a/drivers/gpu/drm/msm/adreno/adreno_gpu.c
> > +++ b/drivers/gpu/drm/msm/adreno/adreno_gpu.c
> > @@ -675,6 +675,13 @@ int adreno_hw_init(struct msm_gpu *gpu)
> >               ret =3D qcom_scm_set_gpu_smmu_aperture(0);
> >               if (ret)
> >                       DRM_DEV_ERROR(gpu->dev->dev, "unable to set SMMU =
aperture: %d\n", ret);
> > +     } else if (adreno_gpu->aperture) {
> > +             const struct adreno_regpair_list *list =3D
> > +                     adreno_gpu->info->aperture_reglist;
> > +
> > +             for (int i =3D 0; i < list->count; i++)
> > +                     writel(list->regs[i].value,
> > +                            adreno_gpu->aperture + list->regs[i].offse=
t);
> >       }
> >
> >       for (int i =3D 0; i < gpu->nr_rings; i++) {
> > @@ -1193,6 +1200,32 @@ int adreno_read_speedbin(struct device *dev, u32=
 *speedbin)
> >       return nvmem_cell_read_variable_le_u32(dev, "speed_bin", speedbin=
);
> >  }
> >
> > +/*
> > + * Map the GPU aperture, so that adreno_hw_init() can program it when
> > + * the secure world does not.
> > + */
> > +static int adreno_gpu_aperture_init(struct platform_device *pdev,
> > +                                 struct adreno_gpu *adreno_gpu)
> > +{
> > +     struct resource *res;
> > +     void __iomem *base;
> > +
> > +     if (!adreno_gpu->info->aperture_reglist)
> > +             return 0;
> > +
> > +     res =3D platform_get_resource_byname(pdev, IORESOURCE_MEM, "apert=
ure");
> > +     if (!res)
> > +             return 0;
> > +
> > +     base =3D devm_ioremap_resource(&pdev->dev, res);
> > +     if (IS_ERR(base))
> > +             return PTR_ERR(base);
> > +
> > +     adreno_gpu->aperture =3D base;
> > +
> > +     return 0;
> > +}
> > +
> >  int adreno_gpu_init(struct drm_device *drm, struct platform_device *pd=
ev,
> >               struct adreno_gpu *adreno_gpu,
> >               const struct adreno_gpu_funcs *funcs, int nr_rings)
> > @@ -1238,6 +1271,10 @@ int adreno_gpu_init(struct drm_device *drm, stru=
ct platform_device *pdev,
> >
> >       adreno_gpu_config.ioname =3D "kgsl_3d0_reg_memory";
> >
> > +     ret =3D adreno_gpu_aperture_init(pdev, adreno_gpu);
> > +     if (ret)
> > +             return ret;
> > +
> >       adreno_gpu_config.nr_rings =3D nr_rings;
> >
> >       ret =3D adreno_get_pwrlevels(dev, gpu);
> > diff --git a/drivers/gpu/drm/msm/adreno/adreno_gpu.h b/drivers/gpu/drm/=
msm/adreno/adreno_gpu.h
> > index 2911d440ab17..021802c6830c 100644
> > --- a/drivers/gpu/drm/msm/adreno/adreno_gpu.h
> > +++ b/drivers/gpu/drm/msm/adreno/adreno_gpu.h
> > @@ -88,6 +88,19 @@ struct adreno_reglist {
> >       u32 value;
> >  };
> >
> > +struct adreno_regpair_list {
> > +     /** @regs: List of register offset and value pairs **/
> > +     const struct adreno_reglist *regs;
> > +     /** @count: Number of registers in the list **/
> > +     u32 count;
> > +};
> > +
> > +#define DECLARE_ADRENO_REGPAIR_LIST(name)    \
> > +static const struct adreno_regpair_list name =3D {             \
> > +     .regs =3D name ## _regs,                          \
> > +     .count =3D ARRAY_SIZE(name ## _regs),             \
> > +}
> > +
> >  /* Reglist with pipe information */
> >  struct adreno_reglist_pipe {
> >       u32 offset;
> > @@ -129,6 +142,11 @@ struct adreno_info {
> >        */
> >       struct adreno_speedbin *speedbins;
> >       u64 preempt_record_size;
> > +     /**
> > +      * @aperture_reglist: Optional GPU aperture register values. Used=
 if
> > +      * the secure world does not program the aperture.
> > +      */
> > +     const struct adreno_regpair_list *aperture_reglist;
> >  };
> >
> >  #define ADRENO_CHIP_IDS(tbl...) (uint32_t[]) { tbl, 0 }
> > @@ -250,6 +268,9 @@ struct adreno_gpu {
> >
> >       bool has_ray_tracing;
> >
> > +     /* GPU aperture, if the driver may need to program it */
> > +     void __iomem *aperture;
> > +
> >       u64 uche_trap_base;
> >  };
> >  #define to_adreno_gpu(x) container_of(x, struct adreno_gpu, base)
> >
