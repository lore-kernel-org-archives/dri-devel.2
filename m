Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30217606A32D
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 20:35:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MRn5AJh0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9923310EA53;
	Fri,  4 Dec 2026 20:34:56 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 99E0F10E8CA
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 20:34:49 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 63A5340AFC;
 Fri,  4 Dec 2026 20:34:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 961D71F00936;
 Fri,  4 Dec 2026 20:34:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796416489;
 bh=WMJn1RLL8V1/kZEcKQDEQ+Xzx/9rMEnx5fwAFhS2fp8=;
 h=Date:Cc:To:From:Subject:References:In-Reply-To;
 b=MRn5AJh0wy85bA2YuhtW9FDxyZAymQbUGus/p2V2s46FZCgyozgUzEts4M1vU9Xbs
 hV1GbJ/++zLSemB7LGxq+DepHRp+0QwuX1zYiKuJlQ+l2sMCQ5B3m14LpDERL7piW8
 XZFInGHYsZ7gHzYz4rYUygaQJmOWdfWLbbOiIhEpzPDJnIAwU1rMHthZ46taSe0hTM
 +UsuEi9qOYqxtYEfop2uAmq0lPQRz8RUVD2kDaSOgwVuXu6FBqeSwmREFu5hPl4leZ
 qBDaXCB8Z2iUDospmwIeVqD78kLhDeY20qYL6w9dgX9dRkI7k7Cn92iaLFXr/pbJhv
 OXJfdr9RA+0cQ==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 21:34:39 +0100
Message-Id: <DNC8HTLDBCMJ.10K09HGVNY1IZ@kernel.org>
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
To: "Alok Kumar" <alkumar@nvidia.com>
From: "Danilo Krummrich" <dakr@kernel.org>
Subject: Re: [PATCH v6 20/34] gpu: nova-core: vgpu: add VRAM slot pool
References: <cover.1796191007.git.alkumar@nvidia.com>
 <626c495fc37f20e1543cc04ce5daad049e5b7484.1796191007.git.alkumar@nvidia.com>
In-Reply-To: <626c495fc37f20e1543cc04ce5daad049e5b7484.1796191007.git.alkumar@nvidia.com>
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
X-Spam-Status: No, score=-6.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed Dec 2, 2026 at 9:28 AM CET, Alok Kumar wrote:
> +const VRAM_SLOT_MIN_ALIGN: u64 =3D u64::SZ_4K;
> +// `VRAM_SLOT_MIN_ALIGN` is used for alignment.
> +static_assert!(VRAM_SLOT_MIN_ALIGN.is_power_of_two());
> +
> +/// Describes the VRAM layout used by vGPU instances.
> +#[derive(Clone, Copy, PartialEq)]

Please avoid Clone and Copy for this, if we need to make it accessible
VgpuVramSlotPool can provide it via borrow.

