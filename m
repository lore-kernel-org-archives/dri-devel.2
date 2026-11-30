Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FFD7606A33B
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:45:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cbSc3cjP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B3C3710F210;
	Mon, 30 Nov 2026 15:45:08 +0000 (UTC)
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com
 [209.85.161.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 743A510E1CC
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 15:45:02 +0000 (UTC)
Received: by mail-oo1-f49.google.com with SMTP id
 006d021491bc7-71ad5f20016so6572575eaf.1
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 07:45:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796053501; cv=none;
 d=google.com; s=arc-20260327;
 b=JfZ00Y29Rbbj0zBjkhtsfcD8ky/Peo8dLOOexFMR8fKdH0SxJphsSPdEhWbxeewlXM
 1vhcgIOgdWhaeS0M3hZJaU9FLzWpuxIM1hM+15dSq6S0rMJ+hApZoTjS8xeo+mfs2eAA
 MME7Q7YHm2JqIHstieEyBvbDIWSJAslDCNFUnaTALP1rJpZt/ost1Zs/9HN7cWuLeykQ
 /zhdlwEniiEVGwPYPQJ6vEGSRo6tpaKdAzBZ7Zl3TKfaaozv34fvyN8Y26vq9JukQuB7
 3N0gH1nLQDpsRLjoMsM8othft6v6Rk58OJdVU02E8SZ0Wo4syFJaRMxoFS96HNDsOPlf
 5XNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=C3xunL7+KU6SxbbJaLulQYZJWscbGxd5uqjRjbeoPto=;
 fh=bN3WHTlzXcVIr2RkgMpk3NXK/DwXOefqRaFpMbeYf7s=;
 b=cAaGZSvvqnE70iK/QPlvRRoxBGkH7NI28qNEeVSaBwawS0Jna5VvD/wfOq3Aguz4cj
 wjXGgMpPtyfDBa67mNcVBgE5HLPqXg5hqZXdIEKcxZG552+3q+XvC3mv0Vshh9EeV+Ox
 m7LgvxvsG+XrfI1E0Kkeyb8GTZsYi5giiDQk49NoFp5UGkv6u3miMcZeo7iN9Tw1/WgI
 uX7uNK+dQieDsJEDwoU8bJvL+yAfaHRVYes82Py2eLk+fc86PDTyvLdro4xnPeXZ9ow0
 1DLbw3PiG7avrMQ5pDFL++up7mJsGQErOE3eqnNMtCWNMKHcwmJZoxCjzDVw1VOwN3/i
 boVQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796053501; x=1796658301; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=C3xunL7+KU6SxbbJaLulQYZJWscbGxd5uqjRjbeoPto=;
 b=cbSc3cjPYRhR2OlhHXhlBZoQ7pzwOBpbt692twh/DWKv1JhPUrCLmV3q6NZWvIWfdr
 LjmJQtB/3W9HKf7rIk70Nkh0RHZ78ZDvv1DfdzwNd7rQWJEqcGoVmxHhjff0O5aKzXwD
 VucXinDdh9Mrd9kcgtfFmDGBSl0t85UlwClckWsWAjBAGCMsc5FIXi3iGZ7ypDM/P2uV
 n5aMDSSa86erg4RsZr+094YG9dljlmuvwiyOGj82253a1rYZqu3P7Kr1vta3nhecZNpk
 7zrkARiUKqDCMS0fLAZEr+gZpGsdmy1QH2lSPFCkDMbnLfHBjdIx6EySKI2g/wteuIQa
 gs+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796053501; x=1796658301;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=C3xunL7+KU6SxbbJaLulQYZJWscbGxd5uqjRjbeoPto=;
 b=kWxyhDd2DIxAU0dD05cAbsf97cdVHl6IfXhs+pWxxmQKbGwCspHmNXAaw6lyK0nwmH
 qVw4MHnoKtnwRKoFGGsV+T9JGH1pT/DwqyFhUP7iPXSiN8QX5mBl+OYonvArn7O/uCzR
 UahBFSx9AV6YBRQFNGxYYtA2DYW08jyzX2cDJjTlSgtZANF3NCiVilQikv+9bCkcOtX5
 E2KgjdnbBUquSWJ/DtHqm7RNin0YzlhnhgNr9q+DZ2RfxTzrbn7ZzSngkfaVprutqEiY
 jkb11KdrwnuIQ94PKhbIrW64kDr7yC38fQFJ/ZpJ9AVZZ/HHYmnPsT6H4WfqM07WOlyw
 16Og==
X-Gm-Message-State: APuU4Z+xCXIY37pEfocED/DpxmueH0C8xK9qZebgsk0iTAtRjjN84thp
 XcBW34UMr3rbuipw5TGwIK3rALgNZLg/X/zyT83aui5YCY8551RKEpILHadg5YE6ggrU9ppDCgP
 4pZRGNKuVf58FRjK774YxgrYcL5Fl0s6N1M3xDG4=
X-Gm-Gg: AZFdTZdyIAYXoYhU+wa3yrsWgo82M5W7FwwVFSCzW1LUuX3RbH8ZmkXQx2T7FK5KVbA
 078tQ9BkTGenMulIP0pOCR/hitzbMrVCAHAsu6RASN7C39C0F0mw9LhL4OYDtZXpL5GVITsxKmq
 5SGOEJBoZUrRwCFSjV6GAy8sGlkVCKSSUzRO2CG18GjTKcwrA9cUxAGh8u1RcWVHzPETVqq5LTz
 FQxdHxLvQ0oOx38JONiOnZ0xZ20F+TMgqo73pH4xcy6Wc70vkT4HcCoT1Z0PcWOTpAY1GpqPLBI
 P6ZPS0lKjneDEUuSp25C3ZC/lJODdwh7AKlW0bs14PIRIFqDpSigU6oj0hfQr+nUVglDo+/QQbd
 o/OGvX35ey6rBo8LxkGHlvgC5049jZMq1scjl9RB016p6l+D1ztAcoEypv+iwFZ9NBPBzJ64cha
 YCCNCD3ak7RBPM+mrZSf3AHAU1sHOUuN8=
X-Received: by 2002:a05:6820:504e:b0:71b:193f:2eb1 with SMTP id
 006d021491bc7-71b391fd9c7mr23640530eaf.1.1796053501455; Mon, 30 Nov 2026
 07:45:01 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130144114.910972-1-hjf3108@gmail.com>
 <sashiko-outbox-241456@kernel.org>
In-Reply-To: <sashiko-outbox-241456@kernel.org>
From: Jie Feng <hjf3108@gmail.com>
Date: Mon, 30 Nov 2026 23:44:24 +0800
X-Gm-Features: Aa3M54oWL3BVeKeOfZXMjWhWGolWbDSp_RLxcz5ytZr62qFkhm3Q5QM4SbkwbCw
Message-ID: <CABOQOSUO=PaNY3-jBap1-6YH8SQhjTh8DzsS4eQ138nmGMFXpQ@mail.gmail.com>
Subject: Re: [PATCH v7] drm/tiny: trigger5: Add MCT Trigger 5 USB display
 driver
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 30 Nov 2026 at 23:05, <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 5 potential
> issues to consider:
> - [High] drm/tiny: trigger5: broken USB reset lifecycle in
>   trigger5_reset()
> - [Medium] drm/tiny: trigger5: bulk stream desync on mid-frame
>   trigger5_submit_urb() error
> - [Medium] drm/tiny: trigger5: unclipped src_rect in
>   trigger5_plane_atomic_update()
> - [Medium] drm/tiny: trigger5: unchecked state allocation in
>   trigger5_usb_probe()
> - [Medium] drm/tiny: trigger5: merged damage clips in
>   trigger5_plane_atomic_update()
> --
>
> commit df9c157b7b3d2d1f7206fd2ab41385fa827a0335
> Author: Ho Jie Feng <hjf3108@gmail.com>
>
> drm/tiny: trigger5: Add MCT Trigger 5 USB display driver
>
> This commit adds a DRM driver for MCT Trigger 5 USB 3 to HDMI/VGA display
> adapters, implementing modesetting, EDID retrieval, connector status
> polling, and chunked USB bulk framebuffer updates.
>
> > diff --git a/drivers/gpu/drm/tiny/trigger5.c b/drivers/gpu/drm/tiny/tri=
gger5.c
> > new file mode 100644
> > index 0000000000000..bae616e6daac2
> > --- /dev/null
> > +++ b/drivers/gpu/drm/tiny/trigger5.c
>
> [ ... ]
>
> > +static void trigger5_reset(struct trigger5_device *trigger5, int err)
> > +{
> > +     if (!atomic_xchg(&trigger5->needs_reset, 1))
> > +             usb_queue_reset_device(trigger5->intf);
> > +
> > +     drm_err(&trigger5->drm, "USB transfer failed: %d, resetting adapt=
er\n",
> > +             err);
> > +}
> > +
> > +static void trigger5_urb_complete(struct urb *urb)
> > +{
> > +     struct trigger5_transfer *transfer =3D urb->context;
> > +     struct trigger5_device *trigger5 =3D transfer->trigger5;
> > +
> > +     switch (urb->status) {
> > +     case -ENOENT:
> > +     case -ECONNRESET:
> > +     case -ESHUTDOWN:
> > +             break;
> > +     case 0:
> > +             if (urb->actual_length =3D=3D urb->transfer_buffer_length=
)
> > +                     break;
> > +             fallthrough;
> > +     default:
> > +             trigger5_reset(trigger5, urb->status);
> > +             break;
> > +     }
> > +
> > +     complete(&transfer->done);
> > +}
> > +
> > +static struct trigger5_transfer *
> > +trigger5_get_next_urb(struct trigger5_device *trigger5)
> > +{
> > +     struct trigger5_transfer *transfer =3D
> > +             &trigger5->transfers[trigger5->next_transfer];
> > +
> > +     if (atomic_read(&trigger5->needs_reset))
> > +             return ERR_PTR(-EIO);
> > +
> > +     if (!wait_for_completion_timeout(&transfer->done,
> > +                                      msecs_to_jiffies(TRIGGER5_BULK_T=
IMEOUT_MS))) {
> > +             trigger5_reset(trigger5, -ETIMEDOUT);
> > +             return ERR_PTR(-ETIMEDOUT);
> > +     }
> > +
> > +     trigger5->next_transfer =3D
> > +             (trigger5->next_transfer + 1) % TRIGGER5_NUM_URBS;
> > +
> > +     return transfer;
> > +}
>
> [Severity: High]
> Does trigger5_reset() cause usb_reset_device() to unbind the driver and
> unplug the active DRM device, or leave trigger5->needs_reset permanently
> set?
>
> Because trigger5_driver does not define pre_reset and post_reset callback=
s
> (reset_resume is only used when resuming a suspended device),
> usb_reset_device() forces an unbind via trigger5_usb_disconnect() ->
> drm_dev_unplug() instead of resetting the adapter in place.  Even if the
> device stays bound (for example, if usb_lock_device_for_reset() fails or
> after a reset/resume), nothing in the driver ever clears
> trigger5->needs_reset, so trigger5_get_next_urb() rejects all subsequent
> display updates with -EIO.
>
> In addition, trigger5_get_next_urb() only checks trigger5->needs_reset
> before wait_for_completion_timeout(), so if an in-flight URB fails while =
a
> caller is waiting, it still returns the transfer and allows the rest of t=
he
> frame to be submitted.  Finally, when trigger5_urb_complete() hits a shor=
t
> transfer with urb->status =3D=3D 0, falling through to default passes err=
 =3D 0
> to trigger5_reset().
>
> [ ... ]
>
> > +static void trigger5_plane_atomic_update(struct drm_plane *plane,
> > +                                      struct drm_atomic_commit *atomic=
_state)
> > +{
> > +     struct drm_plane_state *old_state =3D
> > +             drm_atomic_get_old_plane_state(atomic_state, plane);
> > +     struct drm_plane_state *state =3D
> > +             drm_atomic_get_new_plane_state(atomic_state, plane);
> > +     struct drm_shadow_plane_state *shadow_plane_state =3D
> > +             to_drm_shadow_plane_state(state);
> > +     struct trigger5_device *trigger5 =3D to_trigger5(plane->dev);
> > +     struct trigger5_transfer *transfer;
> > +     struct trigger5_bulk_header *header;
> > +     struct drm_rect current_rect, src_rect, clip;
> > +     struct iosys_map data_map;
> > +     size_t payload_len;
> > +     int width, height, lines_per_urb;
> > +     int idx, y;
> > +
> > +     /* So far, no way to send a batch of rects atomically is found */
> > +     if (!drm_atomic_helper_damage_merged(old_state, state, &current_r=
ect))
> > +             return;
>
> [Severity: Medium]
> As reported by Thomas Zimmermann on v6 [1], should
> trigger5_plane_atomic_update() iterate over individual damage rectangles
> with drm_atomic_helper_damage_iter_init() and
> drm_atomic_for_each_plane_damage() instead of calling
> drm_atomic_helper_damage_merged()?
>
> Merging disjoint damage clips into a single bounding box forces the drive=
r
> to convert and transmit the entire unchanged region between them over USB=
.
>
> > +
> > +     if (!drm_dev_enter(plane->dev, &idx))
> > +             return;
> > +
> > +     src_rect =3D drm_plane_state_src(state);
> > +
> > +     /* Match drm_atomic_helper_damage_iter_init() rounding. */
> > +     src_rect.x1 >>=3D 16;
> > +     src_rect.y1 >>=3D 16;
> > +     src_rect.x2 =3D (src_rect.x2 >> 16) + !!(src_rect.x2 & 0xffff);
> > +     src_rect.y2 =3D (src_rect.y2 >> 16) + !!(src_rect.y2 & 0xffff);
> > +
> > +     /* Clip merged damage to the new resolution. */
> > +     if (!drm_rect_intersect(&current_rect, &src_rect))
> > +             goto exit;
> > +
> > +     width =3D drm_rect_width(&current_rect);
> > +     height =3D drm_rect_height(&current_rect);
> > +     payload_len =3D array3_size(width, height, 3);
> > +     lines_per_urb =3D TRIGGER5_URB_BUF_SIZE / (width * 3);
> > +
> > +     if (drm_gem_fb_begin_cpu_access(state->fb, DMA_FROM_DEVICE) < 0)
> > +             goto exit;
> > +
> > +     transfer =3D trigger5_get_next_urb(trigger5);
> > +     if (IS_ERR(transfer))
> > +             goto exit_end_cpu_access;
> > +
> > +     header =3D transfer->urb->transfer_buffer;
> > +     header->magic =3D 0xfb;
> > +     header->length =3D 0x14;
> > +     /* flags 0: uncompressed 24-bit RGB888. */
> > +     header->counter =3D
> > +             cpu_to_le16((trigger5->frame_counter++) & 0xfff);
> > +     header->horizontal_offset =3D cpu_to_le16(current_rect.x1 - src_r=
ect.x1);
> > +     header->vertical_offset =3D cpu_to_le16(current_rect.y1 - src_rec=
t.y1);
> > +     header->width =3D cpu_to_le16(width);
> > +     header->height =3D cpu_to_le16(height);
> > +     header->payload_length =3D cpu_to_le32((u32)payload_len);
>
> [Severity: Medium]
> Should src_rect be derived from the clipped state->src (via
> drm_rect_fp_to_int(&src_rect, &state->src)) rather than the unclipped
> drm_plane_state_src(state)?
>
> When a plane scans out from a framebuffer larger than the active CRTC mod=
e,
> drm_atomic_helper_check_plane_state() clips state->src and state->dst to
> the CRTC dimensions while leaving state->src_{x,y,w,h} unclipped.  Using
> drm_plane_state_src(state) here (along with outward rounding of fractiona=
l
> fixed-point coordinates) fails to clip current_rect to the active mode,
> producing off-screen horizontal/vertical offsets and sending frame payloa=
ds
> larger than the CRTC mode and TRIGGER5_MAX_FRAME_SIZE.
Looks like due to shuffling some local git stuff around I missed this
patch, re-sending as v8.
> > +     header->flags =3D 0x1;
> > +     header->unknown1 =3D 0;
> > +     header->unknown2 =3D 0;
> > +     header->checksum =3D trigger5_bulk_header_checksum(header);
> > +
> > +     if (trigger5_submit_urb(transfer, sizeof(*header)))
> > +             goto exit_end_cpu_access;
> > +
> > +     clip =3D current_rect;
> > +     for (y =3D current_rect.y1; y < current_rect.y2; y +=3D lines_per=
_urb) {
> > +             clip.y1 =3D y;
> > +             clip.y2 =3D min(y + lines_per_urb, current_rect.y2);
> > +
> > +             transfer =3D trigger5_get_next_urb(trigger5);
> > +             if (IS_ERR(transfer))
> > +                     break;
> > +
> > +             iosys_map_set_vaddr(&data_map, transfer->urb->transfer_bu=
ffer);
> > +             drm_fb_xrgb8888_to_rgb888(&data_map, NULL,
> > +                                       &shadow_plane_state->data[0],
> > +                                       state->fb, &clip,
> > +                                       &shadow_plane_state->fmtcnv_sta=
te);
> > +
> > +             if (trigger5_submit_urb(transfer,
> > +                                     width * 3 * drm_rect_height(&clip=
)))
> > +                     break;
> > +     }
>
> [Severity: Medium]
> What happens to the bulk stream framing if trigger5_submit_urb() fails on=
 a
> scanline chunk after the trigger5_bulk_header URB has already been
> submitted?
>
> Unlike trigger5_urb_complete() and trigger5_get_next_urb(),
> trigger5_submit_urb() does not call trigger5_reset() on error.  Breaking
> out of this loop after submitting fewer than payload_len bytes leaves the
> device waiting for the remaining bytes of the aborted frame, so the next
> frame's trigger5_bulk_header and pixels will be misinterpreted as payload
> data.
>
> [ ... ]
>
> > +     ret =3D trigger5_alloc_urbs(trigger5);
> > +     if (ret)
> > +             goto err_free_urbs;
> > +
> > +     drm_mode_config_reset(dev);
> > +
> > +     usb_set_intfdata(interface, trigger5);
>
> [Severity: Medium]
> Should trigger5_usb_probe() call drm_mode_config_create_initial_state(dev=
)
> and unwind to err_free_urbs on failure instead of calling
> drm_mode_config_reset(dev)?
>
> Because the plane, CRTC, and connector use .atomic_create_state callbacks=
,
> drm_mode_config_reset() silently discards -ENOMEM if state allocation fai=
ls
> and leaves the object's ->state pointer NULL, which can cause NULL pointe=
r
> dereferences or permanent atomic commit failures after the DRM device is
> registered.
Rolling this fix this into v8 as well.
> [1] https://lore.kernel.org/r/55c2f09b-71b7-4aba-8f87-58f98aaf9e13@suse.d=
e
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130144114.91=
0972-1-hjf3108@gmail.com?part=3D1
