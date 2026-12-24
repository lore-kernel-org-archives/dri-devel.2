Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9564606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 23:42:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KPt73T4O
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 420DB10E140;
	Thu, 24 Dec 2026 23:42:46 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D22D910E140
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 23:42:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9064440B2D;
 Thu, 24 Dec 2026 23:42:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5444F1F000D9;
 Thu, 24 Dec 2026 23:42:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798155759;
 bh=zpZJVwMS2SmCrDJVUrNIbak19Oox9mOR1o9oD0HVxLo=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=KPt73T4OpFDfW9u3VUgeOlnyt+ObFgoxD9P67Dr7Hs4j8lIE95RNNI0+L4WmdP/V2
 x8AI5LG4KdbTfkLuAmeCWrAuvTe8pK1rFTbfzx48s1J5sa0ogKj3IAbDGdo83UkUUe
 EClC7ke8ftxkLQTCNiyz0QY1dL4tBAwY5qUrH+QW70c2aNrNv0hSDY8/3TRIBpW+iU
 nbzBu1KwDfMq5k0y1eZaH8Pzc5aNvt75oQPzNWu5ZkhBZuchjzfaapQY91/YQL6Jn+
 MnZt//cdKuf6VuDj0RgqeQa57cnhAn4kum0opmYpE8s8Km7gTu6q7kVw+8wQZYnFMj
 nRv/aRsafJqDQ==
Message-ID: <sashiko-outbox-287755@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 5/6] iommu/msm: unwind the attach path when
 programming a context fails
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261225-fix-qcom-smmu-v3-5-66f5809aaf3d@oss.qualcomm.com>
References: <20261225-fix-qcom-smmu-v3-0-66f5809aaf3d@oss.qualcomm.com>
 <20261225-fix-qcom-smmu-v3-5-66f5809aaf3d@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 23:42:37 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] iommu/msm: msm_iommu_attach_dev() fails to unwind earlier
  attached IOMMUs
--

commit 53c350487d09d5bfd6e48b40b856a6192e100c0f
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

iommu/msm: unwind the attach path when programming a context fails

This commit disables clocks on the error paths in msm_iommu_attach_dev(),
stores the allocated context bank number in master->num only after
checking for errors, and propagates the allocator's error code.

> diff --git a/drivers/iommu/msm_iommu.c b/drivers/iommu/msm_iommu.c
> index 31eae65abdbf0..dce9aa5475a65 100644
> --- a/drivers/iommu/msm_iommu.c
> +++ b/drivers/iommu/msm_iommu.c
> @@ -422,6 +422,8 @@ static int msm_iommu_attach_dev(struct iommu_domain *=
domain, struct device *dev,
> =20
>  	spin_lock_irqsave(&msm_iommu_lock, flags);
>  	list_for_each_entry(iommu, &qcom_iommu_devices, dev_node) {
> +		int num;
> +
>  		master =3D find_master_for_dev(iommu, dev);
>  		if (!master)
>  			continue;
> @@ -433,15 +435,15 @@ static int msm_iommu_attach_dev(struct iommu_domain=
 *domain, struct device *dev,
>  		if (master->num) {
>  			dev_err(dev, "domain already attached");
>  			ret =3D -EEXIST;
> -			goto fail;
> +			goto fail_disable;
>  		}
> =20
> -		master->num =3D msm_iommu_alloc_ctx(iommu->context_map,
> -						  0, iommu->ncb);
> -		if (IS_ERR_VALUE(master->num)) {
> -			ret =3D -ENODEV;
> -			goto fail;
> +		num =3D msm_iommu_alloc_ctx(iommu->context_map, 0, iommu->ncb);
> +		if (num < 0) {
> +			ret =3D num;
> +			goto fail_disable;
>  		}
> +		master->num =3D num;
> =20
>  		config_mids(iommu, master);
>  		__program_context(iommu->base, master->num, priv);
> @@ -449,6 +451,12 @@ static int msm_iommu_attach_dev(struct iommu_domain =
*domain, struct device *dev,
>  		list_add(&iommu->dom_node, &priv->list_attached);
>  	}
> =20
> +	spin_unlock_irqrestore(&msm_iommu_lock, flags);
> +
> +	return 0;
> +
> +fail_disable:
> +	__disable_clocks(iommu);
>  fail:
>  	spin_unlock_irqrestore(&msm_iommu_lock, flags);

[Severity: Medium]
Should fail_disable and fail also roll back IOMMUs attached in earlier
iterations of the qcom_iommu_devices loop?

Devices such as mdp and gpu on APQ8064 span multiple IOMMUs.  If a second
or later IOMMU fails (for example, msm_iommu_alloc_ctx() returns -ENOSPC),
earlier IOMMUs stay linked on priv->list_attached with their context_map
bit set, master->num populated, and hardware context banks enabled.

Because __iommu_group_set_domain_internal() does not detach a device after
attach_dev() fails, callers like msm_iommu_new() immediately call
iommu_domain_free(), which frees priv and its page tables while the
earlier IOMMU's context bank is still active and its dom_node is dangling.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-fix-qcom-s=
mmu-v3-0-66f5809aaf3d@oss.qualcomm.com?part=3D5
