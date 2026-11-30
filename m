Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21E97606A320
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 16:18:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NT85cHzc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 75EE410E14B;
	Mon, 30 Nov 2026 16:18:04 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ED12910E14B
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 16:17:57 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0465C621FD;
 Mon, 30 Nov 2026 16:17:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B0651F000C1;
 Mon, 30 Nov 2026 16:17:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796055476;
 bh=IBpVjzf3Hv+smESx7rkafF4tfqOoMiyqFqAxn7ErWuY=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=NT85cHzcz15b8U4y7Ao0L+FPd1HzADIbjCI3x+Uk/oG6SXf47Y7Ltzcd854VOq1NS
 hYBKSuvTacClQKIG+J3zrgHXTVefnvILsSTAW2JOcsDOfU7a7Oc733ey0zHd/GT7WF
 1rnc9pfKcG1WnrAvTSG9NYJ06H9mvhKGW72k8JLW58ij2s8kFzBz3V1YQzGm3NBjTQ
 vt5YUWio/bG50pX0Tt06MNxdhQnrMm7bu+Wp9+wrZEdMVQErTwXBBam5PxWgr6ENug
 ksV9t3MmM34idE378jCTWt3DCzqiuCKCIi/sHwkkpnl6l4H85ZlEkW65PyUpRzF4ok
 Npj5xZhYMo1LQ==
Message-ID: <sashiko-outbox-241563@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8] drm/tiny: trigger5: Add MCT Trigger 5 USB display
 driver
To: "Ho Jie Feng" <hjf3108@gmail.com>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261130155824.959124-1-hjf3108@gmail.com>
References: <20261130155824.959124-1-hjf3108@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 16:17:55 +0000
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] drm/tiny: trigger5: broken USB reset lifecycle in
  trigger5_reset()
- [Medium] drm/tiny: trigger5: redundant divisions in
  trigger5_calculate_pll()
- [Medium] drm/tiny: trigger5: bulk stream desync on mid-frame
  trigger5_submit_urb() error
- [Medium] drm/tiny: trigger5: merged damage clips in
  trigger5_plane_atomic_update()
--

commit be1c2efedf7e6e195ef345bbfde257d8e6d37b95
Author: Ho Jie Feng <hjf3108@gmail.com>

drm/tiny: trigger5: Add MCT Trigger 5 USB display driver

This commit adds a DRM driver for MCT Trigger 5 USB 3 to HDMI/VGA display
adapters, implementing modesetting, EDID retrieval, connector detection,
and bulk URB framebuffer updates.

> diff --git a/drivers/gpu/drm/tiny/trigger5.c b/drivers/gpu/drm/tiny/trigg=
er5.c
> new file mode 100644
> index 0000000000000..36e03407483a2
> --- /dev/null
> +++ b/drivers/gpu/drm/tiny/trigger5.c

[ ... ]

> +static u64 trigger5_calculate_pll(struct trigger5_pll *pll, int clock)
> +{
> +	u64 ref_clock =3D 10000000;
> +	u64 target_clock =3D (u64)clock * 1000;
> +	u64 calculated_clock, calculated_err, best_err =3D U64_MAX;
> +	int prediv_div2, prediv, mul1, mul2, div1, div2;
> +
> +	/* Use values found in the capture */
> +	for (prediv_div2 =3D 0x02; prediv_div2 <=3D 0x100; prediv_div2 <<=3D 1)=
 {
> +		for (mul1 =3D 1; mul1 <=3D 0x32; mul1++) {
> +			for (mul2 =3D mul1; mul2 <=3D 0x32; mul2++) {
> +				for (div1 =3D 1; div1 <=3D 0x32; div1++) {
> +					if (!best_err)
> +						break;
> +					calculated_clock =3D
> +						div_u64(ref_clock * mul1 * mul2,
> +							prediv_div2 * div1);
> +					calculated_err =3D
> +						abs_diff(calculated_clock,
> +							 target_clock);
> +					if (prediv_div2 <=3D 0x10) {
> +						div2 =3D prediv_div2;
> +						prediv =3D 1;
> +					} else {
> +						div2 =3D 0x10;
> +						prediv =3D prediv_div2 >> 4;
> +					}
> +					if (calculated_err < best_err) {
> +						best_err =3D
> +							calculated_err;
> +						pll->mul1 =3D mul1;
> +						pll->mul2 =3D mul2;
> +						pll->div1 =3D div1;
> +						pll->div2 =3D div2;
> +						pll->prediv =3D prediv;
> +					}
> +				}
> +			}
> +		}
> +	}
> +	return best_err;
> +}

