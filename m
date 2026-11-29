Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5112606A31C
	for <dri-devel@archiver.kernel.org>; Sun, 29 Nov 2026 22:22:23 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CEB3210E5CE;
	Sun, 29 Nov 2026 22:22:22 +0000 (UTC)
X-Greylist: delayed 542 seconds by postgrey-1.36 at gabe;
 Sun, 29 Nov 2026 22:22:21 UTC
Received: from relay04.th.seeweb.it (relay04.th.seeweb.it [5.144.164.165])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4585A10E12A;
 Sun, 29 Nov 2026 22:22:21 +0000 (UTC)
Received: from ehlo.thunderbird.net (94-211-6-86.cable.dynamic.v4.ziggo.nl
 [94.211.6.86])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by m-r1.th.seeweb.it (Postfix) with ESMTPSA id 6D6781F89B;
 Sun, 29 Nov 2026 23:13:17 +0100 (CET)
Date: Sun, 29 Nov 2026 23:13:18 +0100
From: Marijn Suijten <marijn.suijten@somainline.org>
To: alex.andries.aa@gmail.com, =?UTF-8?Q?Alexandru_Andrie=C8=99_via_B4_Relay?=
 <devnull+alex.andries.aa.gmail.com@kernel.org>, 
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>, Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
CC: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org,
 =?UTF-8?Q?Alexandru_Andrie=C8=99?= <alex.andries.aa@gmail.com>
Subject: Re: [PATCH] drm/msm/dpu: use single DSC encoder when slice_count is 1
User-Agent: Thunderbird for Android
In-Reply-To: <20261119-upstream-drm-msm-dpu-dsc-single-slice-v1-v1-1-4744ad5b9747@gmail.com>
References: <20261119-upstream-drm-msm-dpu-dsc-single-slice-v1-v1-1-4744ad5b9747@gmail.com>
Message-ID: <4AC9B201-F638-4ABE-B7E5-ADBA91DBD997@somainline.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 19 November 2026 01:47:58 CET, "Alexandru Andrie=C8=99 via B4 Relay" <de=
vnull+alex=2Eandries=2Eaa=2Egmail=2Ecom@kernel=2Eorg> wrote:
>From: Alexandru Andrie=C8=99 <alex=2Eandries=2Eaa@gmail=2Ecom>
>
>dpu_encoder_update_topology() currently selects 2 DSC encoders whenever
>catalog->dsc_count >=3D 2, even when the panel only uses a single DSC
>slice (dsc->slice_count =3D=3D 1)=2E
>
>A single slice cannot be split across two DSC encoders: merge mode
>halves the per-encoder input width below slice_width and, on DPU 7=2E0+,
>computes num_active_slice_per_enc =3D dsc->slice_count / 2 =3D 0 in
>dpu_hw_dsc_config_1_2(), dividing by zero in
>_dsc_calc_output_buf_max_addr()=2E
>
>Require dsc->slice_count >=3D 2 before selecting 2 DSC encoders on a
>single interface so single-slice panels use 1 DSC encoder=2E
>
>Fixes: b6090ffb30f3 ("drm/msm/dpu: Fall back to a single DSC encoder (1:1=
:1) on small SoCs")

Your AI hallucinated the wrong fixes tag=2E

Before that commit, everything was assumed to be 2 and my patch makes a sp=
ecific attempt to not change any of the original fauly behaviour except whe=
n there is truly no more than 1 DSC encoder in the topology (not even when =
it's already reserved in RM, that's the next step)=2E

>Cc: stable@vger=2Ekernel=2Eorg
>Signed-off-by: Alexandru Andrie=C8=99 <alex=2Eandries=2Eaa@gmail=2Ecom>
>---
>Testing:
>- Tested on a Xiaomi MIX 4 (SM8350, DPU 7=2E0) with a 1080x2400@120Hz
>  single-DSI single-slice DSC panel; dual-DSI topologies were not
>  hardware-tested=2E
>
>AI disclosure:
>- Debugged and drafted with assistance from Gemini 4 Carbon
>  (Antigravity), and reviewed and tested on hardware by the submitter=2E
>---
> drivers/gpu/drm/msm/disp/dpu1/dpu_encoder=2Ec | 5 +++--
> 1 file changed, 3 insertions(+), 2 deletions(-)
>
>diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder=2Ec b/drivers/gpu/=
drm/msm/disp/dpu1/dpu_encoder=2Ec
>index 0a6be69a3e83=2E=2Effccee6b41f1 100644
>--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder=2Ec
>+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder=2Ec
>@@ -680,13 +680,14 @@ void dpu_encoder_update_topology(struct drm_encoder=
 *drm_enc,
> 		/*
> 		 * Use 2 DSC encoders, 2 layer mixers and 1 or 2 interfaces
> 		 * when Display Stream Compression (DSC) is enabled,
>-		 * and when enough DSC blocks are available=2E
>+		 * and when enough DSC blocks and slices are available=2E
> 		 * This is power-optimal and can drive up to (including) 4k
> 		 * screens=2E
> 		 */
> 		WARN(topology->num_intf > 2,
> 		     "DSC topology cannot support more than 2 interfaces\n");
>-		if (topology->num_intf >=3D 2 || dpu_kms->catalog->dsc_count >=3D 2)
>+		if (topology->num_intf >=3D 2 ||
>+		    (dpu_kms->catalog->dsc_count >=3D 2 && dsc->slice_count >=3D 2))
> 			topology->num_dsc =3D 2;
> 		else
> 			topology->num_dsc =3D 1;
>
>---
>base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
>change-id: 20261119-upstream-drm-msm-dpu-dsc-single-slice-v1-557cca7c984c
>
>Best regards,
>-- =20
>Alexandru Andrie=C8=99 <alex=2Eandries=2Eaa@gmail=2Ecom>
>
>

