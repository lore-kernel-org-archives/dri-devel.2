Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 158D2606A326
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 23:45:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uz6BTRQg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6542610EC5C;
	Thu, 24 Dec 2026 23:45:38 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E159C10EC73
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 23:45:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9736941849;
 Thu, 24 Dec 2026 23:45:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DEFC1F000D9;
 Thu, 24 Dec 2026 23:45:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798155932;
 bh=0lYHS873t7nYnRinUxi643505VLhUPJxFe0a2/VbL6I=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Uz6BTRQgqMiZiauJMi1+CbdkZKb9TtbDbPDRBH9fMsIzP2TAY8V6Hw+dhY4cmjqPI
 988kXc/iE9v+6GX8aTsEqtd+7LS5QqS310KX6NBSpa27zdM9At7og0oBMZ1yj5Chba
 8xKZ5zM3iwgtzLizCpkSu2qEAQPitG5sN2R5owqJer0AIiKN3HSs+z/KND3jaIXEHu
 6Hz/uB4kBFCCHVmJqQDdEd1sf9A9oLaoX3yabD4uNrRwbF5LsIQ2eJexF3PgBfrzOp
 WHbrvjZtpT+2cNFXopnfR+WUWNs0Js1bqgSRYsm7W2eoaF8m0VPfo6PP2q3N6cHBRC
 hZByJABK/zdkQ==
Message-ID: <sashiko-outbox-287759@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/6] iommu/msm: look up the context master that
 belongs to the device
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261225-fix-qcom-smmu-v3-1-66f5809aaf3d@oss.qualcomm.com>
References: <20261225-fix-qcom-smmu-v3-0-66f5809aaf3d@oss.qualcomm.com>
 <20261225-fix-qcom-smmu-v3-1-66f5809aaf3d@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 23:45:32 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] iommu/msm: single dom_node corrupts list_attached on
  multi-device attach
- [High] iommu/msm: stale M2VCBR_N CBNDX routing after
  msm_iommu_identity_attach()
- [Medium] iommu/msm: flush and iova_to_phys callbacks ignore per-device
  master ownership
--

commit 45f01d661a9ba0583a7260326b7066bb8671b99a
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

iommu/msm: look up the context master that belongs to the device

This commit adds find_master_for_dev() to match a device's of_node against
an IOMMU's ctx_list instead of inspecting only the first entry, and updates
find_iommu_for_dev(), msm_iommu_attach_dev(), and
msm_iommu_identity_attach() to use it.

> diff --git a/drivers/iommu/msm_iommu.c b/drivers/iommu/msm_iommu.c
> index 4e73e5d6c40d6..3c5e3e4f738d8 100644
> --- a/drivers/iommu/msm_iommu.c
> +++ b/drivers/iommu/msm_iommu.c
> @@ -359,22 +359,28 @@ static int msm_iommu_domain_config(struct msm_priv =
*priv)
>  }
> =20
>  /* Must be called under msm_iommu_lock */
> -static struct msm_iommu_dev *find_iommu_for_dev(struct device *dev)
> +static struct msm_iommu_ctx_dev *find_master_for_dev(struct msm_iommu_de=
v *iommu,
> +						     struct device *dev)
>  {
> -	struct msm_iommu_dev *iommu, *ret =3D NULL;
>  	struct msm_iommu_ctx_dev *master;
> =20
> -	list_for_each_entry(iommu, &qcom_iommu_devices, dev_node) {
> -		master =3D list_first_entry(&iommu->ctx_list,
> -					  struct msm_iommu_ctx_dev,
> -					  list);
> -		if (master->of_node =3D=3D dev->of_node) {
> -			ret =3D iommu;
> -			break;
> -		}
> -	}
> +	list_for_each_entry(master, &iommu->ctx_list, list)
> +		if (master->of_node =3D=3D dev->of_node)
> +			return master;
> =20
> -	return ret;
> +	return NULL;
> +}

[Severity: Medium]
Should msm_iommu_iova_to_phys(), __flush_iotlb(), and __flush_iotlb_range()
also be updated to respect per-device master ownership?

On an IOMMU shared by multiple devices, msm_iommu_iova_to_phys() still
picks list_first_entry(&iommu->ctx_list, ...), so a domain attached to a
non-head device translates through the wrong context bank and returns an
incorrect physical address or 0.

__flush_iotlb() and __flush_iotlb_range() likewise still iterate every
entry in iommu->ctx_list, invalidating TLBs of unrelated domains and
unattached masters.

