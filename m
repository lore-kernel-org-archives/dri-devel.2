Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85DAF606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 10:17:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NF0YzXTq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EFB9F10E497;
	Tue,  8 Dec 2026 10:17:32 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A983610E497
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 10:17:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B0F5360E87;
 Tue,  8 Dec 2026 10:17:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 249FC1F0092B;
 Tue,  8 Dec 2026 10:17:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796725045;
 bh=uxpL9gtEyqcB68cu9VGwsfU6F+hKqX3jFxX/Jm1/WkA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=NF0YzXTq58cm5TK1h9RLc2jxt9DTiud945nVMSkMr2fjZsx57SLbT8itwP3IA7f49
 Y60u6DSlH8GNsso8LoNOIRECFRtVAAhds5u7cyM9ltQ2L1UXIietf6Zb3Xe78UwLxH
 dHBJf5vccHwGGi/M3/Y+iap3/+0dx5wVzFjLNLC3bbxGQDSHvIt0VdudQy5ssIgAM2
 o6sSmY3ucgByYddD1djtNuxddOxLbPQnkAMayvRLDv+hphhRKOWSy7ZrS6LrSoxlCI
 pOgKj3qrtbsj+XiAolyzKMkg4xOX3cQIewDgIU+WMoGpLp3zmmiQtqDrxCyZSgvcNL
 LodsrTPC1yb1w==
Message-ID: <sashiko-outbox-256155@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/6] drm/panthor: Add optional external reset support
To: "Cunyuan Liu" <cunyuan.liu@cixtech.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org, ojeda@kernel.org, gary@garyguo.net
In-Reply-To: <20261208094420.1363742-3-cunyuan.liu@cixtech.com>
References: <20261208094420.1363742-1-cunyuan.liu@cixtech.com>
 <20261208094420.1363742-3-cunyuan.liu@cixtech.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 10:17:24 +0000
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/panthor: reset_control_reset() skipped after probe on PM
  resume
--

commit 82374d38c5294b0bcce8fccc0e439bf813690bb8
Author: Cunyuan Liu <cunyuan.liu@cixtech.com>

drm/panthor: Add optional external reset support

This commit acquires an optional exclusive reset control in
panthor_device_init() and pulses it in panthor_device_resume() after
enabling clocks during initial probe.

> diff --git a/drivers/gpu/drm/panthor/panthor_device.c b/drivers/gpu/drm/p=
anthor/panthor_device.c
> index 9687c59de3505..a3a32abec5f74 100644
> --- a/drivers/gpu/drm/panthor/panthor_device.c
> +++ b/drivers/gpu/drm/panthor/panthor_device.c

[ ... ]

> @@ -511,6 +516,12 @@ int panthor_device_resume(struct device *dev)
>  	if (ret)
>  		goto err_disable_stacks_clk;
> =20
> +	if (!panthor_device_is_initialized(ptdev)) {
> +		ret =3D reset_control_reset(ptdev->reset_control);
> +		if (ret)
> +			goto err_disable_coregroup_clk;
> +	}
> +
>  	panthor_devfreq_resume(ptdev);
> =20
>  	if (panthor_device_is_initialized(ptdev) &&

[Severity: Medium]
Should reset_control_reset() be skipped once the device is initialized?

panthor_device_is_initialized() returns !!ptdev->scheduler, which stays true
after probe.  Both runtime PM autosuspend and system sleep go through
panthor_device_suspend() and panthor_device_resume(), powering off the GPU
power domain without asserting ptdev->reset_control or resetting on resume.

On CIX Sky1, SKY1_GPU_RESET_N is an active-low S0-domain reset in
drivers/reset/reset-sky1.c with no PM save/restore, and sibling Sky1 drivers
using the same SCMI power domain and reset controller (such as
drivers/clk/cix/clk-sky1-audss.c) assert on suspend and deassert on resume.

If power-gating or S3 leaves the GPU needing another reset or re-asserts
SKY1_GPU_RESET_N, MMIO accesses in panthor_device_resume_hw_components()
will time out or hang on resume.  Asserting ptdev->reset_control on suspend
and deasserting or resetting it on every resume would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208094420.1363=
742-1-cunyuan.liu@cixtech.com?part=3D2
