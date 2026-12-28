Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4333606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 17:04:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dl6mJQvY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2128A10EF5F;
	Mon, 28 Dec 2026 17:04:10 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9571210E76C
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 17:04:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C419060EF2;
 Mon, 28 Dec 2026 17:04:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69BEB1F000D9;
 Mon, 28 Dec 2026 17:04:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798477442;
 bh=4r0HtE7PB2lFB9oFAALJ7fJc9qUm6b8t51lfS0GezXE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Dl6mJQvYI1XdoDd0LCVnDZNKpwRrYbm+eD3WVbs7EUgVj77YIsVeJIMAig/rxMyR2
 +jL0W4ZzueAfbLzbJp9SiMOHgkGv4TA8bPLtD2GAgvDDXJh38jHVPYLHP8R2kFVPK7
 wobGxIHHT4d4pysq59ygBOyc5XrbuVIPn5/q7oA4OGhuSDYu4zV/uK+WIHJ6wdGX4C
 qfS10UxA+NXVxQUdrYH8nBmyktCWDR683vZpp21FQdRtOvRrGA+QE5QLU9xVriow7l
 ACuXeTWKOxwuWVGwkJxgZtD6Bic2GxfatqAnfLmne0B1wpeho6cJKyAImN2skweoQE
 TbB3CIwW7OHnw==
Message-ID: <sashiko-outbox-290646@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/4] drm/fl2000: Add frame streaming
To: "Angel Gabriel Crispin Valdivia" <angelcrispinvaldivia@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261228-fl2000-upstream-v4-3-57ea7be1f93f@gmail.com>
References: <20261228-fl2000-upstream-v4-0-57ea7be1f93f@gmail.com>
 <20261228-fl2000-upstream-v4-3-57ea7be1f93f@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 17:04:01 +0000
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
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] drm/fl2000: out-of-bounds read in fl2000_read_span() when skew
  > offset
- [Medium] drm/fl2000: zero stream->max_segment on non-DMA HCDs in
  fl2000_stream_create()
- [Medium] drm/fl2000: unaligned source reads via fl2000_read_span()
  skew
- [Medium] drm/fl2000: fl2000_stream_data_completion() ignores
  urb->status
- [Medium] drm/fl2000: missing flush_kernel_vmap_range() after buffer
  zeroing
- [Medium] drm/fl2000: unused spare buffers in FL2000_SB_NUM double
  memory and copy work
- [Low] drm/fl2000: order-0 page loop in fl2000_alloc_sb() fragments SG
  and xHCI TRBs
--

commit 104f0d055db32e7384c4edae87e62b4c46922be8
Author: Angel Gabriel Crispin Valdivia <angelcrispinvaldivia@gmail.com>

drm/fl2000: Add frame streaming

This commit adds USB bulk frame streaming for the FL2000 driver, using a
shadow framebuffer, incremental damage replay, and a pool of scatter-gather
URB buffers.

> diff --git a/drivers/gpu/drm/fl2000/fl2000_streaming.c b/drivers/gpu/drm/=
fl2000/fl2000_streaming.c
> new file mode 100644
> index 0000000000000..72e932baaced8
> --- /dev/null
> +++ b/drivers/gpu/drm/fl2000/fl2000_streaming.c
> @@ -0,0 +1,901 @@

[ ... ]

> +#define FL2000_SB_MIN 3
> +#define FL2000_SB_NUM (FL2000_SB_MIN * 2)

[Severity: Medium]
Can the extra buffers in FL2000_SB_NUM ever be used, or do they just double
memory and copy overhead?

fl2000_stream_enable() sets stream->credits to FL2000_SB_MIN, and
fl2000_stream_data_completion() returns the buffer to render_list before
incrementing stream->credits, so at most three buffers can ever be off
render_list at once.  Because buffers rotate through render_list in FIFO
order, all six are still kept up to date, doubling pinned page and vmalloc
usage (about 71 MiB wasted at 4K 24bpp) as well as shadow-to-URB copy work.

[ ... ]

> +	for (int i =3D 0; i < nr_pages; i++) {
> +		sb->pages[i] =3D alloc_page(GFP_KERNEL);
> +		if (!sb->pages[i])
> +			goto error;
> +	}
> +
> +	ret =3D sg_alloc_table_from_pages_segment(&sb->sgt, sb->pages, nr_pages=
, 0, size,
> +						stream->max_segment, GFP_KERNEL);

[Severity: Low]
Could fl2000_alloc_sb() try higher-order allocations with fallback instead =
of
only order-0 pages?

On fragmented memory without IOMMU coalescing, individual 4 KiB pages yield
up to 1,519 (1080p) or 6,075 (4K) scatterlist entries per URB, which
xhci_queue_bulk_tx() must enqueue and expand the transfer ring for using
GFP_ATOMIC under xhci->lock with interrupts disabled.  It can also trip the
sb->sgt.orig_nents > sg_tablesize check below unnecessarily on controllers
with a bounded sg_tablesize.

[ ... ]

> +	INIT_LIST_HEAD(&sb->list);
> +	memset(sb->vaddr, 0, nr_pages << PAGE_SHIFT);

[Severity: Medium]
Is flush_kernel_vmap_range() missing after zeroing sb->vaddr here and in
fl2000_stream_mode_set()?

Right after fl2000_stream_enable(), stream->newest_sb is NULL.  If
fl2000_stream_build() fails mutex_trylock(&stream->shadow_lock) during an
active plane update, it returns written =3D false and fl2000_stream_work()
skips flush_kernel_vmap_range().  On aliasing-cache architectures, USB DMA
can then transmit uninitialized pages or stale previous-mode pixels from RAM
instead of the zero-fill.

