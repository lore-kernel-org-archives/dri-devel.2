Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72469606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 03:53:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VFEqG1Jc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D41DA10E251;
	Mon,  7 Dec 2026 03:53:43 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8867410E251
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 03:53:37 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3BCCF43AEF;
 Mon,  7 Dec 2026 03:53:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D65B1F0093B;
 Mon,  7 Dec 2026 03:53:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796615617;
 bh=r/J7lc4Jz7u2XO7dPNsczjWviBXRcizjbkfcdFB0bsk=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=VFEqG1JcSGXXtI+F/brVyjyvm3G3Xfy7U70vNPSBa3WiXqpzxu5zigDwoYjzSs7B4
 CwbW9Xyf5cUe/QiJmqt+IGiDN4tt6Bi46C8ILazxNnfdODlemXKK0H8z5u74KtMBHq
 H9yP9Jzj8UrqFJfBWpsNdAGmpPrSxmwR08R92FA7OMDuc/tmvQClN1zGVqytZoMiEP
 WNyNrxdn6VEwL+8Dr5YjJZnqUnGKBW23eZTiapmopFoZKzs4jvUO/Ca2Kpwl7TXwpy
 qnZiofakjcIVP1Kz0iMXrnmexCfG+XsIeiLWrmN0IgpQv09eqJGl7hD+euD00b6H1U
 Cyspl+XY3Y7aA==
Message-ID: <sashiko-outbox-253245@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/4] drm/fl2000: Add frame streaming
To: "Angel Gabriel Crispin Valdivia" <angelcrispinvaldivia@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261206-fl2000-upstream-v3-3-b5988e9788c7@gmail.com>
References: <20261206-fl2000-upstream-v3-0-b5988e9788c7@gmail.com>
 <20261206-fl2000-upstream-v3-3-b5988e9788c7@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 03:53:36 +0000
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

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [High] drm/fl2000: unchecked sg_tablesize on SG URB submit in
  fl2000_stream_work()
- [Medium] drm/fl2000: host-endian XRGB8888 read in
  fl2000_xrgb8888_to_rgb888_line()
- [Medium] drm/fl2000: unbounded SG coalescing in fl2000_alloc_sb()
  exceeds DMA limits
- [Medium] drm/fl2000: redundant full-frame damage replay in
  fl2000_stream_build()
- [Medium] drm/fl2000: unaligned source offset defeats
  drm_memcpy_from_wc()
- [Medium] drm/fl2000: high-order kzalloc_objs() for sb->pages in
  fl2000_alloc_sb()
- [Medium] drm/fl2000: fl2000_stream_mode_set() leaves stale shadow and
  newest_sb
- [Low] drm/fl2000: cast drops __iomem qualifier without __force in
  fl2000_read_span()
- [Low] drm/fl2000: unconditional flush_kernel_vmap_range() on idle
  resends
--

commit 1ace18f883a080035546cb5a08c2f6d6cb0c5a4a
Author: Angel Gabriel Crispin Valdivia <angelcrispinvaldivia@gmail.com>

drm/fl2000: Add frame streaming

This commit implements bulk USB frame streaming for the FL2000 driver using=
 a
shadow framebuffer, damage-rectangle replay, write-combining scanline reads,
and a pool of scatter-gather URB buffers.

> diff --git a/drivers/gpu/drm/fl2000/fl2000_streaming.c b/drivers/gpu/drm/=
fl2000/fl2000_streaming.c
> new file mode 100644
> index 0000000000000..cb182b70bbb0a
> --- /dev/null
> +++ b/drivers/gpu/drm/fl2000/fl2000_streaming.c

[ ... ]

