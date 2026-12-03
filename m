Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18CE9606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 10:59:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lc2MOTuC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6185B10E402;
	Thu,  3 Dec 2026 10:59:39 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 702A010E0C3
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 10:59:33 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B60AC6118C;
 Thu,  3 Dec 2026 10:59:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 143411F00893;
 Thu,  3 Dec 2026 10:59:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796295572;
 bh=yxkLw7mZnbOjoW9Qu7HNwuAfETlP17k9gxf8v0CFWBI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=lc2MOTuCSt5aUPQ+Zm2T1P3LJsl99pDcPLkDnU8GP8yMVGkeKCANw3g0ckibNaNpk
 yHf3sTk6ahd/5weAIp/FuAcGiMBMMGueiZPkBM6f8bVdU1GDM/djMFXg+V1ubZQnuh
 Lb7nSybTIEDKyvXMlTHZUACrGL+7L1Sm9VxyqccI99V8jLNQT/aU410ni77LLIXH9y
 Hfi2xrjmWxHoV8203PgIvDTh/vXfcyPsepZK+LeoQ/epilz4G7AhtAMDOUryF1d10B
 PabIGUBpo0F5bv+2AtK4PRWp5ysaJOwspDULRgGacgU8fJYD9k9B9tKpwnRY+QSUKn
 ADL8P7NZHyZsw==
Message-ID: <sashiko-outbox-247631@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 06/10] drm/msm/dpu: Add support for DPU 12.1 on Nord
To: "Nabige Aala" <nabige.aala@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
 dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261203-nord-drv-dt-v4-6-a899d23af07a@oss.qualcomm.com>
References: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
 <20261203-nord-drv-dt-v4-6-a899d23af07a@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 10:59:30 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/msm/dpu: conflicting TOP0 IRQ bits for intf_6..intf_10 in
  nord_intf
- [Medium] drm/msm/dpu: conflicting intr_wb_done IRQ bit for WB_1 in
  nord_wb
--

commit 709b4002519e598fd50a422d47d34116fa23e078
Author: Mahadevan P <mahadevan.p@oss.qualcomm.com>

drm/msm/dpu: Add support for DPU 12.1 on Nord

This commit adds the DPU 12.1 hardware catalog entry for the Qualcomm
Nord SoC and registers the qcom,nord-dpu compatible string in dpu_kms.

> diff --git a/drivers/gpu/drm/msm/disp/dpu1/catalog/dpu_12_1_nord.h b/driv=
ers/gpu/drm/msm/disp/dpu1/catalog/dpu_12_1_nord.h
> new file mode 100644
> index 0000000000000..333eccb5c603a
> --- /dev/null
> +++ b/drivers/gpu/drm/msm/disp/dpu1/catalog/dpu_12_1_nord.h

[ ... ]

> +static const struct dpu_wb_cfg nord_wb[] =3D {
> +	{
> +		.name =3D "wb_1", .id =3D WB_1,
> +		.base =3D 0x64800, .len =3D 0x2c8,
> +		.features =3D WB_SDM845_MASK,
> +		.format_list =3D wb2_formats_rgb_yuv,
> +		.num_formats =3D ARRAY_SIZE(wb2_formats_rgb_yuv),
> +		.xin_id =3D 7,
> +		.maxlinewidth =3D 4096,
> +		.intr_wb_done =3D DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR, 3),
> +	}, {
> +		.name =3D "wb_2", .id =3D WB_2,
> +		.base =3D 0x65000, .len =3D 0x2c8,
> +		.features =3D WB_SDM845_MASK,
> +		.format_list =3D wb2_formats_rgb_yuv,
> +		.num_formats =3D ARRAY_SIZE(wb2_formats_rgb_yuv),
> +		.xin_id =3D 6,
> +		.maxlinewidth =3D 4096,
> +		.intr_wb_done =3D DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR, 4),
> +	},
> +};

