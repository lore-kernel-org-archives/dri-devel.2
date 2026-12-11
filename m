Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E765606A31D
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 15:44:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=u5xA8RJ2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C93FD1134C5;
	Fri, 11 Dec 2026 15:44:31 +0000 (UTC)
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by gabe.freedesktop.org (Postfix) with ESMTP id 2CA951134C5;
 Fri, 11 Dec 2026 15:44:25 +0000 (UTC)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
 by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id BCABF143D;
 Fri, 11 Dec 2026 07:44:21 -0800 (PST)
Received: from [10.2.212.23] (e121345-lin.cambridge.arm.com [10.2.212.23])
 by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 71C383F7B4;
 Fri, 11 Dec 2026 07:44:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
 t=1797003864; bh=e6JPpakk4oaVrZfcXB/1Nln/+fx34Gzl+hwUAiyoW+w=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
 b=u5xA8RJ2hWOERSeYfOpyvsciujp/OuZATTU0PNDkS7/DXcDvrwuWSDfYW93Vph8sY
 7QEdGrHJbE9tSIssLDVnwvoTqmD8n2auNMl0+1ljPOUr0gDOKFvONys5KYzq5aTIAo
 9NFaAUeMwPr48uC4GevD/hjhBtqioXl2eAj4YHWE=
Message-ID: <b674e7e6-5184-47e4-8bdc-a9ba532f63cd@arm.com>
Date: Fri, 11 Dec 2026 15:44:12 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/2] iommu/arm-smmu-qcom: Program the GPU PRR again
 after a reset
To: Abel Vesa <abel.vesa@oss.qualcomm.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>, Abhinav Kumar
 <abhinav.kumar@linux.dev>, Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Will Deacon <will@kernel.org>, "Joerg Roedel (AMD)" <joro@8bytes.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org
References: <20261210-b4-drm-msm-a6xx-rsc-restore-hibernation-v2-0-8926bd171780@oss.qualcomm.com>
 <20261210-b4-drm-msm-a6xx-rsc-restore-hibernation-v2-1-8926bd171780@oss.qualcomm.com>
From: Robin Murphy <robin.murphy@arm.com>
Content-Language: en-GB
In-Reply-To: <20261210-b4-drm-msm-a6xx-rsc-restore-hibernation-v2-1-8926bd171780@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10/12/2026 3:30 pm, Abel Vesa wrote:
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
> ---
>   drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c | 93 +++++++++++++++++++++---------
>   drivers/iommu/arm/arm-smmu/arm-smmu-qcom.h |  3 +
>   2 files changed, 69 insertions(+), 27 deletions(-)
> 
> diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
> index 795e8ec7e8fa..10b13767310d 100644
> --- a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
> +++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
> @@ -177,44 +177,59 @@ static void qcom_adreno_smmu_set_stall(const void *cookie, bool enabled)
>   	}
>   }
>   
> -static void qcom_adreno_smmu_set_prr_bit(const void *cookie, bool set)
> +static void qcom_adreno_smmu_write_prr_bit(struct arm_smmu_device *smmu, int cbndx, bool set)

Do we actually need two separate callbacks here anyway? AFAICS the only 
time we set the PRR bit is when we're also setting the address, and when 
we clear it we're also freeing the underlying PRR page, at which point 
also clearing the stale address cached by the SMMU/driver doesn't seem 
like a bad idea either.

I guess we might want to consider physical address 0 to be valid 
(although qcom_adreno_smmu500_reset() here seems to assume otherwise), 
but even then maybe set_prr_addr(-1) could still represent a 
sufficiently clear "disable" call?

Thanks,
Robin.