> +static struct fl2000_stream_buf *fl2000_alloc_sb(struct fl2000_stream *s=
tream, unsigned int size)
> +{
> +	int ret;
> +	struct fl2000_stream_buf *sb;
> +	unsigned int nr_pages =3D PAGE_ALIGN(size) >> PAGE_SHIFT;
> +
> +	sb =3D kzalloc_obj(*sb);
> +	if (!sb)
> +		return NULL;
> +
> +	sb->stream =3D stream;
> +
> +	sb->pages =3D kzalloc_objs(*sb->pages, nr_pages);

[Severity: Medium]
Should sb->pages use kvzalloc_objs() and kvfree() instead of kzalloc_objs()?

At valid high-resolution modes such as 3840x2160 at 24bpp, nr_pages is 6075
(around 48 KiB, order 4, above PAGE_ALLOC_COSTLY_ORDER), and six buffers are
allocated per mode set.  Under memory fragmentation, physically contiguous
allocations of that size can stall in direct reclaim or fail with -ENOMEM e=
ven
when non-contiguous memory is available.

[ ... ]

> +	ret =3D sg_alloc_table_from_pages(&sb->sgt, sb->pages, nr_pages, 0, siz=
e, GFP_KERNEL);

[Severity: Medium]
Can sg_alloc_table_from_pages() coalesce contiguous pages into segments lar=
ger
than the HCD's DMA limits?

sg_alloc_table_from_pages() passes UINT_MAX as the maximum segment size.  W=
hen
contiguous runs exceed 256 KiB on SWIOTLB systems, dma_map_sg() fails with
-EAGAIN, exhausting FL2000_SUBMIT_ATTEMPTS and aborting streaming.  On HCDs
that keep the default 64 KiB max segment size (such as EHCI and xhci-plat),
segments larger than 64 KiB also trigger CONFIG_DMA_API_DEBUG errors.

Using sg_alloc_table_from_pages_segment() capped by dma_get_max_seg_size() =
and
dma_max_mapping_size() of stream->usb_dev->bus->sysdev avoids exceeding tho=
se
limits.

[ ... ]

> +	if (sb->seq !=3D stream->shadow_seq) {
> +		u32 behind =3D stream->shadow_seq - sb->seq;
> +
> +		if (!sb->seq || behind >=3D FL2000_DAMAGE_LOG) {
> +			memcpy(sb->vaddr, stream->shadow, stream->buf_size);
> +		} else {
> +			/*
> +			 * Replay the rectangles one by one rather than their
> +			 * bounding box: damage in two opposite corners would
> +			 * otherwise cost a full-frame copy.
> +			 */
> +			for (u32 seq =3D sb->seq + 1; seq !=3D stream->shadow_seq + 1; seq++)
> +				fl2000_copy_rect(stream, sb->vaddr,
> +						 &stream->damage_log[seq % FL2000_DAMAGE_LOG]);
> +		}

[Severity: Medium]
Can this replay loop copy the full shadow frame repeatedly during continuous
full-screen updates?

fl2000_stream_data_completion() returns buffers to the tail of render_list,
rotating FIFO across all six buffers.  During video playback or scrolling,
each buffer arrives 6 to 15 generations behind shadow_seq, so this loop cal=
ls
fl2000_copy_rect() 6 to 15 times in a row under shadow_lock, copying the wh=
ole
frame on every iteration.

Falling back to a single memcpy() once the cumulative damage area reaches t=
he
frame size (and reusing the most recently completed buffer via list_move())
would avoid this copy amplification.

[ ... ]

> +		/*
> +		 * The frame was written through the vmap of the pages the URB sends: =
where
> +		 * caches can alias, DMA mapping the pages does not see those writes.
> +		 */
> +		flush_kernel_vmap_range(cur_sb->vaddr, stream->buf_size);

[Severity: Low]
Does flush_kernel_vmap_range() need to run when fl2000_stream_build() did n=
ot
write to cur_sb?

On an idle screen, every resent frame flushes the entire multi-megabyte vmap
range even though nothing changed.  On architectures with aliasing caches
(such as ARM32 VIVT/VIPT-aliasing or MIPS r4k SMP, where this broadcasts IP=
Is
to flush L1 dcache on all CPUs), that wastes CPU cycles and power on every
resend.  Tracking whether fl2000_stream_build() modified cur_sb avoids the
unnecessary flushes.

> +
> +		/* Endpoint 1 bulk out, the data is in the scatterlist */
> +		usb_fill_bulk_urb(data_urb, usb_dev, usb_sndbulkpipe(usb_dev, 1), NULL,
> +				  (int)stream->buf_size, fl2000_stream_data_completion, cur_sb);
> +		data_urb->interval =3D 0;
> +		data_urb->sg =3D cur_sb->sgt.sgl;
> +		data_urb->num_sgs =3D cur_sb->sgt.nents;

[Severity: High]
Is usb_dev->bus->sg_tablesize checked before submitting scatter-gather URBs
with a NULL transfer_buffer?

fl2000_probe() accepts all USB 2.0 High-Speed controllers, and the USB core
does not reject URBs when urb->num_sgs exceeds sg_tablesize.  On non-SG HCDs
such as dwc2 (sg_tablesize =3D=3D 0), _dwc2_hcd_urb_enqueue() ignores urb->=
sg and
uses urb->transfer_buffer (NULL, causing a NULL pointer dereference in PIO
mode) or urb->transfer_dma (0, reading from physical address 0).  On HCDs w=
ith
localmem_pool, hcd_alloc_coherent() triggers WARN_ON_ONCE(1) and returns
-EFAULT.  On SG-capable HCDs with a finite sg_tablesize, cur_sb->sgt.nents =
can
also exceed the controller limit.

fl2000_stream_create() should reject unsupported HCDs or provide a non-SG
fallback, and fl2000_alloc_sb() should ensure sgt.nents does not exceed
usb_dev->bus->sg_tablesize.

[ ... ]

> +static void fl2000_xrgb8888_to_rgb888_line(u8 *frame, size_t line, const=
 u32 *sbuf, u32 x_start,
> +					   u32 x_end)
> +{
> +	size_t xx =3D line + (size_t)x_start * 3;
> +
> +	for (unsigned int x =3D x_start; x < x_end; x++) {
> +		u32 pix =3D *sbuf++;
> +
> +		frame[xx++ ^ 4] =3D (pix & 0x000000FF) >> 0;
> +		frame[xx++ ^ 4] =3D (pix & 0x0000FF00) >> 8;
> +		frame[xx++ ^ 4] =3D (pix & 0x00FF0000) >> 16;
> +	}
> +}

[Severity: Medium]
Does reading *sbuf++ as a native u32 corrupt colors on big-endian hosts?

DRM_FORMAT_XRGB8888 pixels are stored in little-endian byte order in memory,
and Kconfig allows building this driver on big-endian architectures.  Witho=
ut
le32_to_cpup(), a big-endian CPU outputs X, R, G instead of B, G, R and dro=
ps
the blue channel.

[ ... ]

> +	iosys_map_incr(&src, offset);
> +	addr =3D src.is_iomem ? (uintptr_t)src.vaddr_iomem : (uintptr_t)src.vad=
dr;

[Severity: Low]
Does casting src.vaddr_iomem to uintptr_t without __force trigger a sparse
address-space warning?  Using (__force uintptr_t)src.vaddr_iomem keeps spar=
se
clean.

[ ... ]

> +	x1 =3D rect.x1 & ~(line_px - 1);
> +	if (x1 < src->x1)
> +		x1 =3D rect.x1;
> +	x2 =3D min_t(int, ALIGN(rect.x2, line_px), src->x2);

[Severity: Medium]
Can an unaligned src->x1 or linear framebuffer pitch defeat
drm_memcpy_from_wc() here?

When src->x1 is not a multiple of line_px (for example an extended desktop
with a 1366-pixel panel to the left), reverting x1 to rect.x1 leaves the
source byte offset unaligned to 16 bytes on every scanline.  Similarly, a
linear framebuffer pitch not divisible by 16 (such as 1366 * 4 =3D 5464 byt=
es)
misaligns every odd scanline.  Because fl2000_read_span() never rounds the
source offset down to 16 bytes, __drm_memcpy_from_wc() falls back to plain
memcpy() on those scanlines, losing the ~5x-10x streaming-load speedup.

Rounding offset down to 16 bytes in fl2000_read_span() (with 16 extra bytes=
 in
line_buf) keeps drm_memcpy_from_wc() aligned for all scanlines.

[ ... ]

> +	} else if (width !=3D stream->width || height !=3D stream->height ||
> +		   bytes_pix !=3D stream->bytes_pix) {
> +		/*
> +		 * The buffers stay, but the damage logged so far was recorded under t=
he old
> +		 * geometry: put every buffer out of its reach, onto the full-copy pat=
h.
> +		 */
> +		stream->shadow_seq +=3D FL2000_DAMAGE_LOG;
> +	}

[Severity: Medium]
Can this same-size mode-change branch stream stale pixels from the previous
mode?

Unlike the reallocation path above, this branch leaves stream->shadow,
stream->newest_sb, and the retained render_list buffers populated with
old-mode pixels.  If shadow_lock is contended on the first
fl2000_stream_build() after fl2000_stream_enable(), the trylock fallback
transmits old-mode pixels from newest_sb or cur_sb.  If the initial plane
update is skipped (for example when the plane is clipped offscreen), the
unzeroed shadow itself is streamed out.

Zeroing stream->shadow and the retained buffers, and clearing newest_sb and
each buffer's seq, would match the reallocation path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-fl2000-ups=
tream-v3-0-b5988e9788c7@gmail.com?part=3D3
