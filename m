Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B33E606A31C
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 20:27:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DHPHJezC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B100C10EA11;
	Mon,  7 Dec 2026 20:27:33 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 90D8F10F688
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 20:27:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B9A5960A9B;
 Mon,  7 Dec 2026 20:27:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 873CD1F0093B;
 Mon,  7 Dec 2026 20:27:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796675245;
 bh=rUvOWw2A2sltlBk1CqeKQ9AW4PbkxOVFfShS4K5AmO0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=DHPHJezCx+1lQb6iCKfoOixqJvRZ0OOw7QDZeNDmhyMqffYsPWPx3cnl/X7n05BZ8
 9PvkjW2r4NmRy0CMbBLX3qUABIixT6tCBIqB6an+axtTLrZczjlKXiPXfVjw/wMbJa
 +E6TlNT3ypTyoWRduEIUn6XeMpwin92aCWfEEPbhTpmcoZOYNoTeUsTSWhRGTL/UHG
 TPrjVDIDa7WlfVacGb77B4CRKnllfErAFjJMJHAvoXC3olmhN5b1yYLeKJ2zwYVUMD
 wKYcfIaXnqB2xISh0/MZ/uvAGfzM4bh6EpN5LTlSl0rtoeGF2MVy2D11LGXbM/LWct
 d2mDtKlsUTqsQ==
Message-ID: <sashiko-outbox-255015@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 09/34] gpu: nova-core: mm: retain BAR1 reservations
 after unmap failure
To: "Alok Kumar" <alkumar@nvidia.com>, dakr@kernel.org, acourbot@nvidia.com,
 kvm@vger.kernel.org, nova-gpu@lists.linux.dev, linux-pci@vger.kernel.org
Cc: alex@shazbot.org, jgg@nvidia.com, yishaih@nvidia.com,
 skolothumtho@nvidia.com, kevin.tian@intel.com, airlied@gmail.com,
 simona@ffwll.ch, ojeda@kernel.org, alex.gaynor@gmail.com, boqun.feng@gmail.com,
 gary@garyguo.net, bjorn3_gh@protonmail.com, lossin@kernel.org,
 a.hindborg@kernel.org, aliceryhl@google.com, tmgross@umich.edu,
 markus.probst@posteo.de, jhubbard@nvidia.com, apopple@nvidia.com,
 joelagnelf@nvidia.com, ecourtney@nvidia.com, cjia@nvidia.com,
 smitra@nvidia.com, kjaju@nvidia.com, ankita@nvidia.com, aniketa@nvidia.com,
 kwankhede@nvidia.com, targupta@nvidia.com, zhiwang@kernel.org, zhiw@nvidia.com,
 boqun@kernel.org, daniel.almeida@collabora.com, tamird@kernel.org,
 work@onurozkan.dev, jgg@ziepe.ca, bhelgaas@google.com, kwilczynski@kernel.org,
 dri-devel@lists.freedesktop.org, peter@colberg.org, xinmengs@nvidia.com
In-Reply-To: <73b6cbab5dcbbf1173e7302bb441287d89b694f3.1796642647.git.alkumar@nvidia.com>
References: <cover.1796642647.git.alkumar@nvidia.com>
 <73b6cbab5dcbbf1173e7302bb441287d89b694f3.1796642647.git.alkumar@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 20:27:23 +0000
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
- [Low] gpu: nova-core: MustUnmapGuard::drop() logs misleading warning
  on failed unmap
- [Low] gpu: nova-core: missing Fixes tag for Vmm::unmap_pages()
  VA-aliasing fix
--

commit 7348f8bee9987f3fb770ac570aa8ae684276e53c
Author: Zhi Wang <zhiw@nvidia.com>

> gpu: nova-core: mm: retain BAR1 reservations after unmap failure
>
> Vmm::unmap_pages currently returns a virtual address range to its pool
> even when PTE invalidation or its TLB flush fails. Hardware can still
> use that mapping, so reusing the range can alias a live mapping.
>
> Borrow MappedRange during unmap and release its VA reservation only
> after invalidation succeeds. Disarm its drop guard at that point and
> reject a second unmap of a range whose guard is already disarmed.
>
> Keep BarUserAccess's mapped state until unmap succeeds, and update its
> callers to pass a borrowed range. A failed unmap leaves the VA reserved;
> callers must retain the backing storage while hardware may still access
> it.
>
> Extend the MM self-test to unmap an old range after its virtual address
> has been reused. Require the stale token to fail without invalidating
> the new mapping.
>
> Signed-off-by: Zhi Wang <zhiw@nvidia.com>
> Signed-off-by: Alok Kumar <alkumar@nvidia.com>

[Severity: Low]
This fixes a VA-aliasing bug in Vmm::unmap_pages() and keeps
BarUserAccess's mapped state until unmap succeeds.  Should this include:

  Fixes: 4e4182282d4e ("gpu: nova-core: mm: Add multi-page mapping API to V=
MM")
  Fixes: 159427b21352 ("gpu: nova-core: mm: Add BAR1 user interface")

[ ... ]

> diff --git a/drivers/gpu/nova-core/mm/vmm.rs b/drivers/gpu/nova-core/mm/v=
mm.rs
> index 51b500a272339..49b1e5db14984 100644
> --- a/drivers/gpu/nova-core/mm/vmm.rs
> +++ b/drivers/gpu/nova-core/mm/vmm.rs
> @@ -324,23 +324,25 @@ pub(crate) fn map_pages(
>      }
> =20
>      /// Unmap all pages in a [`MappedRange`] with a single TLB flush.
> -    pub(crate) fn unmap_pages(&mut self, mm: &mut GpuMm<'_>, range: Mapp=
edRange) -> Result {
> -        let result =3D self
> -            .pt_map
> -            .invalidate_ptes(mm, range.vfn_start, range.num_pages);
> +    ///
> +    /// A failed invalidation retains the VA reservation. The caller mus=
t keep
> +    /// the mapped storage alive while hardware may still access it.
> +    pub(crate) fn unmap_pages(&mut self, mm: &mut GpuMm<'_>, range: &Map=
pedRange) -> Result {
> +        if !range._drop_guard.armed.get() {
> +            return Err(EINVAL);
> +        }
> +        self.pt_map
> +            .invalidate_ptes(mm, range.vfn_start, range.num_pages)?;
> =20
>          // TODO: Internal page table pages (PDE, PTE pages) are still ke=
pt around.
>          // This is by design as repeated maps/unmaps will be fast. As a =
future TODO,
>          // we can add a reclaimer here to reclaim if VRAM is short. For =
now, the PT
>          // pages are dropped once the `Vmm` is dropped.
> =20
> -        // Free the VA range regardless of PTE invalidation success, so =
that the VA
> -        // range is recovered even on failure (PTEs may be stale, but th=
at is better
> -        // than leaking both PTEs and VA range).
>          self.free_vfn(range.vfn_start);
> =20
>          // Unmap complete, safe to drop `MappedRange`.
>          range._drop_guard.disarm();
> -        result
> +        Ok(())
>      }
>  }

[Severity: Low]
Should MustUnmapGuard::drop() in drivers/gpu/nova-core/mm/vmm.rs also be
updated to match the new warning in BarUserAccess::drop()?

Returning early on invalidate_ptes() failure now leaves range._drop_guard
armed even though unmap_pages() was called.  When that MappedRange is
dropped, MustUnmapGuard::drop() still logs "MappedRange dropped without
calling unmap_pages()", which is misleading right after a failed
BarUserAccess::release().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796642647.gi=
t.alkumar@nvidia.com?part=3D9