[Severity: Medium]
Should the !best_err check return 0 instead of breaking only out of the
innermost div1 loop, and can the div1 loop stop once calculated_clock <=3D
target_clock?

Because calculated_clock decreases monotonically as div1 grows, larger
div1 values only increase calculated_err once calculated_clock falls to or
below target_clock.  Without breaking there (or computing the closest div1
directly), any mode clock that cannot be synthesized with zero error, such
as 640x480@60Hz at 25175 kHz, runs all 510,000 div_u64() calls for every
mode validated in trigger5_crtc_mode_valid().

> +
> +static void trigger5_reset(struct trigger5_device *trigger5, int err)
> +{
> +	if (!atomic_xchg(&trigger5->needs_reset, 1))
> +		usb_queue_reset_device(trigger5->intf);
> +
> +	drm_err(&trigger5->drm, "USB transfer failed: %d, resetting adapter\n",
> +		err);
> +}
> +
> +static void trigger5_urb_complete(struct urb *urb)
> +{
> +	struct trigger5_transfer *transfer =3D urb->context;
> +	struct trigger5_device *trigger5 =3D transfer->trigger5;
> +
> +	switch (urb->status) {
> +	case -ENOENT:
> +	case -ECONNRESET:
> +	case -ESHUTDOWN:
> +		break;
> +	case 0:
> +		if (urb->actual_length =3D=3D urb->transfer_buffer_length)
> +			break;
> +		fallthrough;
> +	default:
> +		trigger5_reset(trigger5, urb->status);
> +		break;
> +	}
> +
> +	complete(&transfer->done);
> +}
> +
> +static struct trigger5_transfer *
> +trigger5_get_next_urb(struct trigger5_device *trigger5)
> +{
> +	struct trigger5_transfer *transfer =3D
> +		&trigger5->transfers[trigger5->next_transfer];
> +
> +	if (atomic_read(&trigger5->needs_reset))
> +		return ERR_PTR(-EIO);
> +
> +	if (!wait_for_completion_timeout(&transfer->done,
> +					 msecs_to_jiffies(TRIGGER5_BULK_TIMEOUT_MS))) {
> +		trigger5_reset(trigger5, -ETIMEDOUT);
> +		return ERR_PTR(-ETIMEDOUT);
> +	}
> +
> +	trigger5->next_transfer =3D
> +		(trigger5->next_transfer + 1) % TRIGGER5_NUM_URBS;
> +
> +	return transfer;
> +}

[Severity: High]
Does trigger5_reset() cause usb_reset_device() to unbind the driver and
unplug the DRM device, or leave trigger5->needs_reset permanently set?

Because trigger5_driver does not provide pre_reset and post_reset
callbacks (reset_resume is only used when resuming a suspended USB
device), usb_reset_device() performs a forced unbind via
trigger5_usb_disconnect() -> drm_dev_unplug(), tearing down the active DRM
device instead of resetting the adapter in place.

Also, nothing in the driver ever clears trigger5->needs_reset.  If
__usb_queue_reset_device() drops the reset because
usb_lock_device_for_reset() fails (for example during suspend or lock
contention with snd-usb-audio on the sibling audio interface),
trigger5_get_next_urb() permanently fails all later updates with -EIO and
no further reset can be queued.

In addition, trigger5_get_next_urb() only checks trigger5->needs_reset
before wait_for_completion_timeout(), so if an in-flight URB fails and
trigger5_urb_complete() signals transfer->done, trigger5_get_next_urb()
still returns the transfer for submission.  Finally, when case 0 in
trigger5_urb_complete() falls through on a short transfer, urb->status is
0, so trigger5_reset() logs 0 as the failure code.

[ ... ]

