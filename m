Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE10D606A686
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 20:11:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eG9pA/zJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5862010F628;
	Mon,  7 Dec 2026 20:11:12 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3ECF210F628
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 20:11:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7A1176243B;
 Mon,  7 Dec 2026 20:11:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D4681F00936;
 Mon,  7 Dec 2026 20:11:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796674265;
 bh=5kfc85QuCSn4MLPeJ1677SYzCNsCW/Y33rBqn+zhR88=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=eG9pA/zJ4zgiyETlnx4W/VN3z6VfuwO3Jx9fVZ7M3dgZQPxduz4GtvLpPt8mq9ycD
 dmH/Pe6leK679Fi9SvM3hyTiLKRG/sLYT10SGqkKoV1f1K/MzUu2A94izRVb0QfQHe
 Kt++ztssamDjGlpB/7ILrzkG5IFLlrTC1Iock5NnNXx42iZq/svl1wVBAuET6c5jiR
 JnS4A1Ag7cUz44v7eBx40Z5zRJYDP9WBh1OmruKYEhfQWti9IuVs/iW6kAnhNqJaZ1
 eTBLvjKGFdhBCbME2qSQerFGqJMLf68m7IYx9nQ5UkhiDXfuSYGH2CUS91RdmyUW9k
 V45IQ/OHPXMww==
Message-ID: <sashiko-outbox-254981@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 25/33] iommufd: use iova_to_phys_length for efficient
 unmap and phys lookup
To: "Guanghui Feng" <guanghuifeng@linux.alibaba.com>
Cc: dri-devel@lists.freedesktop.org, kvm@vger.kernel.org
In-Reply-To: <20261207115651.989223-26-guanghuifeng@linux.alibaba.com>
References: <20260603151804.1963871-33-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-1-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-26-guanghuifeng@linux.alibaba.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 20:11:04 +0000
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

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] iommufd: iopt_area_unpin_domain() queries already-unmapped
  IOVAs on carry
- [Medium] iommufd: batch_last_index underflow on empty-batch error in
  unpin path
- [Medium] iommufd: 2x page-table walks on 4K pages via
  iommu_iova_to_phys_length()
- [Medium] iommufd: batch_from_domain() walks and discards full spans at
  full batches
- [Low] iommufd: 32-bit batch->total_pfns overflow in
  batch_from_domain() loop
- [Low] iommufd: duplicated domain-lookup and unpin logic in pages.c
--

commit f22b3088c2774f72fb1543cba356d8aaff0be7d4
Author: Guanghui Feng <guanghuifeng@linux.alibaba.com>

iommufd: use iova_to_phys_length for efficient unmap and phys lookup

This commit converts batch_from_domain(), raw_pages_from_domain(), and
iopt_get_phys() to use iommu_iova_to_phys_length() so contiguous spans are
resolved in a single lookup instead of per-page walks.  It also propagates
translation failures as -ENOENT across the domain-reading and unpinning
paths.

> diff --git a/drivers/iommu/iommufd/pages.c b/drivers/iommu/iommufd/pages.c
> index fcdbde007a9ab..54802f7b794e8 100644
> --- a/drivers/iommu/iommufd/pages.c
> +++ b/drivers/iommu/iommufd/pages.c
> @@ -403,69 +403,185 @@ static bool batch_add_pfn(struct pfn_batch *batch,=
 unsigned long pfn)
