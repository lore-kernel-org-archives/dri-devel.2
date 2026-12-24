Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BE52606A326
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 10:09:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lYPAt8wf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BACEE10E40D;
	Thu, 24 Dec 2026 10:09:44 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 669EE10EBC7
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 10:09:38 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0555D43B58;
 Thu, 24 Dec 2026 10:09:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4AA51F000D9;
 Thu, 24 Dec 2026 10:09:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798106977;
 bh=YRHmnGlvr4ZYjdatH2sc6R97/wAxCZbrWfl2EnQ9oO8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=lYPAt8wf42G3HytjUOs8pb85j5Pcpa2jf4W8Ew2KyRI22vjO0N1A3qlUOTcHfYncW
 oZUDOEhXinRXWINukIh7vHjpr6eBwOB7cHY/OXXD1mbdA/+oKgUysu+Hwqv4gK5xW9
 6VLB/GognmmltVxiEodBHJx6ROJz5hi250CUpUxJDRrc/chtZIg3QZgakG4kuMJKEa
 GduJRHj/bQtIAgbHAyj1qlp1OV9A/lK4EjeokHTSSegwgy+5LGNdWui7pYykVwu19+
 jTj0LGN83XRDp2O+DLgCesBnKeWu8rQj5Qqe54f/jcVV8qolcv/Mn8Z8QHvJcAs9Jq
 dTGgnXs5nnhEg==
Message-ID: <sashiko-outbox-287177@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] drm/msm/dpu: stop the timing engines the bootloader
 left running
To: "Petr Hodina" <petr.hodina@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261224-beryllium-dpu-v1-2-0b1ce731df8f@protonmail.com>
References: <20261224-beryllium-dpu-v1-0-0b1ce731df8f@protonmail.com>
 <20261224-beryllium-dpu-v1-2-0b1ce731df8f@protonmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 10:09:36 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/msm/dpu: dpu_kms_stop_running_intfs() skips frame wait on
  DPU < 5.0
- [Medium] drm/msm/dpu: dpu_kms_stop_running_intfs() runs after IOMMU
  attachment
--

commit 0162eaa1ab3a6fe2c9fc117791d8e93491781ec8
Author: Petr Hodina <petr.hodina@protonmail.com>

drm/msm/dpu: stop the timing engines the bootloader left running

This commit adds dpu_kms_stop_running_intfs() to dpu_kms_hw_init() to
disable any INTF timing engines left running by the bootloader and poll
until they stop.

> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c b/drivers/gpu/drm/ms=
m/disp/dpu1/dpu_kms.c
> index 63ced16ff436f..71272079a62fc 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c

[ ... ]

> @@ -1168,6 +1169,39 @@ static void dpu_kms_setup_dp_phy_intf_sel(struct d=
pu_kms *dpu_kms)
>  						     (unsigned int[]){ 1, 2, });
>  }
> =20
> +static bool dpu_kms_intf_is_running(struct dpu_hw_intf *intf)
> +{
> +	struct dpu_hw_intf_status status =3D {};
> +
> +	intf->ops.get_status(intf, &status);
> +
> +	return status.is_en;
> +}
> +
> +static void dpu_kms_stop_running_intfs(struct dpu_kms *dpu_kms)
> +{
> +	for (int i =3D INTF_0; i < INTF_MAX; i++) {
> +		struct dpu_hw_intf *intf =3D dpu_rm_get_intf(&dpu_kms->rm, i);
> +		bool running;
> +
> +		if (!intf || !intf->ops.get_status || !intf->ops.enable_timing)
> +			continue;
> +
> +		if (!dpu_kms_intf_is_running(intf))
> +			continue;
> +
> +		drm_dbg_kms(dpu_kms->dev, "stopping INTF_%d left running by the bootlo=
ader\n",
> +			    i - INTF_0);
> +		intf->ops.enable_timing(intf, 0);
> +
> +		/* the engine stops at the end of the frame it is sending */
> +		if (read_poll_timeout(dpu_kms_intf_is_running, running, !running,
> +				      1000, 100 * USEC_PER_MSEC, false, intf))
> +			drm_warn(dpu_kms->dev, "INTF_%d did not stop\n",
> +				 i - INTF_0);

[Severity: High]
Does this poll actually wait for the in-flight frame to finish on DPU < 5.0,
including SDM845?

dpu_hw_intf_enable_timing_engine() writes 0 to INTF_TIMING_ENGINE_EN, and
on DPU < 5.0 (SDM845 has core_major_ver =3D 4), dpu_hw_intf_get_status()
reads back that same register instead of INTF_STATUS:

drivers/gpu/drm/msm/disp/dpu1/dpu_hw_intf.c:dpu_hw_intf_get_status() {
	...
	if (intf->mdss_ver->core_major_ver >=3D 5)
		s->is_en =3D DPU_REG_READ(c, INTF_STATUS) & BIT(0);
	else
		s->is_en =3D DPU_REG_READ(c, INTF_TIMING_ENGINE_EN);
	...
}

As a result, the first poll in read_poll_timeout() immediately sees
running =3D=3D false and returns with zero delay.  dpu_kms_hw_init() then d=
rops
runtime PM and lets DSI host and PHY setup proceed while the timing engine
is still mid-frame.

[ ... ]

> @@ -1279,6 +1313,8 @@ static int dpu_kms_hw_init(struct dpu_kms *dpu_kms)
>  		goto err_mmu_destroy;
>  	}
> =20
> +	dpu_kms_stop_running_intfs(dpu_kms);

[Severity: Medium]
Should dpu_kms_stop_running_intfs() run before _dpu_kms_mmu_init() attaches
the new IOMMU domain?

_dpu_kms_mmu_init() calls msm_kms_init_vm() -> msm_iommu_disp_new() ->
msm_iommu_new(), which immediately attaches an empty paging domain via
iommu_attach_device().  When the bootloader leaves splash scanout active,
SSPP DMA reads hit unmapped IOVAs in that domain and trigger unhandled SMMU
faults before dpu_kms_stop_running_intfs() disables the timing engines.

Neither dpu_rm_init() nor dpu_kms_stop_running_intfs() depends on
_dpu_kms_mmu_init(), so running them before attaching the IOMMU (as
mdp5_kms_init() does before msm_kms_init_vm()) would avoid these faults.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-beryllium-=
dpu-v1-0-0b1ce731df8f@protonmail.com?part=3D2
