Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B8BB606A320
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 10:11:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m2E19kDP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F2C411126CE;
	Wed, 16 Dec 2026 10:11:31 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 087071126CE
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 10:11:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 481FB626C6;
 Wed, 16 Dec 2026 10:11:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE6F01F01565;
 Wed, 16 Dec 2026 10:11:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797415885;
 bh=bUFdIxndTkRtZk+RlXsGX+2VvT+DWIory+1kffeFm34=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=m2E19kDPHJT2IflZKMQMqs+PO9ffbdDwcC0seibmxfVC9cKeWqVDOweVcaCzJwqCJ
 lzsNF3Rh0a+hPYrabzBHUZTiPBAb5hzJAd1ovpoFa1Tcb4bVhYHsSYt9Gd8/TfeKjm
 Vu3fvv4WjQkM8Gn/QnX6z7fY5qNyNxLlwsB+cZU27hd/U18Fasw+G2ucNGsBnaD/ky
 jy6NpS6f4YlvsI9pqRJKh7NB+VxXRNX5hC5GlUJ4a2YeWbTWniYwyUitsrf0XLaxCW
 5vwPm84VvVxYdoHWCGsdVbfwPbIp5VFx1CD2Tk7oib0+fW+BVUK0zUFPPHZPWuWvdV
 x9W8bQwAmX1aw==
Message-ID: <sashiko-outbox-272714@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 13/13] iommu: rockchip: Keep RK3568 v2 IOMMU page tables
 below 4 GiB
To: "Midgy BALON" <midgy971@gmail.com>, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216095343.2504526-14-midgy971@gmail.com>
References: <20261216095343.2504526-14-midgy971@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 10:11:24 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] iommu/rockchip: unused forward declarations and stray blank line
- [Low] iommu/rockchip: inaccurate comment on of_match_device() matching
--

commit d324519354fd8bfa6c71780c094b77d1202adc20
Author: Midgy BALON <midgy971@gmail.com>

iommu: rockchip: Keep RK3568 v2 IOMMU page tables below 4 GiB

This commit adds an RK3568-specific v2 IOMMU ops variant with GFP_DMA32
and a 32-bit DMA mask so page tables stay below 4 GiB, and lists RK3576
and RK3588 explicitly in rk_iommu_dt_ids[] so they keep the plain v2 ops.

> diff --git a/drivers/iommu/rockchip-iommu.c b/drivers/iommu/rockchip-iomm=
u.c
> index 45d78fca6758a..1d539aa2feb75 100644
> --- a/drivers/iommu/rockchip-iommu.c
> +++ b/drivers/iommu/rockchip-iommu.c
> @@ -1233,6 +1233,9 @@ static const struct iommu_ops rk_iommu_ops =3D {
>  	}
>  };
> =20
> +static struct rk_iommu_ops iommu_data_ops_v2;
> +static struct rk_iommu_ops iommu_data_ops_v2_rk3568;
> +
>  static int rk_iommu_probe(struct platform_device *pdev)
>  {
>  	struct device *dev =3D &pdev->dev;
> @@ -1253,6 +1256,7 @@ static int rk_iommu_probe(struct platform_device *p=
dev)
>  	iommu->num_mmu =3D 0;
> =20
>  	iommu->rk_ops =3D of_device_get_match_data(dev);
> +
>  	if (!iommu->rk_ops)
>  		return -ENOENT;

[Severity: Low]
Are the forward declarations for iommu_data_ops_v2 and
iommu_data_ops_v2_rk3568 needed?  Neither symbol is referenced before its
definition later in the file.  The added blank line before the NULL check
in rk_iommu_probe() also looks unintentional.

[ ... ]

>  static const struct of_device_id rk_iommu_dt_ids[] =3D {
>  	{	.compatible =3D "rockchip,iommu",
>  		.data =3D &iommu_data_ops_v1,
>  	},
> -	{	.compatible =3D "rockchip,rk3568-iommu",
> +	/*
> +	 * The RK3576/RK3588 nodes list "rockchip,rk3568-iommu" as a fallback
> +	 * compatible, and of_match_device() picks the first table entry
> +	 * matching any compatible, so list them explicitly to keep them on
> +	 * the plain v2 ops.
> +	 */
> +	{	.compatible =3D "rockchip,rk3576-iommu",
>  		.data =3D &iommu_data_ops_v2,
>  	},

[Severity: Low]
Is this description of of_match_device() accurate?  __of_match_node()
scans the entire table and picks the entry with the highest compatible
specificity score from __of_device_is_compatible(), regardless of table
order; table order only breaks equal-score ties.

The commit message makes the same claim about first-table-entry matching.
Listing the specific compatibles still works because they score higher
than the rockchip,rk3568-iommu fallback, so updating the comment and
commit message would avoid misleading future readers about table order.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216095343.2504=
526-1-midgy971@gmail.com?part=3D13