>   * Fill the batch with pfns from the domain. When the batch is full, or =
it
>   * reaches last_index, the function will return. The caller should use
>   * batch->total_pfns to determine the starting point for the next iterat=
ion.
> + *
> + * Returns 0 on success or -ENOENT if the domain cannot translate an iov=
a.
>   */
> -static void batch_from_domain(struct pfn_batch *batch,
> -			      struct iommu_domain *domain,
> -			      struct iopt_area *area, unsigned long start_index,
> -			      unsigned long last_index)
> +static int batch_from_domain(struct pfn_batch *batch,
> +			     struct iommu_domain *domain,
> +			     struct iopt_area *area,
> +			     unsigned long start_index,
> +			     unsigned long last_index)
>  {

[ ... ]

> +		phys =3D iommu_iova_to_phys_length(domain, iova,
> +						 last_iova, &len);
> +		if (WARN_ON_ONCE(phys =3D=3D PHYS_ADDR_MAX))
> +			return -ENOENT;

[Severity: Medium]
Does calling iommu_iova_to_phys_length() in a loop double page-table walks
for fragmented 4KB mappings?

For every span that does not reach last_iova, iommu_iova_to_phys_length()
probes iova + len to check whether the next page is physically contiguous:

drivers/iommu/iommu.c:iommu_iova_to_phys_length() {
    ...
	while (len < range_len) {
		...
		if (domain->ops->iova_to_phys_length) {
			next_phys =3D domain->ops->iova_to_phys_length(domain,
								     next_iova,
								     last_iova,
								     &next_len);
			if (next_phys =3D=3D PHYS_ADDR_MAX)
				break;
		} else {
    ...
		if (phys > PHYS_ADDR_MAX - len || next_phys !=3D phys + len)
			break;
    ...
}

When the next page is discontiguous, next_phys and next_len are discarded,
and the loop here immediately translates that exact same iova again.  Across
N non-contiguous 4KB pages, this turns N lookups into 2N - 1 walks (doubling
multi-level page-table walks on io-pgtable-arm and generic_pt, and doubling
mappings_lock acquisitions on virtio-iommu).  raw_pages_from_domain() has
the same regression.

[ ... ]

> +		/*
> +		 * The npfns counter in the batch is a u32, add the span in
> +		 * segments when it is too large. When the batch is full the
> +		 * caller will come back with a new batch.
> +		 */
> +		for (i =3D 0; i < npages;) {
> +			u32 nr =3D min_t(unsigned long, npages - i, MAX_NPFNS);
> +
> +			if (!batch_add_pfn_num(batch, PHYS_PFN(phys) + i, nr,
> +					       BATCH_CPU_MEMORY))
> +				return 0;
> +			i +=3D nr;
> +		}

[Severity: Low]
Can this splitting loop overflow the 32-bit batch->total_pfns counter?

struct pfn_batch defines total_pfns as an unsigned int (the same 32-bit
maximum as MAX_NPFNS), and batch_add_pfn_num() adds nr to batch->total_pfns
without checking for overflow.  Whenever npages exceeds MAX_NPFNS, adding a
second segment into the same batch wraps batch->total_pfns modulo 2^32,
corrupting index advancement in pfn_reader_next() and unmap/unpin bounds in
iopt_area_unpin_domain().

Also, when batch->end =3D=3D batch->array_size and batch->npfns[end - 1] is
non-zero, passing nr > MAX_NPFNS - batch->npfns[end - 1] makes
batch_add_pfn_num() return false immediately instead of partially filling
the remaining space in the last slot.  Capping nr by
UINT_MAX - batch->total_pfns (or widening total_pfns to unsigned long) would
avoid the overflow.

[ ... ]

> +static int raw_pages_from_domain(struct iommu_domain *domain,
> +				 struct iopt_area *area,
> +				 unsigned long start_index,
> +				 unsigned long last_index,
> +				 struct page **out_pages)
>  {

[ ... ]

> +		for (i =3D 0; i < npages; i++)
> +			*(out_pages++) =3D pfn_to_page(PHYS_PFN(phys) + i);
> +
> +		start_index +=3D npages;
> +		iova +=3D npages * PAGE_SIZE - page_offset;
>  		page_offset =3D 0;
> -		start_index++;
>  	}
> -	return out_pages;
> +	return 0;
>  }

[Severity: Low]
This isn't a bug, but raw_pages_from_domain() duplicates the
iommu_iova_to_phys_length() lookup, page_offset normalization, and npages
stepping logic from batch_from_domain() almost verbatim, differing only in
how each (pfn, npages) span is recorded.  The new if (rc) flush block at the
end of iopt_area_unpin_domain() also duplicates the loop body's unmap,
unpin, and carry tail.  Extracting a small shared helper for resolving the
next contiguous CPU-page PFN span would keep both paths from diverging.

>  /* Continues reading a domain until we reach a discontinuity in the pfns=
. */
> -static void batch_from_domain_continue(struct pfn_batch *batch,
> -				       struct iommu_domain *domain,
> -				       struct iopt_area *area,
> -				       unsigned long start_index,
> -				       unsigned long last_index)
> +static int batch_from_domain_continue(struct pfn_batch *batch,
> +				      struct iommu_domain *domain,
> +				      struct iopt_area *area,
> +				      unsigned long start_index,
> +				      unsigned long last_index)
>  {
>  	unsigned int array_size =3D batch->array_size;
> +	int rc;
> =20
>  	batch->array_size =3D batch->end;
> -	batch_from_domain(batch, domain, area, start_index, last_index);
> +	rc =3D batch_from_domain(batch, domain, area, start_index, last_index);
>  	batch->array_size =3D array_size;
> +	return rc;
>  }

[Severity: Medium]
Will batch_from_domain() now walk and discard entire contiguous physical
spans at full-batch boundaries and in batch_from_domain_continue()?

Previously, hitting a full batch or probing past a hole with
batch->array_size =3D=3D batch->end did a single-page iommu_iova_to_phys() =
call
and exited immediately.  Now batch_from_domain() always passes a non-NULL
&len to iommu_iova_to_phys_length(), walking the entire maximal contiguous
span up to last_iova before batch_add_pfn_num() rejects it.

Because batch_from_domain() does not stop once batch->end =3D=3D batch->arr=
ay_size
after consuming a maximal span, it walks and discards the next contiguous
span; pfn_reader_next() then re-enters pfn_reader_fill_span() ->
batch_from_domain() on the already-full batch to detect fullness, walking
and discarding that same span a second time before the next
pfn_reader_next() call walks it a third time.  Similarly,
batch_from_domain_continue() walks the entire contiguous region inside a
skipped access_itree span whenever last_index + 1 is discontiguous with the
hole.  Stopping once batch->end =3D=3D batch->array_size after a maximal sp=
an,
and probing with mapped_length =3D=3D NULL first when entered with
batch->end =3D=3D batch->array_size, would avoid these discarded walks.

[ ... ]

> @@ -1694,8 +1810,10 @@ iopt_area_unpin_domain(struct pfn_batch *batch, st=
ruct iopt_area *area,
>  		       unsigned long *unmapped_end_index,
>  		       unsigned long real_last_index)
>  {
> +	unsigned long batch_last_index;
> +	int rc =3D 0;
> +
>  	while (start_index <=3D last_index) {
> -		unsigned long batch_last_index;
> =20
>  		if (*unmapped_end_index <=3D last_index) {
>  			unsigned long start =3D
> @@ -1706,9 +1824,11 @@ iopt_area_unpin_domain(struct pfn_batch *batch, st=
ruct iopt_area *area,
>  				WARN_ON(*unmapped_end_index -
>  						batch->total_pfns !=3D
>  					start_index);
> -			batch_from_domain(batch, domain, area, start,
> -					  last_index);
> +			rc =3D batch_from_domain(batch, domain, area, start,
> +					       last_index);
>  			batch_last_index =3D start_index + batch->total_pfns - 1;
> +			if (WARN_ON(rc))
> +				break;
>  		} else {
>  			batch_last_index =3D last_index;
>  		}
> @@ -1726,10 +1846,13 @@ iopt_area_unpin_domain(struct pfn_batch *batch, s=
truct iopt_area *area,
>  		 * batch.
>  		 */
>  		if (batch_last_index =3D=3D last_index &&
> -		    last_index !=3D real_last_index)
> -			batch_from_domain_continue(batch, domain, area,
> -						   last_index + 1,
> -						   real_last_index);
> +		    last_index !=3D real_last_index) {
> +			rc =3D batch_from_domain_continue(batch, domain, area,
> +							last_index + 1,
> +							real_last_index);
> +			if (WARN_ON(rc))
> +				break;
> +		}

[Severity: Medium]
Can batch_from_domain_continue() be called here on IOVAs that were already
unmapped by an earlier carry?

Suppose a physically contiguous area (for example, a 2MB hugepage covering
indices [0, 15]) has two disjoint used spans in domains_itree or
access_itree, leaving holes [0, 1] and [4, 5].  On hole [0, 1],
batch_from_domain_continue() reads the contiguous remainder [2, 15], unmaps
[0, 15], sets *unmapped_end_index =3D 16, and carries [2, 15].  After
batch_skip_carry() skips [2, 3], hole [4, 5] enters with
*unmapped_end_index =3D 16, takes the else branch (setting
batch_last_index =3D 5), and still satisfies
batch_last_index =3D=3D last_index && last_index !=3D real_last_index.

Previously, querying index 6 silently returned 0 and failed to merge.  Now
iommu_iova_to_phys_length() returns PHYS_ADDR_MAX, firing WARN_ON_ONCE() in
batch_from_domain() and a repeatable WARN_ON(rc) here during normal
unmap/unpin (panicking systems running with panic_on_warn=3D1).  Guarding t=
his
call with *unmapped_end_index <=3D batch_last_index avoids querying
already-unmapped IOVAs.

[ ... ]

> +	if (rc) {
> +		if (*unmapped_end_index <=3D batch_last_index) {
> +			iopt_area_unmap_domain_range(area, domain,
> +						     *unmapped_end_index,
> +						     start_index +
> +						     batch->total_pfns - 1);
> +			*unmapped_end_index =3D start_index + batch->total_pfns;
> +		}
> +
> +		/* unpin must follow unmap */
> +		batch_unpin(batch, pages, 0,
> +			    batch_last_index - start_index + 1);
> +		batch_clear_carry(batch,
> +				  *unmapped_end_index - batch_last_index - 1);
> +	}

[Severity: Medium]
Does batch_last_index underflow to ULONG_MAX if batch_from_domain() fails
with an empty batch at start_index =3D=3D 0?

When batch_from_domain() returns -ENOENT with batch->total_pfns =3D=3D 0 and
start_index =3D=3D 0, batch_last_index =3D start_index + batch->total_pfns =
- 1
underflows to ULONG_MAX.  The check *unmapped_end_index <=3D batch_last_ind=
ex
then evaluates true (0 <=3D ULONG_MAX) and calls
iopt_area_unmap_domain_range(area, domain, 0, ULONG_MAX).

In iopt_area_index_to_iova_last(), (ULONG_MAX + 1) * PAGE_SIZE wraps to 0,
so when area->page_offset is non-zero the unmap length passed to
iommu_unmap_nofail() wraps to (unsigned long)(-area->page_offset), unmapping
unrelated IOVA ranges in the domain.  Even when start_index > 0 and
*unmapped_end_index < start_index, this unmaps
[*unmapped_end_index, start_index - 1] despite zero PFNs in the batch.
Guarding this error flush on batch->total_pfns !=3D 0 prevents the underflow
and invalid unmap.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207115651.9892=
23-1-guanghuifeng@linux.alibaba.com?part=3D25
