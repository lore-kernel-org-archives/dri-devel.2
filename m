Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69721606A31C
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 21:44:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TlxYz/GU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D5AD010F6C9;
	Mon,  7 Dec 2026 21:44:07 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4BF3B10F6B4
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 21:44:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 731D8612A0;
 Mon,  7 Dec 2026 21:44:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FC6A1F0093B;
 Mon,  7 Dec 2026 21:44:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796679840;
 bh=21osHmgM7NxPWNDbR2RDGUTPQ7OwTzUJnzdZzW8y8Yg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=TlxYz/GUF6f84vGXB7W5eyFgUV73vBLWoEhqYBnTct6QWfO19rpn78puYZNTQMCZS
 /qUwIUzXscwB/tXIV3wkzIIOJTmBYijRsZtwmPuu+8hllA3Uhtyh5J/vnMVsSGGBbG
 x+tPHCasdLyXdBS0uhitpWJUinCpOscdBneQ2SXXWena+HlQ85nuTEeq1c6HnTy7Fh
 OJTP3ZCvwbwuLaMjqMiF+81I5LNlANDVB68muir6QDZV9CuZLXxrz5vYEm3i2S1mx1
 NQWTB1/PWrYnctG1IZgnge1+0XA4R0/YBEZYTBeid1joaIfe2cuXnBearUMtivVPD0
 dga6RBogIK7zw==
Message-ID: <sashiko-outbox-255200@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 33/33] iommu: remove iova_to_phys from domain_ops and
 io_pgtable_ops
To: "Guanghui Feng" <guanghuifeng@linux.alibaba.com>
Cc: dri-devel@lists.freedesktop.org, kvm@vger.kernel.org
In-Reply-To: <20261207115651.989223-34-guanghuifeng@linux.alibaba.com>
References: <20260603151804.1963871-33-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-1-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-34-guanghuifeng@linux.alibaba.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 21:43:59 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] iommu: 32-bit size_t truncation in generic_pt
  iova_to_phys_length()
--

commit eac7c3c66e751d399c0a08a8e6a513d87e8d34f4
Author: Guanghui Feng <guanghuifeng@linux.alibaba.com>

iommu: remove iova_to_phys from domain_ops and io_pgtable_ops

This commit removes the deprecated iova_to_phys callback from struct
iommu_domain_ops and struct io_pgtable_ops, drops the legacy fallback
path in iommu_iova_to_phys_length(), and removes the per-format
DOMAIN_NS(iova_to_phys) wrapper from generic_pt.

> diff --git a/drivers/iommu/iommu.c b/drivers/iommu/iommu.c
> index 1d3570a773284..2f2a8b39c5902 100644
> --- a/drivers/iommu/iommu.c
> +++ b/drivers/iommu/iommu.c

[ ... ]

> @@ -2609,37 +2610,22 @@ phys_addr_t iommu_iova_to_phys_length(struct iomm=
u_domain *domain,
>  		return iova;
>  	}
> =20
> -	if (domain->ops->iova_to_phys_length) {
> -		size_t raw_len =3D 0;
> -
> -		phys =3D domain->ops->iova_to_phys_length(domain, iova,
> -							last_iova,
> -							mapped_length ? &raw_len :
> -								NULL);
> -		if (phys =3D=3D PHYS_ADDR_MAX)
> -			return PHYS_ADDR_MAX;
> -		if (!mapped_length)
> -			return phys;
> -		/*
> -		 * Commit the length only after success: the callback may
> -		 * have written a non-zero length before failing, the
> -		 * public interface guarantees *mapped_length is 0 on
> -		 * failure.
> -		 */
> -		len =3D raw_len;
> -	} else if (domain->ops->iova_to_phys) {
> -		/* Legacy drivers can only translate a single entry */
> -		phys =3D domain->ops->iova_to_phys(domain, iova);
> -		if (!phys)
> -			return PHYS_ADDR_MAX;
> -		len =3D PAGE_SIZE;
> -		if (mapped_length)
> -			*mapped_length =3D len;
> -		else
> -			return phys;
> -	} else {
> +	if (!domain->ops->iova_to_phys_length)
>  		return PHYS_ADDR_MAX;
> -	}
> +
> +	phys =3D domain->ops->iova_to_phys_length(domain, iova, last_iova,
> +						mapped_length ? &raw_len : NULL);
> +	if (phys =3D=3D PHYS_ADDR_MAX)
> +		return PHYS_ADDR_MAX;
> +	if (!mapped_length)
> +		return phys;
> +	/*
> +	 * Commit the length only after success: the callback may
> +	 * have written a non-zero length before failing, the
> +	 * public interface guarantees *mapped_length is 0 on
> +	 * failure.
> +	 */
> +	len =3D raw_len;
> =20
>  	if (WARN_ON_ONCE(!len))
>  		return PHYS_ADDR_MAX;

[Severity: Medium]
Can DOMAIN_NS(iova_to_phys_length)() truncate a 4 GiB contiguous mapping
to 0 on 32-bit kernels?

On 32-bit kernels using a generic_pt format with a 64-bit pt_vaddr_t
(such as vtdss, x86_64, amdv1, or bcm2712), a 4 GiB physically
contiguous mapping starting at iova 0 advances data.seg_end to
0x100000000ULL:

drivers/iommu/generic_pt/iommu_pt.h:DOMAIN_NS(iova_to_phys_length)() {
	...
	if (mapped_length) {
		size_t maxlen =3D iommu_iova_range_len(iova, last_iova);

		*mapped_length =3D min_t(size_t, (size_t)(data.seg_end - iova),
				       maxlen);
	}
	...
}

Casting (data.seg_end - iova) to 32-bit size_t before clamping truncates
0x100000000ULL to 0.  iommu_iova_to_phys_length() then hits
WARN_ON_ONCE(!len) and returns PHYS_ADDR_MAX, causing vfio_unmap_unpin()
to skip the first page, leaving a stale DMA mapping and leaking memory.

Comparing in pt_vaddr_t via min_t(pt_vaddr_t, data.seg_end - iova,
maxlen) would preserve the saturation to maxlen.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207115651.9892=
23-1-guanghuifeng@linux.alibaba.com?part=3D33