> +pub(super) struct VgpuVramLayout {
> +    // Firmware ID of the vGPU type this layout was built for.
> +    type_id: u32,
> +    // Maximum number of slots with this layout.
> +    max_slots: u32,
> +    // Size of the framebuffer for a vGPU instance.
> +    fb_size: u64,
> +    // Size of heap for a vGPU instance.
> +    heap_size: u64,
> +    // Alignment of the framebuffer for vGPU instances.
> +    fb_align: u64,
> +}
> +
> +#[expect(dead_code)]
> +impl VgpuVramLayout {
> +    pub(super) fn new(
> +        type_id: u32,
> +        max_slots: u32,
> +        fb_size: u64,
> +        heap_size: u64,
> +        fb_align: u64,
> +    ) -> Result<Self> {
> +        if max_slots =3D=3D 0 || fb_size =3D=3D 0 || heap_size =3D=3D 0 =
{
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
> +
> +        Ok(Self {
> +            type_id,
> +            max_slots,
> +            fb_size,
> +            heap_size,
> +            fb_align,
> +        })
> +    }
> +
> +    pub(super) fn max_slots(&self) -> u32 {
> +        self.max_slots
> +    }
> +}
> +
> +/// A description of a VRAM slot.
> +///
> +/// All device accesses and mappings of its regions must end before drop=
ping the slot.
> +#[must_use]
> +#[expect(dead_code)]
> +pub(super) struct VgpuVramSlot<'pool> {
> +    /// Framebuffer VRAM region.
> +    pub(super) fbmem: VramRegion<'pool>,
> +    /// Management heap VRAM region.
> +    pub(super) mgmt_heap: VramRegion<'pool>,
> +    /// Index of this slot.
> +    pub(super) index: u32,
> +}
> +
> +/// A pool of VRAM slots, split according to a [`VgpuVramLayout`].
> +#[pin_data]
> +pub(super) struct VgpuVramSlotPool {
> +    #[pin]
> +    backing: VramBlock,
> +    layout: VgpuVramLayout,
> +    fb_region_size: u64,
> +}
> +
> +#[expect(dead_code)]
> +impl VgpuVramSlotPool {
> +    /// Reserve the VRAM for all possible slots of `layout`, and returns=
 a [`VgpuVramSlotPool`] that
> +    /// can provide these slots.
> +    pub(super) fn new(mm: &GpuMm<'_>, layout: VgpuVramLayout) -> Result<=
impl PinInit<Self, Error>> {

Please make this return impl PinInit<Self, Error> without the additional Re=
sult.

> +        let max_slots =3D u64::from(layout.max_slots);
> +        // Keep guest VRAM slots contiguous so each starts at `fb_align`=
;
> +        // interleaving page-aligned heaps could misalign later slots.
> +        let fb_region_size =3D layout.fb_size.checked_mul(max_slots).ok_=
or(EINVAL)?;
> +        let heap_region_size =3D layout.heap_size.checked_mul(max_slots)=
.ok_or(EINVAL)?;
> +        let pool_size =3D fb_region_size.checked_add(heap_region_size).o=
k_or(EINVAL)?;
> +
> +        let backing =3D mm.alloc_vram_range(0..pool_size, cv!(VRAM_SLOT_=
MIN_ALIGN))?;
> +        Ok(try_pin_init!(Self {
> +            backing <- backing,
> +            layout,
> +            fb_region_size,
> +            _: {
> +                if !backing.range().start.is_multiple_of(layout.fb_align=
) {
> +                    Err::<(), Error>(EINVAL)?;
> +                }
> +            },
> +        }))
> +    }
> +
> +    pub(super) fn max_slots(&self) -> u32 {
> +        self.layout.max_slots()
> +    }
> +
> +    /// Returns `true` if `layout` is identical to the layout used by th=
is pool.
> +    pub(super) fn matches_layout(&self, layout: VgpuVramLayout) -> bool =
{
> +        self.layout =3D=3D layout
> +    }
> +
> +    /// Returns the VRAM slot corresponding to `index`, or `EINVAL` if `=
index` is not a valid slot
> +    /// index for the pool's layout.
> +    pub(super) fn slot(&self, index: u32) -> Result<VgpuVramSlot<'_>> {
> +        if index >=3D self.layout.max_slots {
> +            return Err(EINVAL);
> +        }
> +
> +        let fb_size =3D self.layout.fb_size;
> +        let fb_offset =3D fb_size.checked_mul(index.into()).ok_or(EINVAL=
)?;
> +        let fb_end =3D fb_offset.checked_add(fb_size).ok_or(EINVAL)?;
> +
> +        let heap_size =3D self.layout.heap_size;
> +        let heap_slot_offset =3D heap_size.checked_mul(index.into()).ok_=
or(EINVAL)?;
> +        let heap_offset =3D self
> +            .fb_region_size
> +            .checked_add(heap_slot_offset)
> +            .ok_or(EINVAL)?;
> +        let heap_end =3D heap_offset.checked_add(heap_size).ok_or(EINVAL=
)?;
> +
> +        let fbmem =3D self.backing.region(fb_offset..fb_end)?;
> +        let mgmt_heap =3D self.backing.region(heap_offset..heap_end)?;
> +
> +        Ok(VgpuVramSlot {
> +            fbmem,
> +            mgmt_heap,
> +            index,
> +        })
> +    }
> +}