[Severity: Medium]
Should wb_1 use MDP_SSPP_TOP0_INTR bit 1 instead of bit 3 for
intr_wb_done?

In drivers/gpu/drm/msm/registers/display/mdp5.xml (MDP5_IRQ), WB_1_DONE
is bit 1 and WB_2_DONE is bit 4, while bit 3 is WD_TIMER_1_DONE.

With bit 3 configured here, writeback completion on WB_1 will wait on
the wrong IRQ status bit and time out once _dpu_kms_setup_displays()
initializes writeback blocks other than WB_2.

[ ... ]

> +static const struct dpu_intf_cfg nord_intf[] =3D {

[ ... ]

> +	}, {
> +		.name =3D "intf_6", .id =3D INTF_6,
> +		.base =3D 0x3a000, .len =3D 0x4bc,
> +		.type =3D INTF_DP,
> +		.controller_id =3D MSM_DP_CONTROLLER_0,
> +		.prog_fetch_lines_worst_case =3D 24,
> +		.intr_underrun =3D DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR, 22),
> +		.intr_vsync =3D DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR, 23),
> +	}, {
> +		.name =3D "intf_7", .id =3D INTF_7,
> +		.base =3D 0x3b000, .len =3D 0x4bc,
> +		.type =3D INTF_DP,
> +		.controller_id =3D MSM_DP_CONTROLLER_0,
> +		.prog_fetch_lines_worst_case =3D 24,
> +		.intr_underrun =3D DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR2, 0),
> +		.intr_vsync =3D DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR2, 1),
> +	}, {
> +		.name =3D "intf_8", .id =3D INTF_8,
> +		.base =3D 0x3c000, .len =3D 0x4bc,
> +		.type =3D INTF_DP,
> +		.controller_id =3D MSM_DP_CONTROLLER_1,
> +		.prog_fetch_lines_worst_case =3D 24,
> +		.intr_underrun =3D DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR2, 2),
> +		.intr_vsync =3D DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR2, 3),
> +	}, {
> +		.name =3D "intf_9", .id =3D INTF_9,
> +		.base =3D 0x3d000, .len =3D 0x4bc,
> +		.type =3D INTF_DP,
> +		.controller_id =3D MSM_DP_CONTROLLER_1,
> +		.prog_fetch_lines_worst_case =3D 24,
> +		.intr_underrun =3D DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR2, 4),
> +		.intr_vsync =3D DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR2, 5),
> +	}, {
> +		.name =3D "intf_10", .id =3D INTF_10,
> +		.base =3D 0x3e000, .len =3D 0x4bc,
> +		.type =3D INTF_DP,
> +		.controller_id =3D MSM_DP_CONTROLLER_1,
> +		.prog_fetch_lines_worst_case =3D 24,
> +		.intr_underrun =3D DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR2, 6),
> +		.intr_vsync =3D DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR2, 7),
> +	},
> +};

[Severity: Medium]
Are the intr_underrun and intr_vsync IRQ indices for intf_6 through
intf_10 correct for Nord hardware?

In sibling multi-DP catalogs like dpu_12_2_glymur.h and dpu_8_4_sa8775p.h
(which also omits INTF_5), MDP_SSPP_TOP0_INTR bits 22/23 belong to
INTF_5, while INTF_6, INTF_7, and INTF_8 use bits 16/17, 18/19, and
12/13.

Here intf_6 is placed in INTF_5's slot and intf_7 through intf_10 use
MDP_SSPP_TOP0_INTR2 bits 0 through 7, which no other DPU catalog uses
for interface interrupts.

If these bits do not match the Nord interrupt map, VSYNC and underrun
IRQs on intf_6 through intf_10 will never fire when secondary interfaces
are used (such as for DP MST), causing vblank waits and
dpu_encoder_phys_vid_wait_for_tx_complete() to fail with -ETIMEDOUT.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-nord-drv-d=
t-v4-0-a899d23af07a@oss.qualcomm.com?part=3D6
