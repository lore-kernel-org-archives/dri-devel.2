Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A462606A32E
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 15:54:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OTfdmq4g
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B53B710ED4B;
	Thu, 10 Dec 2026 15:54:37 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AA672112C27
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 15:54:31 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 769F945962;
 Thu, 10 Dec 2026 15:54:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4705D1F00A04;
 Thu, 10 Dec 2026 15:54:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796918071;
 bh=mAk/vgYERCFjmMYkAvEq/jtWSmkdRFVcHj0LUIsS+0E=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=OTfdmq4g3i3sL3zl2ce1tKdr5m0qwxoAVIY+3/QMYuMuemQQ0V5JpWyN78VAqUMVb
 +KIj/fr48SHJ6iMzT4Rze2xKspICJVTIIsqmqfvkQnreyxcKMEbQ8KDKg0LRIcyUxv
 ti57GJxks1/bzR+BIA+H8dBV1px0uTwJf2UMHVwkH6gVEIPFTR6s/0hdZ1n18qbUDc
 QWItQBtufrfFT5xGlTRIxjBOeXgoBYnTc38rhYP4gIKGCW7QMTdV8BQxuZMoCVXFAO
 ZrNEa2ohSPNyLxgXlYAClij65wwRseCRRmp9rVGH8l+8pa4XXpxb9NfEbiez6b9jSC
 tlPpwEmyds2wA==
Message-ID: <sashiko-outbox-261517@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] iommu/arm-smmu-qcom: Program the GPU PRR again
 after a reset
To: "Abel Vesa" <abel.vesa@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261210-b4-drm-msm-a6xx-rsc-restore-hibernation-v2-1-8926bd171780@oss.qualcomm.com>
References: <20261210-b4-drm-msm-a6xx-rsc-restore-hibernation-v2-0-8926bd171780@oss.qualcomm.com>
 <20261210-b4-drm-msm-a6xx-rsc-restore-hibernation-v2-1-8926bd171780@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 15:54:30 +0000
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] iommu/arm-smmu-qcom: stale PRR cache on
  pm_runtime_resume_and_get() failure
- [Medium] iommu/arm-smmu-qcom: stale cached PRR state on runtime PM
  failure
- [Low] iommu/arm-smmu-qcom: missing Fixes trailer for commit
  7f2ef1bfc758
--

commit 2db877e22e77f9d324b8f957229ecb96629964ba
Author: Abel Vesa <abel.vesa@oss.qualcomm.com>

> iommu/arm-smmu-qcom: Program the GPU PRR again after a reset
>
> The GPU driver sets the PRR (partially resident region) page address and
> enables PRR for its context bank once, when it creates its first
> pagetable. Both live in SMMU registers, which are lost whenever the SMMU
> loses its state, such as when a hibernation image is restored after a
> power cycle. arm_smmu_device_reset() then programs the context banks
> again, but not the PRR configuration, so the GPU accesses to PRR mapped
> pages fault from then on.
>
> Remember the PRR address and context bank, and program them again from
> the Adreno SMMU reset hook.
>
> Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>

[Severity: Low]
This looks like a bug fix for PRR support across SMMU resets.  Should this
include:

  Fixes: 7f2ef1bfc758 ("iommu/arm-smmu: Add support for PRR bit setup")

> diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c b/drivers/iommu/a=
rm/arm-smmu/arm-smmu-qcom.c
> index 795e8ec7e8faf..10b13767310df 100644
> --- a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
> +++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c

[ ... ]

> @@ -191,11 +210,8 @@ static void qcom_adreno_smmu_set_prr_bit(const void =
*cookie, bool set)
>  		return;
>  	}
> =20
> -	reg =3D  arm_smmu_cb_read(smmu, cfg->cbndx, ARM_SMMU_CB_ACTLR);
> -	reg &=3D ~GFX_ACTLR_PRR;
> -	if (set)
> -		reg |=3D FIELD_PREP(GFX_ACTLR_PRR, 1);
> -	arm_smmu_cb_write(smmu, cfg->cbndx, ARM_SMMU_CB_ACTLR, reg);
> +	qsmmu->prr_cbndx =3D set ? cfg->cbndx : -1;
> +	qcom_adreno_smmu_write_prr_bit(smmu, cfg->cbndx, set);
>  	pm_runtime_put_autosuspend(smmu->dev);
>  }

[Severity: Medium]
Can returning early on pm_runtime_resume_and_get() failure leave
qsmmu->prr_cbndx armed after PRR is torn down?

msm_iommu_pagetable_destroy() calls set_prr_bit(cookie, false) and
immediately frees iommu->prr_page.  Since rpm_resume() leaves the device
resumable after a resume callback error, a later SMMU reset can run
qcom_adreno_smmu500_reset() with the stale prr_cbndx and prr_addr.

That reprograms ARM_SMMU_GFX_PRR_CFG_LADDR/UADDR with the freed page
address and re-enables GFX_ACTLR_PRR, so GPU writes to that page will be
silently dropped if it is reallocated to a GPU buffer.

Updating qsmmu->prr_cbndx before pm_runtime_resume_and_get(), matching
qcom_adreno_smmu_set_stall(), avoids leaving stale PRR state armed.

> @@ -203,6 +219,7 @@ static void qcom_adreno_smmu_set_prr_addr(const void =
*cookie, phys_addr_t page_a
>  {
>  	struct arm_smmu_domain *smmu_domain =3D (void *)cookie;
>  	struct arm_smmu_device *smmu =3D smmu_domain->smmu;
> +	struct qcom_smmu *qsmmu =3D to_qcom_smmu(smmu);
>  	int ret;
> =20
>  	ret =3D pm_runtime_resume_and_get(smmu->dev);
> @@ -211,10 +228,8 @@ static void qcom_adreno_smmu_set_prr_addr(const void=
 *cookie, phys_addr_t page_a
>  		return;
>  	}
> =20
> -	writel_relaxed(lower_32_bits(page_addr),
> -				smmu->base + ARM_SMMU_GFX_PRR_CFG_LADDR);
> -	writel_relaxed(upper_32_bits(page_addr),
> -				smmu->base + ARM_SMMU_GFX_PRR_CFG_UADDR);
> +	qsmmu->prr_addr =3D page_addr;
> +	qcom_adreno_smmu_write_prr_addr(smmu, page_addr);
>  	pm_runtime_put_autosuspend(smmu->dev);
>  }

[Severity: Medium]
Similarly, if pm_runtime_resume_and_get() fails here during
msm_iommu_pagetable_create(), does qsmmu->prr_addr retain the previously
freed PRR page address?

msm_iommu_pagetable_destroy() never clears prr_addr, and
msm_iommu_pagetable_create() calls set_prr_addr() and set_prr_bit(true)
in separate runtime PM windows.  If set_prr_addr() fails, set_prr_bit()
still runs and can trigger a reset with the old freed prr_addr.

That can silently drop GPU writes to a reallocated buffer at the old page
while leaving the new prr_page unprotected.  Updating qsmmu->prr_addr
before pm_runtime_resume_and_get() and clearing it when PRR is disabled
would prevent restoring a dangling physical address.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-b4-drm-msm=
-a6xx-rsc-restore-hibernation-v2-0-8926bd171780@oss.qualcomm.com?part=3D1