[ ... ]

> +static void fl2000_stream_data_completion(struct urb *urb)
> +{
> +	struct fl2000_stream_buf *cur_sb =3D urb->context;
> +	struct fl2000_stream *stream =3D cur_sb->stream;
> +
> +	scoped_guard(spinlock_irqsave, &stream->list_lock)
> +		list_move_tail(&cur_sb->list, &stream->render_list);
> +
> +	atomic_inc(&stream->frames);
> +
> +	/* Return the credit and kick the transmit work */
> +	atomic_inc(&stream->credits);
> +	wake_up(&stream->credits_wq);
> +
> +	fl2000_urb_status(urb->dev, urb->status);
> +
> +	usb_free_urb(urb);
> +}

[Severity: Medium]
Should fl2000_stream_data_completion() check the return value of
fl2000_urb_status() before returning a credit and counting the frame?

If bulk OUT endpoint 1 halts (-EPIPE), nothing calls usb_clear_halt(), so
every URB completes immediately with -EPIPE and replenishes stream->credits,
driving fl2000_stream_work() into a tight loop of URB allocations and
multi-megabyte DMA mappings.  Unconditionally incrementing stream->frames
also counts failed and unlinked URBs as sent frames in
fl2000_stream_report().

[ ... ]

> +static void fl2000_xrgb8888_to_rgb888_line(u8 *frame, size_t line, const=
 __le32 *sbuf,
> +					   u32 x_start, u32 x_end)
> +{
> +	size_t xx =3D line + (size_t)x_start * 3;
> +
> +	for (unsigned int x =3D x_start; x < x_end; x++) {
> +		u32 pix =3D le32_to_cpu(*sbuf++);
> +
> +		frame[xx++ ^ 4] =3D (pix & 0x000000FF) >> 0;
> +		frame[xx++ ^ 4] =3D (pix & 0x0000FF00) >> 8;
> +		frame[xx++ ^ 4] =3D (pix & 0x00FF0000) >> 16;
> +	}
> +}
> +
> +static void fl2000_rgb565_to_frame_line(u16 *frame, size_t line, const u=
16 *sbuf, u32 x_start,
> +					u32 x_end)
> +{
> +	for (unsigned int x =3D x_start; x < x_end; x++)
> +		frame[(line + x) ^ 2] =3D *sbuf++;
> +}

[Severity: Medium]
Can *sbuf++ here perform unaligned 32-bit or 16-bit loads?

When fl2000_read_span() takes the write-combining path, it returns
stream->line_buf + skew where skew =3D (addr + offset) & 15.  DRM core acce=
pts
byte-aligned linear pitches[0] and offsets[0] from userspace, so sbuf can be
misaligned, triggering hardware alignment faults on strict-alignment
architectures or UBSAN warnings.  Using get_unaligned_le32() /
get_unaligned() (or rejecting unaligned pitches and offsets) would avoid
this.

[ ... ]

> +	addr =3D src.is_iomem ? (__force uintptr_t)src.vaddr_iomem : (uintptr_t=
)src.vaddr;
> +	skew =3D (addr + offset) & 15;
> +	if (skew > offset)
> +		skew =3D 0;
> +
> +	iosys_map_incr(&src, offset - skew);
> +	drm_memcpy_from_wc(&dst, &src, ALIGN(len + skew, 16));
> +
> +	return stream->line_buf + skew;

[Severity: High]
Can this read past the end of the source mapping when skew > offset?

drm_gem_fb_vmap() advances the iosys_map by userspace fb->offsets[0], so
addr is not guaranteed to be 16-byte aligned.  For example, on a 4096-byte
imported XRGB8888 dma-buf with offsets[0] =3D 4, width =3D 1023, height =3D=
 1, and
pitch =3D 4092, row 0 has offset =3D 0 and skew =3D 4 > offset, which reset=
s skew
to 0 while ALIGN(len + skew, 16) still reads 4096 bytes from base + 4,
faulting 4 bytes past the end of the vmap into the guard page.

Since src is already unaligned when skew > offset, falling back to
iosys_map_memcpy_from() there avoids the out-of-bounds read.

[ ... ]

> +	if (!usb_dev->bus->sg_tablesize || !usb_dev->bus->sysdev) {
> +		dev_err(&usb_dev->dev, "The USB host controller does not support scatt=
er-gather\n");
> +		return ERR_PTR(-EOPNOTSUPP);
> +	}
> +
> +	stream =3D kzalloc_obj(*stream);
> +	if (!stream)
> +		return ERR_PTR(-ENOMEM);
> +
> +	stream->max_segment =3D min_t(size_t, UINT_MAX,
> +				    min_t(size_t, dma_get_max_seg_size(usb_dev->bus->sysdev),
> +					  dma_max_mapping_size(usb_dev->bus->sysdev)));

[Severity: Medium]
Can dma_max_mapping_size() return 0 here and leave stream->max_segment as 0?

dma_max_mapping_size() returns 0 whenever dev->dma_mask is NULL, which is
the case for scatter-gather-capable virtual HCDs like vhci_hcd and
dummy_hcd.  fl2000_alloc_sb() then passes max_segment =3D 0 to
sg_alloc_table_from_pages_segment(), hitting WARN_ON(max_segment < PAGE_SIZ=
E)
in sg_alloc_append_table_from_pages() and failing every modeset with
-ENOMEM.  Treating a 0 return from dma_max_mapping_size() as UINT_MAX, as
drm_prime_pages_to_sg() does, avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-fl2000-ups=
tream-v4-0-57ea7be1f93f@gmail.com?part=3D3
