Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44818606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 16:00:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UgRHeE1C
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A051C10E19A;
	Wed, 16 Dec 2026 16:00:46 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 09F7110E19A
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 16:00:41 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E74A9438F9;
 Wed, 16 Dec 2026 16:00:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 930DC1F00936;
 Wed, 16 Dec 2026 16:00:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797436840;
 bh=dPh0X1yXPGCCZx/YGLzCQKellkNYnnmCYXbvVO23rmU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=UgRHeE1C48Bc00ScROk243TZrdEpPy7gAnhMKJddx5fpS1Nnp1m17wOgQxMa+qIsC
 P5/rCqriRuSB6jvx5GZmIAzY9XDr0vwskU8V75YH8eHyupv7drPtLOU0FhJCd+Z1za
 G3+wjSfJGOck06jZH4NUl8JEr9jvlm3FLBc3rQF0wqn/VrLWZpUshVrd46YoU3sM6p
 loZQTMOF0zN67+hUBARFPIpIiRHntC+9ACfjbUN/w79MIzlZRTeXL8oT6jnPVJH1QI
 BZNaGKXwcWFWPo6/Xwm54fv1JdDxNeat9+v3YKFqXnJPY9sKC2gpfe1KodcLRLT0XM
 nr+ItfesxZFFg==
Message-ID: <sashiko-outbox-273396@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 5/5] drm/msm/adreno: Add Adreno 620
To: "Ishu Brar" <patches@brar.si>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216-adreno-a620-v5-5-7c05c2aee974@brar.si>
References: <20261216-adreno-a620-v5-0-7c05c2aee974@brar.si>
 <20261216-adreno-a620-v5-5-7c05c2aee974@brar.si>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 16:00:40 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/msm/adreno: a6xx_gmu_rpmh_init() leaves PDC CMD3 disabled
  on A620
--

commit 41d13bc427d95e179e3e2040e913c85ab64d86b6
Author: Ishu Brar <patches@brar.si>

drm/msm/adreno: Add Adreno 620

This commit adds the catalog entry for the Adreno 620 GPU (chip IDs
0x06020000 and 0x06020001), enabling it with the A650 SQE/GMU firmware,
A620 zap shader, speedbins, and shared BCM list.

> diff --git a/drivers/gpu/drm/msm/adreno/a6xx_catalog.c b/drivers/gpu/drm/=
msm/adreno/a6xx_catalog.c
> index 62b4a55f05b31..f1757da6266f6 100644
> --- a/drivers/gpu/drm/msm/adreno/a6xx_catalog.c
> +++ b/drivers/gpu/drm/msm/adreno/a6xx_catalog.c
> @@ -955,6 +955,32 @@ static const struct adreno_info a6xx_gpus[] =3D {
>  			{ 169, 2 },
>  			{ 180, 1 },
>  		),
> +	}, {
> +		.chip_ids =3D ADRENO_CHIP_IDS(0x06020000, 0x06020001),

[Severity: Medium]
Will a6xx_gmu_rpmh_init() execute the CMD3 vrm.soc sleep and wake commands
once this entry makes adreno_is_a620() reachable?

Commit "drm/msm/a6xx: Program the PDC sequencer on Adreno 620" added a
fourth command slot (CMD3 at +12) in both TCS1 and TCS3 when vrm_addr is
non-zero, but left both CMD_ENABLE_BANK registers hardcoded to 7:

drivers/gpu/drm/msm/adreno/a6xx_gmu.c:a6xx_gmu_rpmh_init() {
	...
	pdc_write(pdcptr, REG_A6XX_PDC_GPU_TCS1_CMD_ENABLE_BANK, 7);
	...
	if (vrm_addr) {
		pdc_write(pdcptr, REG_A6XX_PDC_GPU_TCS1_CMD0_MSGID + 12, 0x10108);
		pdc_write(pdcptr, REG_A6XX_PDC_GPU_TCS1_CMD0_ADDR + 12, vrm_addr + 0x4);
		pdc_write(pdcptr, REG_A6XX_PDC_GPU_TCS1_CMD0_DATA + 12, 0x0);
	}

	pdc_write(pdcptr, REG_A6XX_PDC_GPU_TCS3_CMD_ENABLE_BANK, 7);
	...
	if (vrm_addr) {
		pdc_write(pdcptr, REG_A6XX_PDC_GPU_TCS3_CMD0_MSGID + 12, 0x10108);
		pdc_write(pdcptr, REG_A6XX_PDC_GPU_TCS3_CMD0_ADDR + 12, vrm_addr + 0x4);
		pdc_write(pdcptr, REG_A6XX_PDC_GPU_TCS3_CMD0_DATA + 12, 0x1);
	}
	...
}

CMD_ENABLE_BANK is a per-slot bitmask, so writing 7 enables only CMD0..CMD2
and leaves BIT(3) clear.  On Adreno 620 systems with vrm.soc in cmd-db, the
PDC will ignore the vrm.soc commands, breaking VRM power collapse and
risking GPU wake failure if no other client keeps the rail enabled.

Should both CMD_ENABLE_BANK writes use 0xf when vrm_addr is non-zero?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-adreno-a62=
0-v5-0-7c05c2aee974@brar.si?part=3D5
