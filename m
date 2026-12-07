Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03ED2606A693
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 17:54:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fZDtalCb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7010E10F51D;
	Mon,  7 Dec 2026 17:54:52 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 28B2710F51D
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 17:54:46 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D289440E2B;
 Mon,  7 Dec 2026 17:54:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B23F1F0093B;
 Mon,  7 Dec 2026 17:54:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796666085;
 bh=GkTptx0MtQdi2P7t1lpAPuQlBwqgEAIV+8kzDsgXtY0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=fZDtalCbLkyIV60IqikFE6wTm/7+d0amJ4lxviY9jF2+vjJozNwyOrQJNHnkdf/yI
 I9AWoFoAHIJ7dlIgoopl0AL2t/GIX95qz0LBfZsBflFg/Egf7v/rl9qPdzeealO1kk
 2JNvO9B3quezCr3G8I+n0XTUleum5sWBaFFYEh3P2f2s1Dy1nuHH9hlPt0IfQekUC/
 cHTwhSHnK0/KlGHMGoG/QrKxMHtNqk0yHSAjngXSsa53hZfbEuE7K05Mj4XGbgPhbe
 bpjIkP6zK4UlYkNHGCmQA0PspszAQRj2zBYvgPDadM+dtM5LfJXTqkpN5jCgM8ABYx
 k117gQwaA551Q==
Message-ID: <sashiko-outbox-254669@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 18/33] iommu/s390: implement iova_to_phys_length
To: "Guanghui Feng" <guanghuifeng@linux.alibaba.com>
Cc: dri-devel@lists.freedesktop.org, kvm@vger.kernel.org
In-Reply-To: <20261207115651.989223-19-guanghuifeng@linux.alibaba.com>
References: <20260603151804.1963871-33-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-1-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-19-guanghuifeng@linux.alibaba.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 17:54:45 +0000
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
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] iommu/s390: commit message omits sub-page offset fix in
  translation
- [Low] iommu/s390: last_iova - iova + 1 wraps in
  s390_iommu_iova_to_phys_length()
--

commit 44983d33fc7479db53532216932e855599997e11
Author: Guanghui Feng <guanghuifeng@linux.alibaba.com>

> iommu/s390: implement iova_to_phys_length
>
> Implement iova_to_phys_length for s390 IOMMU driver, returning the
> contiguous length from @iova within the current mapping entry.
>
> The reported length is measured from @iova to the end of the page,
> clamped to @last_iova, and a failed translation returns
> PHYS_ADDR_MAX instead of 0.
>
> Signed-off-by: Guanghui Feng <guanghuifeng@linux.alibaba.com>

[Severity: Low]
Should the commit message mention that s390_iommu_iova_to_phys_length()
now preserves the sub-page offset from iova?

Previously, s390_iommu_iova_to_phys() computed pte & ZPCI_PTE_ADDR_MASK
and discarded the lower 12 bits of iova.  Adding
(iova & ~ZPCI_PTE_ADDR_MASK) fixes a pre-existing bug and changes the
value returned by iommu_iova_to_phys() for unaligned IOVAs on s390.

> diff --git a/drivers/iommu/s390-iommu.c b/drivers/iommu/s390-iommu.c
> index a280ad4f63b72..2cc41e1faa0a1 100644
> --- a/drivers/iommu/s390-iommu.c
> +++ b/drivers/iommu/s390-iommu.c

[ ... ]

> @@ -1014,8 +1016,21 @@ static phys_addr_t s390_iommu_iova_to_phys(struct =
iommu_domain *domain,
>  		if (reg_entry_isvalid(ste)) {
>  			pto =3D get_st_pto(ste);
>  			pte =3D READ_ONCE(pto[px]);
> -			if (pt_entry_isvalid(pte))
> -				phys =3D pte & ZPCI_PTE_ADDR_MASK;
> +			if (pt_entry_isvalid(pte)) {
> +				phys =3D (pte & ZPCI_PTE_ADDR_MASK) |
> +				       (iova & ~ZPCI_PTE_ADDR_MASK);
> +
> +				/*
> +				 * The reported length is measured from
> +				 * @iova to the end of the page, clamped
> +				 * to @last_iova.
> +				 */
> +				if (mapped_length)
> +					*mapped_length =3D min_t(size_t,
> +							 SZ_4K -
> +							 (iova & (SZ_4K - 1)),
> +							 last_iova - iova + 1);

[Severity: Low]
Can last_iova - iova + 1 wrap around to 0 here?

On a ZPCI_TABLE_TYPE_RFX domain, s390_domain_alloc_paging() sets the
aperture to [0, U64_MAX] via max_tbl_size().  If IOVA 0 is mapped and
queried with last_iova =3D=3D U64_MAX, last_iova - iova + 1 overflows to 0
and stores 0 in *mapped_length.

iommu_iova_to_phys_length() then triggers WARN_ON_ONCE(!len) and fails
the translation with PHYS_ADDR_MAX.  Using
iommu_iova_range_len(iova, last_iova) avoids the wraparound.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207115651.9892=
23-1-guanghuifeng@linux.alibaba.com?part=3D18