[ ... ]

> @@ -406,34 +412,31 @@ static int msm_iommu_attach_dev(struct iommu_domain=
 *domain, struct device *dev,
> =20
>  	spin_lock_irqsave(&msm_iommu_lock, flags);
>  	list_for_each_entry(iommu, &qcom_iommu_devices, dev_node) {
> -		master =3D list_first_entry(&iommu->ctx_list,
> -					  struct msm_iommu_ctx_dev,
> -					  list);
> -		if (master->of_node =3D=3D dev->of_node) {
> -			ret =3D __enable_clocks(iommu);
> -			if (ret)
> -				goto fail;
> -
> -			list_for_each_entry(master, &iommu->ctx_list, list) {
> -				if (master->num) {
> -					dev_err(dev, "domain already attached");
> -					ret =3D -EEXIST;
> -					goto fail;
> -				}
> -				master->num =3D
> -					msm_iommu_alloc_ctx(iommu->context_map,
> -							    0, iommu->ncb);
> -				if (IS_ERR_VALUE(master->num)) {
> -					ret =3D -ENODEV;
> -					goto fail;
> -				}
> -				config_mids(iommu, master);
> -				__program_context(iommu->base, master->num,
> -						  priv);
> -			}
> -			__disable_clocks(iommu);
> -			list_add(&iommu->dom_node, &priv->list_attached);
> +		master =3D find_master_for_dev(iommu, dev);
> +		if (!master)
> +			continue;
> +
> +		ret =3D __enable_clocks(iommu);
> +		if (ret)
> +			goto fail;
> +
> +		if (master->num) {
> +			dev_err(dev, "domain already attached");
> +			ret =3D -EEXIST;
> +			goto fail;
>  		}
> +
> +		master->num =3D msm_iommu_alloc_ctx(iommu->context_map,
> +						  0, iommu->ncb);
> +		if (IS_ERR_VALUE(master->num)) {
> +			ret =3D -ENODEV;
> +			goto fail;
> +		}
> +
> +		config_mids(iommu, master);
> +		__program_context(iommu->base, master->num, priv);
> +		__disable_clocks(iommu);
> +		list_add(&iommu->dom_node, &priv->list_attached);
>  	}

[Severity: High]
Can this list_add() corrupt priv->list_attached when two devices share an
IOMMU?

struct msm_iommu_dev has only a single dom_node list_head.  When a second
device on the same IOMMU attaches to another domain, adding iommu->dom_node
to the second domain's list_attached overwrites its pointers without
unlinking it from the first domain's list.

Later traversals of the first domain's list_attached in __flush_iotlb() or
msm_iommu_identity_attach() then walk into the second domain's list head
and treat it as a struct msm_iommu_dev, causing out-of-bounds accesses or
use-after-free.  Attaching both devices to the same domain instead creates
a self-loop and spins forever under msm_iommu_lock.

[ ... ]

> @@ -460,14 +463,16 @@ static int msm_iommu_identity_attach(struct iommu_d=
omain *identity_domain,
> =20
>  	spin_lock_irqsave(&msm_iommu_lock, flags);
>  	list_for_each_entry(iommu, &priv->list_attached, dom_node) {
> +		master =3D find_master_for_dev(iommu, dev);
> +		if (!master)
> +			continue;
> +
>  		ret =3D __enable_clocks(iommu);
>  		if (ret)
>  			goto fail;
> =20
> -		list_for_each_entry(master, &iommu->ctx_list, list) {
> -			msm_iommu_free_ctx(iommu->context_map, master->num);
> -			__reset_context(iommu->base, master->num);
> -		}
> +		msm_iommu_free_ctx(iommu->context_map, master->num);
> +		__reset_context(iommu->base, master->num);
>  		__disable_clocks(iommu);
>  	}

[Severity: High]
Does detaching here leave M2VCBR_N routing master->mids[] to the freed
context bank?

config_mids() programs SET_CBNDX() in the global M2VCBR_N register for each
MID in master->mids[], which __reset_context() does not clear.  Once
msm_iommu_free_ctx() returns master->num to iommu->context_map, a second
device attaching on the same IOMMU can reuse and enable that context bank.

DMA from the detached identity-domain device will then be translated
through the second device's page tables instead of bypassing, causing
faults or cross-device DMA into another device's mappings.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-fix-qcom-s=
mmu-v3-0-66f5809aaf3d@oss.qualcomm.com?part=3D1
