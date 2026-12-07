Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC41E606A32D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 22:42:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mCt2zaZz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4A72710E6A9;
	Mon,  7 Dec 2026 22:42:17 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EC71210F6E3
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 22:42:10 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B7AA242480;
 Mon,  7 Dec 2026 22:42:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B6591F0093B;
 Mon,  7 Dec 2026 22:42:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796683330;
 bh=RkU3rPOYp5rraPw0NiAShJw4rHLokzF05l8yg7ntLSo=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=mCt2zaZz7+hDYchM4gYP1F74gsxjrOyv8sFCCZIScNN8ZywRP1/O/ItP67/V+2GTL
 1lXSgq4qSGChnyKm5EIumdETFOBZegVThR2DTAy7eCut5+tY0ty/Yd0mcAZLAeOAcp
 XuQyzr33Enx6pL3q7cna/UqLkLT6RfqjSFOxULU4VqNTed58ue2vB+ac2ooyaSnBo6
 9C2OVxaoxA3xzi9cn3zKAZSxJGFcH/yIVHawCax5/kgIlPL46wBU+LvQH1x94v4gZp
 MH9ecs4XIwESMwgFJj3dY1WQUruP8vpI0F9HZf/T73/IWGevDyY3MozlKpdj5QFDVO
 +K2FR6vVoICZw==
Message-ID: <sashiko-outbox-255321@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 20/34] gpu: nova-core: vgpu: add VRAM slot pool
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
In-Reply-To: <56c2e7ca611d327f0bca17927da5218c30d5face.1796642647.git.alkumar@nvidia.com>
References: <cover.1796642647.git.alkumar@nvidia.com>
 <56c2e7ca611d327f0bca17927da5218c30d5face.1796642647.git.alkumar@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 22:42:07 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] gpu: nova-core: VgpuVramSlotPool::new() collides with Simple
  PT allocations
- [Low] gpu: nova-core: VgpuVramLayout::new() masks invalid fb_align
  below 4 KiB
--

commit f4239fba206a63606c2506daa0891c83bb2d3752
Author: Alok Kumar <alkumar@nvidia.com>

gpu: nova-core: vgpu: add VRAM slot pool

This commit adds VgpuVramLayout, VgpuVramSlot, and VgpuVramSlotPool to
reserve a single contiguous VRAM range for all slots of a vGPU layout and
provide borrowed framebuffer and management-heap regions for each slot.

> diff --git a/drivers/gpu/nova-core/vgpu/vram.rs b/drivers/gpu/nova-core/v=
gpu/vram.rs
> new file mode 100644
> index 0000000000000..c5f0c25c2e7c3
> --- /dev/null
> +++ b/drivers/gpu/nova-core/vgpu/vram.rs

[ ... ]

> +impl VgpuVramLayout {
> +    pub(super) fn new(
> +        type_id: u32,
> +        max_slots: u32,
> +        fb_size: u64,
> +        heap_size: u64,
> +        fb_align: u64,
> +    ) -> Result<Self> {
> +        if max_slots =3D=3D 0 || fb_size =3D=3D 0 || heap_size =3D=3D 0 {
> +            return Err(EINVAL);
> +        }
> +
> +        let fb_align =3D core::cmp::max(fb_align, VRAM_SLOT_MIN_ALIGN);
> +
> +        if !fb_align.is_power_of_two()
> +            || !fb_size.is_multiple_of(fb_align)
> +            || !heap_size.is_multiple_of(VRAM_SLOT_MIN_ALIGN)
> +        {
> +            return Err(EINVAL);
> +        }

[Severity: Low]
Does clamping fb_align up to VRAM_SLOT_MIN_ALIGN before checking
is_power_of_two() mask invalid alignments below 4 KiB?

A non-zero, non-power-of-two value such as 3072 is promoted to 4096 and
accepted instead of returning EINVAL, even though 4096 is not a multiple
of the requested alignment and invalid values above 4 KiB are rejected.

Checking fb_align !=3D 0 && !fb_align.is_power_of_two() before max() would
reject malformed values while still treating 0 as the default minimum.

[ ... ]

> +impl VgpuVramSlotPool {
> +    /// Reserve the VRAM for all possible slots of `layout`, and returns=
 a [`VgpuVramSlotPool`] that
> +    /// can provide these slots.
> +    pub(super) fn new(mm: &GpuMm<'_>, layout: VgpuVramLayout) -> impl Pi=
nInit<Self, Error> {
> +        let max_slots =3D u64::from(layout.max_slots);
> +        // Keep guest VRAM slots contiguous so each starts at `fb_align`;
> +        // interleaving page-aligned heaps could misalign later slots.
> +        let sizes =3D layout
> +            .fb_size
> +            .checked_mul(max_slots)
> +            .zip(layout.heap_size.checked_mul(max_slots))
> +            .and_then(|(fb, heap)| fb.checked_add(heap).map(|total| (fb,=
 total)));
> +
> +        // Retain the allocator without borrowing `mm` or reserving VRAM=
. Overflow uses an empty
> +        // placeholder; the initializer reports the error before attempt=
ing the allocation.
> +        let pool_size =3D sizes.map_or(0, |(_, total)| total);
> +        let backing =3D mm.alloc_vram_range(0..pool_size, cv!(VRAM_SLOT_=
MIN_ALIGN));

[Severity: Medium]
Can reserving 0..pool_size here fail permanently with ENOSPC when
switching to a larger vGPU layout?

When the first pool reserves 0..pool_size1, splitting the lowest buddy
root block leaves a low-order free right-buddy block immediately at
pool_size1.  Subsequent BAR1 page-table allocations in
PtMapInner::alloc_and_zero_page() use GpuBuddyAllocMode::Simple.

In drivers/gpu/buddy.c:alloc_from_freetree(), non-top-down allocations
stop at the lowest non-empty free_tree order rather than picking the
highest-offset block across all orders, so the 4 KiB page-table page
lands right above pool_size1 instead of at the top of VRAM.

Because Vmm::unmap_pages() keeps page-table pages pinned in
Vmm::page_table_allocs until GPU teardown, dropping the smaller pool and
reserving 0..pool_size2 for a larger layout hits that pinned page and
fails with ENOSPC even when most of VRAM is free.

Using GpuBuddyAllocMode::TopDown for page-table allocations (or isolating
the vGPU pool range from Simple allocations) would avoid this collision.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796642647.gi=
t.alkumar@nvidia.com?part=3D20
