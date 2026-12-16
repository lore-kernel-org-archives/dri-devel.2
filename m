Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B344606A322
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 16:00:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IQG3HpW1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 84DD0112A6F;
	Wed, 16 Dec 2026 16:00:11 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E76C6112A84
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 16:00:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 85355408D8;
 Wed, 16 Dec 2026 16:00:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8E9C1F00936;
 Wed, 16 Dec 2026 16:00:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797436803;
 bh=HOxew2dRR62z52Bc9it4+Q5HioGn9R4ThKcPWn9uE+k=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=IQG3HpW1rFjl77oRkGp/YIPuCzSL7foBd1mcWEcZBtiD2IrFG7iH3P6RGb4cpZJYg
 Uuqi8AaDe5FhTfJXglIE0xWrqLQg6zEskXT/oc30YW8tJKVrbH3X82/Vu8egMbmUrd
 hJ3Rrl/6326KLkT8JbkeFDvUyrtj74zsKwScN/lijL0azUa40g50YO2vQhItT4kNN3
 rsa+350jNXK+hlJJ/Hy9gknvwp6Tg/54rz4CHWPxORshZxedr+98DhPEzRLBMV0vBX
 yFidPEPiV6idcTpuHAVYJNg8vBvC3z17YUAxOvNaP5aHvmb++jwf27hsrtX3EtnGL6
 wzuepo/mKEVwA==
Message-ID: <sashiko-outbox-273393@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 3/5] drm/msm/a6xx: Program the PDC sequencer on
 Adreno 620
To: "Ishu Brar" <patches@brar.si>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216-adreno-a620-v5-3-7c05c2aee974@brar.si>
References: <20261216-adreno-a620-v5-0-7c05c2aee974@brar.si>
 <20261216-adreno-a620-v5-3-7c05c2aee974@brar.si>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 16:00:02 +0000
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
- [Medium] drm/msm/a6xx: a6xx_gmu_rpmh_init() leaves new VRM TCS command
  disabled
--

commit 69376ccb2f65c1f6db1853e43dd2bb26af18bd91
Author: Ishu Brar <patches@brar.si>

drm/msm/a6xx: Program the PDC sequencer on Adreno 620

This commit disables the pdc_in_aop shortcut for Adreno 620 so
a6xx_gmu_rpmh_init() programs the PDC sequencer and TCS commands from
the driver, including a VRM command slot when cmd-db provides vrm.soc.

> diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c b/drivers/gpu/drm/msm/=
adreno/a6xx_gmu.c
> index 3173ab9e77f0e..876a1052e7a11 100644
> --- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
> +++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c

[ ... ]

> @@ -780,6 +784,12 @@ static void a6xx_gmu_rpmh_init(struct a6xx_gmu *gmu)
>  	pdc_write(pdcptr, REG_A6XX_PDC_GPU_TCS1_CMD0_ADDR + 8, pdc_address_offs=
et);
>  	pdc_write(pdcptr, REG_A6XX_PDC_GPU_TCS1_CMD0_DATA + 8, 0x0);
> =20
> +	if (vrm_addr) {
> +		pdc_write(pdcptr, REG_A6XX_PDC_GPU_TCS1_CMD0_MSGID + 12, 0x10108);
> +		pdc_write(pdcptr, REG_A6XX_PDC_GPU_TCS1_CMD0_ADDR + 12, vrm_addr + 0x4=
);
> +		pdc_write(pdcptr, REG_A6XX_PDC_GPU_TCS1_CMD0_DATA + 12, 0x0);
> +	}
> +
>  	pdc_write(pdcptr, REG_A6XX_PDC_GPU_TCS3_CMD_ENABLE_BANK, 7);
>  	pdc_write(pdcptr, REG_A6XX_PDC_GPU_TCS3_CMD_WAIT_FOR_CMPL_BANK, 0);
>  	pdc_write(pdcptr, REG_A6XX_PDC_GPU_TCS3_CONTROL, 0);
> @@ -798,6 +808,12 @@ static void a6xx_gmu_rpmh_init(struct a6xx_gmu *gmu)
>  	pdc_write(pdcptr, REG_A6XX_PDC_GPU_TCS3_CMD0_ADDR + 8, pdc_address_offs=
et);
>  	pdc_write(pdcptr, REG_A6XX_PDC_GPU_TCS3_CMD0_DATA + 8, 0x3);
> =20
> +	if (vrm_addr) {
> +		pdc_write(pdcptr, REG_A6XX_PDC_GPU_TCS3_CMD0_MSGID + 12, 0x10108);
> +		pdc_write(pdcptr, REG_A6XX_PDC_GPU_TCS3_CMD0_ADDR + 12, vrm_addr + 0x4=
);
> +		pdc_write(pdcptr, REG_A6XX_PDC_GPU_TCS3_CMD0_DATA + 12, 0x1);
> +	}

[Severity: Medium]
Does this leave the new VRM command slot disabled in both TCS1 and TCS3?

REG_A6XX_PDC_GPU_TCS1_CMD_ENABLE_BANK and
REG_A6XX_PDC_GPU_TCS3_CMD_ENABLE_BANK are still programmed with 7
(bits 0..2), so bit 3 is never set when vrm_addr is non-zero.  Without
writing 0xf to both enable registers, the PDC hardware ignores the fourth
command slot and leaves the vrm.soc vote unmanaged across GPU sleep and
wake transitions.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-adreno-a62=
0-v5-0-7c05c2aee974@brar.si?part=3D3
