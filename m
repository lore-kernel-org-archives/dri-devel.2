Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA671606A332
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 18:52:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SC7N3Mt5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2AF031130E3;
	Fri,  4 Dec 2026 18:52:46 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9232D10EC1D
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 18:52:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 654D860E55;
 Fri,  4 Dec 2026 18:52:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55C131F0093B;
 Fri,  4 Dec 2026 18:52:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796410358;
 bh=v1bS9kU61lFJ29SL8AM14RvvBpSbmR6zew1MgviZKFA=;
 h=Date:From:Subject:Cc:To:References:In-Reply-To;
 b=SC7N3Mt5Q6BQx2+n0eHY0ey6xdhcATJNUz7jlzO+VBi1PwybWsj81tYyR39dbu8kp
 27ESjSvrnbocyrr/YhuIHw9Umfwh3DUva9dT19tkDG7I7se8l1ItrY006RzJYhfMFx
 m1bmwjnuqY3BvOLDfyWtiYLXqM81z/E+yYBO6h/fbpbnk+gfQ4J3QhybXzxTkeAap/
 OkkbBOMZvxU9AK3dxRqppsXSt7i7Qn3IPzrRnCP5rfA6sd1uY0hMfk14bkeWruyH6z
 tMQnQX5s9DYgvGv05su//iMDiKp1I+U9MSP1zqnBVII3ra35uH5/zwkus4AMUs/MA9
 TIB23q9SVzT0g==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 19:52:27 +0100
Message-Id: <DNC6BKZKYHKY.HEJ7TQHDOU0P@kernel.org>
From: "Danilo Krummrich" <dakr@kernel.org>
Subject: Re: [PATCH v6 11/34] gpu: nova-core: mm: add VramBlock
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
References: <cover.1796191007.git.alkumar@nvidia.com>
 <b7047e87a40b293572517c26bac148013f28a537.1796191007.git.alkumar@nvidia.com>
In-Reply-To: <b7047e87a40b293572517c26bac148013f28a537.1796191007.git.alkumar@nvidia.com>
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
> +/// A physically contiguous VRAM allocation.
> +///
> +/// # Invariants
> +///
> +/// `range.start <=3D range.end`.
> +#[pin_data]
> +pub(crate) struct VramBlock {
> +    #[pin]
> +    _blocks: AllocatedBlocks,
> +    range: Range<u64>,
> +}
> +
> +impl VramBlock {
> +    /// Returns the range covered by this VRAM block.
> +    pub(crate) const fn range(&self) -> &Range<u64> {
> +        &self.range
> +    }
> +}
> +
> +impl GpuMm<'_> {
> +    /// Allocates an exact byte range relative to the buddy allocator's =
base.
> +    pub(crate) fn alloc_vram_range(

I think this should be VramBlock::new() and then GpuMm can call VramBlock::=
new()
in its alloc_vram_range() in its own module.

	impl VramBlock {
	    pub(crate) fn new(
	        buddy: &GpuBuddy,
	        range: Range<u64>,
	        align: Alignment,
	    ) -> impl PinInit<Self, Error> {
	    }
	}
=09
> +        &self,
> +        range: Range<u64>,
> +        align: Alignment,
> +    ) -> Result<impl PinInit<VramBlock, Error>> {

Please avoid Result<impl PinInit<_, Error>>, this can just be
impl PinInit<_, Error>.

> +        const PAGE_SIZE_ALIGN: Alignment =3D Alignment::new::<PAGE_SIZE>=
();
> +
> +        let align =3D if align > PAGE_SIZE_ALIGN {
> +            align
> +        } else {
> +            PAGE_SIZE_ALIGN
> +        };
> +        let size =3D range.end.checked_sub(range.start).ok_or(EINVAL)?;
> +        let buddy =3D self.buddy();
> +        let base =3D buddy.base_offset();
> +        let start =3D base.checked_add(range.start).ok_or(EOVERFLOW)?;
> +        let end =3D base.checked_add(range.end).ok_or(EOVERFLOW)?;
> +        if !start.is_multiple_of(u64::from_safe_cast(align.as_usize())) =
{
> +            return Err(EINVAL);
> +        }
> +
> +        let blocks =3D buddy.alloc_blocks(
> +            GpuBuddyAllocMode::Range(range),
> +            size,
> +            align,
> +            GpuBuddyAllocFlags::default(),
> +        );

You should be able to move the fallible calls above into the initializer.

> +        Ok(try_pin_init!(VramBlock {
> +            _blocks <- blocks,
> +            // INVARIANT: `range.start <=3D range.end` was checked above=
.
> +            range: start..end,
> +        }))
> +    }
> +}

