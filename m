Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB471606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:42:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KgYbXVtp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3F88010E07F;
	Tue,  8 Dec 2026 15:42:33 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 390A110E07F
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 15:42:27 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 961FD6267C;
 Tue,  8 Dec 2026 15:42:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5843E1F00A04;
 Tue,  8 Dec 2026 15:42:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796744546;
 bh=FGb4zi+ztzj/oducxFWJslSkAwV7IotBjlYNLld91TI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=KgYbXVtpO8SogvMZ2dnDvARl4lRF/Zd/Bybr1FQ8ioRVtIXfLlI2bOA7rfhihwfha
 3c4gzkb1Tmm6y5Wf0JxnafHwj5qd+pxKFjQI45W7+gJqQXHhtrOfmm33Ai1gA2VCT1
 eGGV9dEj1P7X9GgF+nS8JT08kH7L7a70nvXlPV81KtylB4WlPEypgWkqMJ12MQrNf6
 fjftBqel7op3Z6pcalT3aDbnDsU5zZObP8S5ObdjpyCwmW3c7jdu+G7yx1h+ZglRW/
 ShMRLPkw4NbiR5pu0NTco8wlKDjC+nyE5k3Lc48mZnF7Mrw2tgMsxOSCVsh/L48bED
 V1S1TcZMKMm2g==
Message-ID: <sashiko-outbox-256930@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/msm: propagate deferred probe from GPU regulator
 lookups
To: "Devon Openheim" <devopenm@proton.me>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261208-msm-gpu-defer-v1-1-682b8e922b1a@proton.me>
References: <20261208-msm-gpu-defer-v1-1-682b8e922b1a@proton.me>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 15:42:25 +0000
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] drm/msm: commit message inaccurately claims vdd/vddcx are in
  gpu.yaml binding
- [Low] drm/msm: missing Fixes trailer for commit 7198e6b03155 in
  msm_gpu_init()
--

commit 6cd0b972d90b74eef6b08edf3b4c4145e62f9a7c
Author: Devon Openheim <devopenm@proton.me>

> drm/msm: propagate deferred probe from GPU regulator lookups
>
> msm_gpu_init() treats every regulator lookup failure as "supply not
> described" and clears the pointer. This also hides -EPROBE_DEFER, so a
> GPU whose regulator provider has not probed yet never retries and runs
> without its supplies.
>
> Look the regulators up with devm_regulator_get_optional(), which returns
> -ENODEV when the supply is genuinely absent, and only clear the pointer
> for that case; propagate any other error. Both supplies are optional in
> the binding. This also avoids the dummy regulator that
> devm_regulator_get() installs for a missing supply.

[Severity: Low]
Is "Both supplies are optional in the binding." accurate?

Documentation/devicetree/bindings/display/msm/gpu.yaml does not declare
vdd-supply or vddcx-supply and sets additionalProperties: false, so
dtbs_check rejects them.  Describing vdd and vddcx as optional legacy
driver lookups would avoid misleading devicetree authors.

> On motorola-montana (MSM8937, Adreno 505) neither vdd nor vddcx is
> described in the GPU node: the GPU now probes without dummy regulator
> warnings, and devfreq still scales between 192 MHz and 450 MHz.
>
> Signed-off-by: Devon Openheim <devopenm@proton.me>

[Severity: Low]
This fixes error-swallowing regulator lookups in msm_gpu_init().  Should
this include:

  Fixes: 7198e6b03155 ("drm/msm: add a3xx gpu support")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-msm-gpu-de=
fer-v1-1-682b8e922b1a@proton.me?part=3D1