> +static void trigger5_plane_atomic_update(struct drm_plane *plane,
> +					 struct drm_atomic_commit *atomic_state)
> +{
> +	struct drm_plane_state *old_state =3D
> +		drm_atomic_get_old_plane_state(atomic_state, plane);
> +	struct drm_plane_state *state =3D
> +		drm_atomic_get_new_plane_state(atomic_state, plane);
> +	struct drm_shadow_plane_state *shadow_plane_state =3D
> +		to_drm_shadow_plane_state(state);
> +	struct trigger5_device *trigger5 =3D to_trigger5(plane->dev);
> +	struct trigger5_transfer *transfer;
> +	struct trigger5_bulk_header *header;
> +	struct drm_rect current_rect, src_rect, clip;
> +	struct iosys_map data_map;
> +	size_t payload_len;
> +	int width, height, lines_per_urb;
> +	int idx, y;
> +
> +	/* So far, no way to send a batch of rects atomically is found */
> +	if (!drm_atomic_helper_damage_merged(old_state, state, &current_rect))
> +		return;

[Severity: Medium]
As reported by Thomas Zimmermann on v6 [1], should
trigger5_plane_atomic_update() iterate over individual damage rectangles
with drm_atomic_helper_damage_iter_init() and
drm_atomic_for_each_plane_damage() instead of calling
drm_atomic_helper_damage_merged()?

Merging all damage clips into a single bounding box converts and transfers
the entire unchanged region between disjoint updates over USB.

> +
> +	if (!drm_dev_enter(plane->dev, &idx))
> +		return;
> +
> +	drm_rect_fp_to_int(&src_rect, &state->src);
> +
> +	/* Clip merged damage to the new resolution. */
> +	if (!drm_rect_intersect(&current_rect, &src_rect))
> +		goto exit;
> +
> +	width =3D drm_rect_width(&current_rect);
> +	height =3D drm_rect_height(&current_rect);
> +	payload_len =3D array3_size(width, height, 3);
> +	lines_per_urb =3D TRIGGER5_URB_BUF_SIZE / (width * 3);
> +
> +	if (drm_gem_fb_begin_cpu_access(state->fb, DMA_FROM_DEVICE) < 0)
> +		goto exit;
> +
> +	transfer =3D trigger5_get_next_urb(trigger5);
> +	if (IS_ERR(transfer))
> +		goto exit_end_cpu_access;
> +
> +	header =3D transfer->urb->transfer_buffer;
> +	header->magic =3D 0xfb;
> +	header->length =3D 0x14;
> +	/* flags 0: uncompressed 24-bit RGB888. */
> +	header->counter =3D
> +		cpu_to_le16((trigger5->frame_counter++) & 0xfff);
> +	header->horizontal_offset =3D cpu_to_le16(current_rect.x1 - src_rect.x1=
);
> +	header->vertical_offset =3D cpu_to_le16(current_rect.y1 - src_rect.y1);
> +	header->width =3D cpu_to_le16(width);
> +	header->height =3D cpu_to_le16(height);
> +	header->payload_length =3D cpu_to_le32((u32)payload_len);
> +	header->flags =3D 0x1;
> +	header->unknown1 =3D 0;
> +	header->unknown2 =3D 0;
> +	header->checksum =3D trigger5_bulk_header_checksum(header);
> +
> +	if (trigger5_submit_urb(transfer, sizeof(*header)))
> +		goto exit_end_cpu_access;
> +
> +	clip =3D current_rect;
> +	for (y =3D current_rect.y1; y < current_rect.y2; y +=3D lines_per_urb) {
> +		clip.y1 =3D y;
> +		clip.y2 =3D min(y + lines_per_urb, current_rect.y2);
> +
> +		transfer =3D trigger5_get_next_urb(trigger5);
> +		if (IS_ERR(transfer))
> +			break;
> +
> +		iosys_map_set_vaddr(&data_map, transfer->urb->transfer_buffer);
> +		drm_fb_xrgb8888_to_rgb888(&data_map, NULL,
> +					  &shadow_plane_state->data[0],
> +					  state->fb, &clip,
> +					  &shadow_plane_state->fmtcnv_state);
> +
> +		if (trigger5_submit_urb(transfer,
> +					width * 3 * drm_rect_height(&clip)))
> +			break;
> +	}

[Severity: Medium]
If trigger5_submit_urb() fails on one of the scanline payload chunks after
the header URB has already been submitted, does breaking out of this loop
without calling trigger5_reset() desynchronize the bulk stream?

The device firmware has already been told to expect header->payload_length
bytes of pixel data, so subsequent frame headers and pixels will be
interpreted as the remaining bytes of the aborted frame.

[1] https://lore.kernel.org/r/55c2f09b-71b7-4aba-8f87-58f98aaf9e13@suse.de

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130155824.9591=
24-1-hjf3108@gmail.com?part=3D1
