Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E31B606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 13:51:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n7MKmje/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8D42710E7A0;
	Mon, 30 Nov 2026 13:51:51 +0000 (UTC)
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com
 [209.85.210.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2F06510E7A0
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 13:51:45 +0000 (UTC)
Received: by mail-ot1-f52.google.com with SMTP id
 46e09a7af769-862b76e3c8cso4571265a34.1
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 05:51:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796046704; cv=none;
 d=google.com; s=arc-20260327;
 b=fm+R7djtuqO2PDYYKhl5Xq6ILdKq3u9OZ+R5TeckWDLhprY0fsDP4C/AY+Htmm7j4N
 YTOgiHXV6omsNtCMqPuuOpdXpQqaJW/HM7N48YlqLk3ttJkggktIqNytWsUnwq/VOgPy
 KmRNvJCoi+O5cne1Uwdbm3wj3a/0c/v8pauDm2daE+9D3SQ66qLSBjuMtf+oOpdkTahS
 Dk8qxW2gGa9Stk4k8YS+fvBKdNBMB/Rmlq8XTcuFX9vKw0rn4ydFxpFyCE/FZE76o1Z5
 EcKHaf3y0oloNqT7mk2KCJP+0W0iGKvmDX5zCyy05CiD8tFfEco1lKiikDIAPe/DgTU4
 xE0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=h364w4mS1bX6R8LSVHw+SL+F5MYJE0jsb2qDP7V2Oks=;
 fh=ilLqXmjNRPIr55pJvOutiHz7t1Zv8JnNLtrTdWam73g=;
 b=Jy2zvV+QgKkmuyhbSALp7Oii4wSin/XQqIXXsHx/bpRzemn/3605RqKNxO9ZeSBW+L
 fDcFtNXU2kR9ymW21lN6/gzUi77ZtsaEJPGt7ozdJ2+HS/DoMAr99Whd47Nc2o6a3Zgt
 sFNhgxBrjuJ5YGAY63gDzmqlXkRI3mPRmNpdz5YOUVNJkdvPqp0aTldbg6uLGiKL3drj
 YH38xVRe9OEGGdkK/nQU3PjD93/BsBqZgKlVqiWYyM8PofCgBB4/kkfl8Ua3JxfASXi1
 AwXxJZqPfZYY7Qtymk23s4GEykapuJbIBXBHwkp4VY8kSxh5yzUmkrJdRaIiu3eohvjJ
 55KA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796046704; x=1796651504; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=h364w4mS1bX6R8LSVHw+SL+F5MYJE0jsb2qDP7V2Oks=;
 b=n7MKmje/QH37vt+B8KE43pp0UIz1W+5I0chXGEOPRV8TccpXOwPhW9xAM+wWgWsRcH
 6M6xxXF+9IbKbzR8SaB47IdWf68cQJFJo9x7QtUC5zbucS68uA0ohzMZSaDLWywzkMc8
 WphLETQybhV/JC+bExVqSUFH2aiOKbRjcxnoGA9T0Ocvdsx80t+TK8Mp9n0w0oXYq11P
 FJJJ/a0z547uyYuwkkPfTtCJ0UagK+23sQoK4aMoGfAt15VzE1KGpyMG6+BzpfXKKi8+
 QVfdXmbltwHvaX5j7fwVMpIU7EAnMJS57EwNUeBc3ja1r0kS2SFIT7A5mJ0RztAYfaka
 ThSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796046704; x=1796651504;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=h364w4mS1bX6R8LSVHw+SL+F5MYJE0jsb2qDP7V2Oks=;
 b=vVYSjQ2LwhxPWFxuVAYbyTYJKfoxCNSGw+GHz/ui8wV+EbxwSyiDnOsbOZjeh4EoJZ
 kKTTSEBZZM5gIjleg5KuvErzmNGZU0LdVn4YW1TiD7pjkE4WDKVl59BMDQ/J/HFJM2wg
 ivltxymthztKtpCMY4MGvzpDXGC+I7ZvBOT9/78aUipGpsGlyWXBSqFcDG/XUAGaZ15M
 RwZ/9A3bGb/AAfGjcYXtxDwGfQMiblMdCBZfdikNn7kd8WAYTP3GPxuJ1XIfm4/DzrLs
 4sku0TsyiW8H5dbk2X45tMzqfkhIx82Cjx3CM0zC9bsWA7O9m7zUy2nQrmETk+GNm1fV
 ISrw==
X-Gm-Message-State: APuU4Z+EA+ZqVdzLYfT/KFcmKOmmptyAQ3Kr4YzjceHHvxVrs028a9HW
 f7DvmAEyZmfpcYkN/Bfkt/ZC040yB4A8UwqCULj6X5zrNw696hl8V71mRiDUcpTbj0OaWxke7yf
 FaScTQ0BfI5uRjnF4bGm+5VcYwuLupfA=
X-Gm-Gg: AZFdTZfhcgPJXYqV+W8zumIjRl4DNkLcQyfYYb2vGy7tPnCV+/UQj/Yc7okmb5Ai/vi
 TD/VNsqziNdF+vP2T2YtjYoEZ6DWTq1l+WzeC5Ic6KkKHn1iWISBW99dIG2ToQWDJK0VO50e2Qx
 Qxs/7CeOJYEuzCmgYzJuFSrOb9ydb/T9OugkEXijjL6TNbomTeN09Z9rOd1ntfYLHwQFcMRUomf
 KXKJOaHyjQVa6DPzk92CPVfwUtPWh7uO1l93V9qcJc8u2xz5PDl9qth7Q5q3Q5UWkVK728CRPVW
 qC4L4CqWQYOTeTo6A5Lfro+OZZzfw33kK7bzlU5/0YbfF+TlEC7awi0HbstBI0TkX9Zt+Ogvuau
 3DV5JbXX0iRdmZwRrTWUWJynCYtycb9IY+VJgFK5DPASmK5nlwPkADKBgPokQIcOW+5MH/ZVDEX
 uR18mc7t07k2LZLzusrijZlP7qi5CjyzI=
X-Received: by 2002:a05:6808:30a2:b0:4e9:eb70:b98 with SMTP id
 5614622812f47-57a0ab30018mr36183781b6e.32.1796046704164; Mon, 30 Nov 2026
 05:51:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261112154520.151617-1-hjf3108@gmail.com>
 <55c2f09b-71b7-4aba-8f87-58f98aaf9e13@suse.de>
In-Reply-To: <55c2f09b-71b7-4aba-8f87-58f98aaf9e13@suse.de>
From: Jie Feng <hjf3108@gmail.com>
Date: Mon, 30 Nov 2026 21:51:07 +0800
X-Gm-Features: Aa3M54pQnF0aoj4Y3s1oikieCriFYFU8lVPcG6gqPqYdizIwXtzuxBfgT-3xt_I
Message-ID: <CABOQOSXwV1hnnCBXGhJXYjUx3d=KsxW6Rbfu_tpdUZEfzZS7xg@mail.gmail.com>
Subject: Re: [PATCH v6] drm/tiny: trigger5: Add MCT Trigger 5 USB display
 driver
To: Thomas Zimmermann <tzimmermann@suse.de>
Cc: dri-devel@lists.freedesktop.org, cyrozap@gmail.com, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 open list <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Fri, 27 Nov 2026 at 17:49, Thomas Zimmermann <tzimmermann@suse.de> wrote:
>
> Hi,
>
> I think the driver looks much better now. I left a few notes below that
> you might want to address.
>
>
> Am 12.11.26 um 16:45 schrieb Jie Feng:
> > From: Ho Jie Feng <hjf3108@gmail.com>
> >
> > Add a DRM driver for MCT Trigger 5 USB display adapters.
> > This supports USB 3 to HDMI/VGA displays adapters with
> > trigger5 chipsets from j5create, StarTech and various others.
> >
> > The driver implements modesetting and USB framebuffer updates,
> > connector detection, and EDID retrieval.
> >
> > The protocol is based on reverse-engineering work by Forest Crossman
> > (cyrozap) at: https://github.com/cyrozap/mct-usb-display-adapter-re
> > and usb packet captures between the Windows driver and the device.
> >
> > Only the HDMI path has been tested. VGA selection is inferred from the
> > absence of USB audio interfaces.
> >
> > Tested on JUA355. The list of USB device IDs are taken from the
> > Windows driver INF.
> >
> > Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
> > ---
...
> > +static void trigger5_plane_atomic_update(struct drm_plane *plane,
> > +                                      struct drm_atomic_commit *atomic_state)
> > +{
> > +     struct drm_plane_state *old_state =
> > +             drm_atomic_get_old_plane_state(atomic_state, plane);
> > +     struct drm_plane_state *state =
> > +             drm_atomic_get_new_plane_state(atomic_state, plane);
> > +     struct drm_shadow_plane_state *shadow_plane_state =
> > +             to_drm_shadow_plane_state(state);
> > +     struct trigger5_device *trigger5 = to_trigger5(plane->dev);
> > +     struct trigger5_transfer *transfer;
> > +     struct trigger5_bulk_header *header;
> > +     struct drm_rect current_rect, src_rect, clip;
> > +     struct iosys_map data_map;
> > +     size_t payload_len;
> > +     int width, height, lines_per_urb;
> > +     int idx, y;
> > +
> > +     if (!drm_atomic_helper_damage_merged(old_state, state, &current_rect))
> > +             return;
>
> Never use _damage_merged in your display update code. (^1) Userspace
> supplies damage rectangles for ares that have changed in the current
> frame. Merging them creates a bounding box around all of them.  IOW you
> add areas that have not changed.  For example, have a blinking cursor
> near the lower left corner and move the mouse around the window's
> menubar, and your driver easily transfers half of the screen or more for
> nothing.
>
> Therefore always iterate over the damage rectangles and handle them one
> by one. Don't be concerned with overlapping damage regions. I did some
> tests with Gnome and could not find any operlaps. It appears that Gnome
> already submits an optimized list damage regions.  Overlapping can also
> be detected algorithmically and filtered out by our damage handlers.
> But a merged bounding box cannot be optimized.
>
> ^1: White lie, as we use _damage_merged for ast's cursor. But this code
> really is different.
After some testing, it does not just accept 3 rects per vblank, that
was me misremembering the tests for full screen updates. It can accept
many small rects per screen update. However, I could not find a way to
make sure a batch of rects is sent atomically, but it is guaranteed
that tearing will not occur within a rect update, so I think it should
keep _damaged_merged in this case?

...
> > +     if (mode->hsync_end <= mode->hsync_start ||
> > +         mode->htotal <= mode->hsync_end)
> > +             return MODE_H_ILLEGAL;
> > +
> > +     if (mode->vsync_end <= mode->vsync_start ||
> > +         mode->vtotal <= mode->vsync_end)
> > +             return MODE_V_ILLEGAL;
>
> You don't nee that basic stuff. See [2]. Just test for hardware specifics.
>
> [2]
> https://elixir.bootlin.com/linux/v7.3.4/source/drivers/gpu/drm/drm_modes.c#L1652
If I understand this correctly, the check here is only for < and not
<=, so I need to keep the = since hardware doesn't support zero sync
or zero back porch? I can switch this to a == in v7.
> > +
> > +     if (trigger5_mode_buf_len(mode) > TRIGGER5_MAX_FRAME_SIZE)
> > +
...
Best regards,
Jie Feng
