Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D783606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 05:12:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U35zGOcz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E5B3910F06D;
	Thu, 31 Dec 2026 05:12:24 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 32B0E10F06D
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 05:12:19 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 50DFF60239;
 Thu, 31 Dec 2026 05:12:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4A731F000DA;
 Thu, 31 Dec 2026 05:12:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798693938;
 bh=YHrUflzCtNlPxL3CaRWVMqclHDRg/hOLAEyXuBqtOtA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=U35zGOczI6nwh12whaXLlyAmYGe2LGbUe3nv6nV3U8YfTFPMbRfkoHvkboOwSGaOb
 7Y5KTsK4a3p/EDjOUZ5AIb7gGwv5bjoCUbFo2lbHhuuUHI4CalUtN3T05O47Snij+W
 odO4R0+6FpIr3EwGDDEC/Qfxug0EI7pgWHVWg4ooV/LGxZxMx0wwOwkuYrzEIAtB4V
 iiDn8VMq4rc4PCBPBAAzk/89pLgv1W/pkTbV0dyyQRB3QcB+5m93R1yiVmCnkAwvdk
 VTwWoqCjZKXJ3FLMlNO8ehlG+7RhKWcVmvt1ZcsAggHUssd2kkrHdHerbfP4csKQPF
 I1mUG9/IMnRgg==
Message-ID: <sashiko-outbox-293606@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 09/10] arm64: dts: qcom: nord-rrd: Enable Adreno a735 GPU
To: "Akhil P Oommen" <akhilpo@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261231-nord-gpu-2-v1-9-e21650131973@oss.qualcomm.com>
References: <20261231-nord-gpu-2-v1-0-e21650131973@oss.qualcomm.com>
 <20261231-nord-gpu-2-v1-9-e21650131973@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 05:12:17 +0000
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
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/msm/adreno: secondary a735 GPU uses primary LLCC slices
- [Medium] drm/msm: shared mutable msm_devfreq_profile across multiple
  GPUs
--

commit b1810b39ee51bae00142fae3fa35700791c4622c
Author: Shivam Rawat <shivrawa@qti.qualcomm.com>

arm64: dts: qcom: nord-rrd: Enable Adreno a735 GPU

This commit enables the secondary Adreno 735 GPU (gpu_1) and its GMU
(gmu_1) on the Nord RRD board and sets the zap shader firmware path.

> diff --git a/arch/arm64/boot/dts/qcom/nord-rrd.dts b/arch/arm64/boot/dts/=
qcom/nord-rrd.dts
> index b496fadee1233..86b9792483690 100644
> --- a/arch/arm64/boot/dts/qcom/nord-rrd.dts
> +++ b/arch/arm64/boot/dts/qcom/nord-rrd.dts
[ ... ]
> @@ -634,6 +638,14 @@ &gpu_0_zap_shader {
>  	firmware-name =3D "qcom/nord/gen71300_zap.mbn";
>  };
> =20
> +&gpu_1 {
> +	status =3D "okay";
> +};

[Severity: Medium]
Does enabling gpu_1 cause the secondary a735 GPU to use the primary
GPU's LLCC slices instead of its own?

a6xx_llc_slices_init() unconditionally requests LLCC_GPU and LLCC_GPUHTW
without checking ADRENO_QUIRK_SECONDARY_GPU, even though nord_data[] in
drivers/soc/qcom/llcc-qcom.c defines dedicated LLCC_GPU_LITTLE (SCID 9)
and LLCC_GPUHTW_LITTLE (SCID 14) slices.

When gpu_1 powers on, a7xx_llc_activate() programs its GBIF with SCID 12
(LLCC_GPU), so both GPUs contend on gpu_0's 2048 KB slice while
LLCC_GPU_LITTLE and LLCC_GPUHTW_LITTLE remain unused and inactive.
a6xx_llc_slices_init() should pick the _LITTLE slices for secondary GPUs.

[Severity: Medium]
Can enabling a second Adreno GPU cause gpu_0 and gpu_1 to race on and
corrupt the shared static msm_devfreq_profile?

msm_devfreq_init() in drivers/gpu/drm/msm/msm_gpu_devfreq.c passes the
same file-scope static msm_devfreq_profile pointer to
devm_devfreq_add_device() for both GPUs, and devfreq stores that pointer
verbatim in devfreq->profile.

CPU0 (gpu_0 sysfs write)          CPU1 (gpu_1 devfreq)
devfreq_update_interval()         devfreq_monitor()
  mutex_lock(&gpu0_df->lock)        mutex_lock(&gpu1_df->lock)
  profile->polling_ms =3D new_delay   read profile->polling_ms  <-- data ra=
ce
  mutex_unlock(&gpu0_df->lock)      mutex_unlock(&gpu1_df->lock)

Writing /sys/class/devfreq/<gpu0>/polling_interval mutates
profile->polling_ms under only gpu_0's lock, racing with gpu_1 and
altering or zeroing gpu_1's polling_ms without updating its delayed work,
which can silently disable or desynchronize DVFS on gpu_1.

Similarly, writing /sys/class/devfreq/<gpu0>/timer mutates profile->timer
under only gpu_0's lock, leaving gpu_1's work item mismatched and causing
later writes to gpu_1's timer attribute to short-circuit without
restarting its governor.

Giving each GPU its own struct devfreq_dev_profile in struct
msm_gpu_devfreq would avoid sharing mutable state between instances.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-nord-gpu-2=
-v1-0-e21650131973@oss.qualcomm.com?part=3D9