>   {
> -	struct arm_smmu_domain *smmu_domain = (void *)cookie;
> -	struct arm_smmu_device *smmu = smmu_domain->smmu;
> -	struct arm_smmu_cfg *cfg = &smmu_domain->cfg;
> -	u32 reg = 0;
> -	int ret;
> +	u32 reg;
>   
> -	ret = pm_runtime_resume_and_get(smmu->dev);
> -	if (ret < 0) {
> -		dev_err(smmu->dev, "failed to get runtime PM: %d\n", ret);
> -		return;
> -	}
> -
> -	reg =  arm_smmu_cb_read(smmu, cfg->cbndx, ARM_SMMU_CB_ACTLR);
> +	reg =  arm_smmu_cb_read(smmu, cbndx, ARM_SMMU_CB_ACTLR);
>   	reg &= ~GFX_ACTLR_PRR;
>   	if (set)
>   		reg |= FIELD_PREP(GFX_ACTLR_PRR, 1);
> -	arm_smmu_cb_write(smmu, cfg->cbndx, ARM_SMMU_CB_ACTLR, reg);
> -	pm_runtime_put_autosuspend(smmu->dev);
> +	arm_smmu_cb_write(smmu, cbndx, ARM_SMMU_CB_ACTLR, reg);
>   }
>   
> -static void qcom_adreno_smmu_set_prr_addr(const void *cookie, phys_addr_t page_addr)
> +static void qcom_adreno_smmu_write_prr_addr(struct arm_smmu_device *smmu, phys_addr_t page_addr)
>   {
> -	struct arm_smmu_domain *smmu_domain = (void *)cookie;
> -	struct arm_smmu_device *smmu = smmu_domain->smmu;
> -	int ret;
> -
> -	ret = pm_runtime_resume_and_get(smmu->dev);
> -	if (ret < 0) {
> -		dev_err(smmu->dev, "failed to get runtime PM: %d\n", ret);
> -		return;
> -	}
> -
>   	writel_relaxed(lower_32_bits(page_addr),
>   				smmu->base + ARM_SMMU_GFX_PRR_CFG_LADDR);
>   	writel_relaxed(upper_32_bits(page_addr),
>   				smmu->base + ARM_SMMU_GFX_PRR_CFG_UADDR);
> +}
> +
> +static void qcom_adreno_smmu_set_prr_bit(const void *cookie, bool set)
> +{
> +	struct arm_smmu_domain *smmu_domain = (void *)cookie;
> +	struct arm_smmu_device *smmu = smmu_domain->smmu;
> +	struct arm_smmu_cfg *cfg = &smmu_domain->cfg;
> +	struct qcom_smmu *qsmmu = to_qcom_smmu(smmu);
> +	int ret;
> +
> +	ret = pm_runtime_resume_and_get(smmu->dev);
> +	if (ret < 0) {
> +		dev_err(smmu->dev, "failed to get runtime PM: %d\n", ret);
> +		return;
> +	}
> +
> +	qsmmu->prr_cbndx = set ? cfg->cbndx : -1;
> +	qcom_adreno_smmu_write_prr_bit(smmu, cfg->cbndx, set);
> +	pm_runtime_put_autosuspend(smmu->dev);
> +}
> +
> +static void qcom_adreno_smmu_set_prr_addr(const void *cookie, phys_addr_t page_addr)
> +{
> +	struct arm_smmu_domain *smmu_domain = (void *)cookie;
> +	struct arm_smmu_device *smmu = smmu_domain->smmu;
> +	struct qcom_smmu *qsmmu = to_qcom_smmu(smmu);
> +	int ret;
> +
> +	ret = pm_runtime_resume_and_get(smmu->dev);
> +	if (ret < 0) {
> +		dev_err(smmu->dev, "failed to get runtime PM: %d\n", ret);
> +		return;
> +	}
> +
> +	qsmmu->prr_addr = page_addr;
> +	qcom_adreno_smmu_write_prr_addr(smmu, page_addr);
>   	pm_runtime_put_autosuspend(smmu->dev);
>   }
>   
> @@ -608,6 +623,28 @@ static int qcom_sdm845_smmu500_reset(struct arm_smmu_device *smmu)
>   	return ret;
>   }
>   
> +/*
> + * The PRR configuration is lost whenever the SMMU loses its state, such as
> + * across hibernation, so program it again along with the rest.
> + */
> +static int qcom_adreno_smmu500_reset(struct arm_smmu_device *smmu)
> +{
> +	struct qcom_smmu *qsmmu = to_qcom_smmu(smmu);
> +	int ret;
> +
> +	ret = arm_mmu500_reset(smmu);
> +	if (ret)
> +		return ret;
> +
> +	if (qsmmu->prr_addr)
> +		qcom_adreno_smmu_write_prr_addr(smmu, qsmmu->prr_addr);
> +
> +	if (qsmmu->prr_cbndx >= 0)
> +		qcom_adreno_smmu_write_prr_bit(smmu, qsmmu->prr_cbndx, true);
> +
> +	return 0;
> +}
> +
>   static const struct arm_smmu_impl qcom_smmu_v2_impl = {
>   	.init_context = qcom_smmu_init_context,
>   	.cfg_probe = qcom_smmu_cfg_probe,
> @@ -655,7 +692,7 @@ static const struct arm_smmu_impl qcom_adreno_smmu_v2_impl = {
>   static const struct arm_smmu_impl qcom_adreno_smmu_500_impl = {
>   	.init_context = qcom_adreno_smmu_init_context,
>   	.def_domain_type = qcom_smmu_def_domain_type,
> -	.reset = arm_mmu500_reset,
> +	.reset = qcom_adreno_smmu500_reset,
>   	.alloc_context_bank = qcom_adreno_smmu_alloc_context_bank,
>   	.write_sctlr = qcom_adreno_smmu_write_sctlr,
>   	.tlb_sync = qcom_smmu_tlb_sync,
> @@ -691,6 +728,8 @@ static struct arm_smmu_device *qcom_smmu_create(struct arm_smmu_device *smmu,
>   
>   	qsmmu->smmu.impl = impl;
>   	qsmmu->data = data;
> +	qsmmu->prr_addr = 0;
> +	qsmmu->prr_cbndx = -1;
>   
>   	return &qsmmu->smmu;
>   }
> diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.h b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.h
> index 8addd453f5f1..c4b6944eaf0e 100644
> --- a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.h
> +++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.h
> @@ -12,6 +12,9 @@ struct qcom_smmu {
>   	bool bypass_quirk;
>   	u8 bypass_cbndx;
>   	u32 stall_enabled;
> +	/* GPU PRR configuration, to program it again after a reset */
> +	phys_addr_t prr_addr;
> +	int prr_cbndx;
>   };
>   
>   enum qcom_smmu_impl_reg_offset {
> 

