Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4758F606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 18:59:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YgroquqK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A0E3710E88E;
	Fri,  4 Dec 2026 18:59:50 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AC84010E88E
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 18:59:44 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C7D9B61B68;
 Fri,  4 Dec 2026 18:59:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2AD171F00A11;
 Fri,  4 Dec 2026 18:59:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796410783;
 bh=ycgOYNB+vt11AUpgvl/5CBk965GGucgH98cxo4yoD34=;
 h=Date:To:From:Subject:Cc:References:In-Reply-To;
 b=YgroquqKMw2CWTyqs5FIWiJ/tkzFwwIbNXeGWP1a+vnSCmeEErOBbgD1hnOB8Sbwv
 heutAJ7OXYJj8B2SXTvHCoCv1hx2OR4RVVfswU8INyB9ExXNA16+PBoQexzsHjd0RT
 xbSgAb3eiaq7QSTQNGw/pylTdCbL2hDeXtSNxR5p9DnK56TsGTdO97N4a4NbSsB2hk
 Zt5dgpsSJY+oByLeLF0POz5Jhzj6Fdb/yiXL0ihn0a/kVRSQTIS+U9w8+ByfFj4iwQ
 rf5phcbFCwDq7/W0MqSJuAoVG/CGZakDMUOlkSeybgb33WDTNJZM6oxvyo+XN/aivl
 o6tqiMcV9uQQw==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 19:59:33 +0100
Message-Id: <DNC6H0KO23TM.2SDGOKKTAZ2QP@kernel.org>
To: "Alok Kumar" <alkumar@nvidia.com>
From: "Danilo Krummrich" <dakr@kernel.org>
Subject: Re: [PATCH v6 12/34] gpu: nova-core: mm: add VramRegion
Cc: <acourbot@nvidia.com>, <kvm@vger.kernel.org>,
 <rust-for-linux@vger.kernel.org>, <nova-gpu@lists.linux.dev>,
 <linux-pci@vger.kernel.org>, <alex@shazbot.org>, <jgg@nvidia.com>,
 <yishaih@nvidia.com>, <skolothumtho@nvidia.com>, <kevin.tian@intel.com>,
 <airlied@gmail.com>, <simona@ffwll.ch>, <ojeda@kernel.org>,
 <alex.gaynor@gmail.com>, <boqun.feng@gmail.com>, <gary@garyguo.net>,
 <bjorn3_gh@protonmail.com>, <lossin@kernel.org>, <a.hindborg@kernel.org>,
 <aliceryhl@google.com>, <tmgross@umich.edu>, <markus.probst@posteo.de>,
 <jhubbard@nvidia.com>, <apopple@nvidia.com>, <joelagnelf@nvidia.com>,
 <ecourtney@nvidia.com>, <cjia@nvidia.com>, <smitra@nvidia.com>,
 <kjaju@nvidia.com>, <ankita@nvidia.com>, <aniketa@nvidia.com>,
 <kwankhede@nvidia.com>, <targupta@nvidia.com>,
 <linux-kernel@vger.kernel.org>, <zhiwang@kernel.org>, <zhiw@nvidia.com>,
 <boqun@kernel.org>, <daniel.almeida@collabora.com>, <tamird@kernel.org>,
 <work@onurozkan.dev>, <jgg@ziepe.ca>, <bhelgaas@google.com>,
 <kwilczynski@kernel.org>, <dri-devel@lists.freedesktop.org>,
 <peter@colberg.org>, <xinmengs@nvidia.com>
References: <cover.1796191007.git.alkumar@nvidia.com>
 <d7914835fe2fc1582b8239cc09f1e7ad7a3b09ba.1796191007.git.alkumar@nvidia.com>
In-Reply-To: <d7914835fe2fc1582b8239cc09f1e7ad7a3b09ba.1796191007.git.alkumar@nvidia.com>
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
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed Dec 2, 2026 at 9:28 AM CET, Alok Kumar wrote:
> diff --git a/drivers/gpu/nova-core/mm/vram.rs b/drivers/gpu/nova-core/mm/=
vram.rs
> index 63bc0ce93663..be3076d065c6 100644
> --- a/drivers/gpu/nova-core/mm/vram.rs
> +++ b/drivers/gpu/nova-core/mm/vram.rs
> @@ -21,6 +21,21 @@
>      PAGE_SIZE, //
>  };
> =20
> +/// Rebases the nonempty range `rel`, relative to the start of `base`, o=
nto `base`.
> +///
> +/// Returns `EINVAL` if `rel` is empty or does not fit within `base`.
> +fn rebase(base: &Range<u64>, rel: Range<u64>) -> Result<Range<u64>> {
> +    let start =3D base.start.checked_add(rel.start).ok_or(EINVAL)?;
> +    let end =3D base.start.checked_add(rel.end).ok_or(EINVAL)?;
> +
> +    // Check that the rebased range on not empty and fits within `base`.
> +    if start >=3D end || end > base.end {
> +        return Err(EINVAL);
> +    }
> +
> +    Ok(start..end)
> +}
> +
>  /// A physically contiguous VRAM allocation.
>  ///
>  /// # Invariants
> @@ -38,6 +53,47 @@ impl VramBlock {
>      pub(crate) const fn range(&self) -> &Range<u64> {
>          &self.range
>      }
> +
> +    /// Creates a byte range relative to this allocation, borrowing its =
backing storage.
> +    pub(crate) fn region(&self, range: Range<u64>) -> Result<VramRegion<=
'_>> {
> +        Ok(VramRegion {
> +            backing: self,
> +            // INVARIANT: `rebase` returns a nonempty range.
> +            range: rebase(&self.range, range)?,
> +        })
> +    }
> +}
> +
> +/// A byte range borrowing its backing VRAM allocation.
> +///
> +/// # Invariants
> +///
> +/// `range.start < range.end`, and `range` lies within the range of `bac=
king`.
> +#[derive(Clone)]
> +pub(crate) struct VramRegion<'pool> {
> +    backing: &'pool VramBlock,

'pool seems odd here, I think 'block would be reasonable, but in this case =
I'd
just use 'a.

> +    range: Range<u64>,
> +}
> +
> +impl VramRegion<'_> {
> +    /// Returns the range covered by this region.
> +    pub(crate) const fn range(&self) -> &Range<u64> {
> +        &self.range
> +    }
> +
> +    /// Returns the length of this region in bytes.
> +    pub(crate) const fn len(&self) -> u64 {
> +        self.range.end.saturating_sub(self.range.start)

saturating_sub() seems unnecessary given the type invariant.

> +    }
> +
> +    /// Creates a nonempty subregion relative to this view's start.
> +    pub(crate) fn subregion(&self, range: Range<u64>) -> Result<Self> {
> +        Ok(Self {
> +            backing: self.backing,
> +            // INVARIANT: `rebase` returns a nonempty range.
> +            range: rebase(&self.range, range)?,
> +        })
> +    }
>  }
> =20
>  impl GpuMm<'_> {

