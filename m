Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A00E606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 11:04:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hyL8GfHZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5FE0610E668;
	Sun, 20 Dec 2026 11:04:11 +0000 (UTC)
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com
 [74.125.224.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6613510E4C9
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 17:18:45 +0000 (UTC)
Received: by mail-yx1-f43.google.com with SMTP id
 956f58d0204a3-680bbcc9b6dso1754643d50.2
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 09:18:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797614324; cv=none;
 d=google.com; s=arc-20260327;
 b=YZgrj3uBJzjTtIItt/MZ58/MTZ1hRJGFZKLM/XQJPvLluZWs/aaP/WzYmGhq5XzvCI
 gBgU6SRXSdC8wvdtT+XzUv6oKPx6ZJSa8XsWvGYyvpsQ4OadCdZaegL/xVe2VeL+PQHL
 XSY5KE3NX3tAhado5cONBmpy3xK7ALem6SLIosTMMhIZWLM9w6ROy3qy3vwf2PbN/emu
 cmRB6XsiXRT6bj/qZW+Wpdzwcdyl/+A8n70n9HwQBpe/Nyc3K7oGe0VKNGXvnIZYByJY
 2s8NXenaHPjmcoSypq+RhCwjYn0RgAwIVdDGNNhTjxXydZRqpkfxkpuOUB9ksOrGukol
 G6nw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=Wjba2wrCg/EkLJbq2mH1jHXFfSRTk1aAqIhdRjdaK54=;
 fh=kSiJ8bG06/83cLQMOnEIDfvGb4DXOLeU8+FDaJypH0E=;
 b=rDZLMBLFrSkvVV/GK/O13K0ZwP842eF9XREKUYGoumX4OZq8SGeMyqjvUzF8Lfh4xK
 01gYLd/rRulBSu3FINJdsuheikiysygBRdw1/KFgSp5Da2aJCAe8fV9Y3uF4Ihd/S7fz
 saORW4M3wFeDvG166pjaiJ/W/8xPhGMkD0X7T9/Am7YTzDXlhuUXusYk/Ajq31aK4oz7
 pawgOwwvWQWnjuFyWrVqOKLC7qEq2F3bazSOpxMMIEgicZOkaPdrRQar6o4QLpvjQ/oe
 TFaWM4NswpI+7jKgMsnSNL4wXKJ6mDvOtv8D57oimaLn3jgIZo3AZElXR6mDuRAlpOZe
 rHBA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797614324; x=1798219124; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Wjba2wrCg/EkLJbq2mH1jHXFfSRTk1aAqIhdRjdaK54=;
 b=hyL8GfHZbjFSzJfD2ziA7QtLkH3fmB5986jc2iBcojCecw6jXTHxaFjHk+9TypDN/y
 s/QV0q7PIr51CX8+siqoclLj9eXIiKjJA4R/hHNaFNoBNXBh9XdC21/OQihziDl74MD7
 Er/PmnR0daoqp9aeQ57ZrH2GKZpiCY6/Lq2EuyLqFVxvimMQPrc505O1N4qY6RK6CA3x
 6DDvgMPc2YBe3hV4OrZ40TahiEmozU6Q3RnZ4zSdbzC3hGch2AXRaUO0Q/x6AjhrU7fJ
 WgLycuyCLyg14DH+lPySaYgm6R08rBYy89/SHk95UkHOv+6pjDHnn22y+53z5uztQsq8
 qmOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797614324; x=1798219124;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Wjba2wrCg/EkLJbq2mH1jHXFfSRTk1aAqIhdRjdaK54=;
 b=FVU+MHzPviBdu0zt0F7lpAAhxaGk6QRUOdaBn9rcdKC8bAG1bImr0Vlvxhfb494uHV
 MUxiIwbFtkcpDsiYkcBGqRc4c78B0kaNmMnvm31DZNfmycwQ+VfHfGo66/mdMS7Xev5d
 ZTd9CqAE4woTHorvdZDJYGGtu+qRG3Wx2Tx+ZrBqxez/pSD9MvCscr5MSX7OK2Ts4leC
 ZMzrPNu/W0nAA7kxAm8I747eGyCCgoDUaLLzpN2t79i9bNP10efE+T7PYFeMyOk0eJYq
 g+Zfavxzbf7tSQ+0k8N1XH89Mtc4KDTfnRXUsWSRHiT0MNglcLXwKiYrIjgC9YErDBmG
 ZhqA==
X-Forwarded-Encrypted: i=1;
 AL+hErGPjvIG98eslkTKUKG7TPXiCTchZ/Nxl6snPPLIp79DaGOOIlZxkZfo3NMy6AMKWRjPZ6n3KqIDuS8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFnpSSMKRvVgvCQjY2BjTjZpYunbqXBrXLxO69HlAPAfTv9t6+k
 bXosYI7kd8T1vacJlLbYWXbLfEuokhbKVkQozPxIiayZEfdAGVU5JzVoXXFbGDufGKJ2X+Z7+oW
 RyJuMmvsaiWoafyhln18kALOp1CRgIf0=
X-Gm-Gg: AZFdTZcKajLdz+KJCUp9Ak6jgYXXY6qZJ4JMjZQiGbf+EGSqV0Y/rSDfJb/VxhglXbw
 Bk9Ydx+Oy5ovi4y1MnsPzYM6CU3wzGcq+rbQqQBrKM5vzw/xCECOlLBqxgtQymwcpFiXdZSpvdx
 OCgxOqc+IjavKcfGeyT5H6PWPbZpOMFgZIhkgdBvUWOgT/N0+1F/z3CNnHEDE6G/fUfmtrXNoJy
 dnV8bzdgI5I2/HacgU80nakud/BU6suGQGz6LVBG/CXCCcE69QIdRrCkyb1lzHcdVwwXHjuSOew
 80t7amgz8OtfhfAEa+E2IOqvcjLsWiE209k72Y+0Mkk8QkWBeeFPeWTndvjNuUwUt92t1LuqGqk
 9qfjmMv0wMRgSQbsKyTQTKPHoA1NLiAEIo6k4w49BXmFulep1WmXDMtRiBOZ/8JhmuiamLHhA4w
 GlfdgUrCvYFm3SR5asJ1IXb9/sWQDYfj/6uWO1ZHApmgEPJ0El3rWnzNzJOUwhej3yLQah
X-Received: by 2002:a05:690e:118b:b0:67c:3484:f8e6 with SMTP id
 956f58d0204a3-680bd5c153bmr2608701d50.38.1797614323897; Fri, 18 Dec 2026
 09:18:43 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261218-vkms-lock-scope-v2-1-3b7cfe30f337@gmail.com>
In-Reply-To: <20261218-vkms-lock-scope-v2-1-3b7cfe30f337@gmail.com>
From: Joel Winarske <joel.winarske@gmail.com>
Date: Fri, 18 Dec 2026 09:18:32 -0800
X-Gm-Features: Aa3M54oCmb-hLomRgbotAmVWnxZLyZt24zEYla0-d9iEwOVw9MO56Y2-tXYR2RI
Message-ID: <CABKMkPKrTXy6TkHyEBe_Wz9WGS0CqJA8jgjqhX=d-dXrdVSccA@mail.gmail.com>
Subject: Re: [PATCH v2] drm/vkms: fix CPU lockup when a commit spans two CRTCs
To: Oarora Etimis <oaroraetimis@gmail.com>
Cc: Louis Chauvet <louis.chauvet@bootlin.com>,
 Haneen Mohammed <hamohammed.sa@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Melissa Wen <melissa.srw@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 =?UTF-8?B?Sm9zw6kgRXhww7NzaXRv?= <jose.exposito89@gmail.com>, 
 Harry Wentland <harry.wentland@amd.com>, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Sun, 20 Dec 2026 11:04:04 +0000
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Oarora,

Thanks for the quick fix.  I tested v2 in a QEMU VM on Fedora's
7.3.9-200.fc44, building vkms out of tree with and without the patch.

- Debug kernel (lockdep), two-CRTC configfs device, 600 flips per
round: without the patch, the recursive locking report on
vkms_out->lock on the first round.  With it, no lockdep report in 8
rounds, with CRC capture running on both CRTCs.
- Non-debug kernel: the unmodified reproducer did not hang this time,
with or without the patch, so I widened the window.  I added mdelay(1)
after the spin_unlock_irq() in atomic_flush() in both modules, and a
random sleep before each flip in the reproducer.  Without the patch, 6
of 6 VMs locked up in the first round.  With it, 6 of 6 finished all
1600 flips.

Tested-by: Joel Winarske joel.winarske@gmail.com

Thanks,
Joel

On Fri, Dec 18, 2026 at 5:26=E2=80=AFAM Oarora Etimis <oaroraetimis@gmail.c=
om> wrote:
>
> Hold vkms_output->lock across event handling and the composer_state
> update in vkms_crtc_atomic_flush(), drop the now empty
> vkms_crtc_atomic_begin() hook, and keep event_lock under the output
> lock.  With two CRTCs in one commit this avoids the old begin/flush
> split re-enabling interrupts while the second output lock was held and
> deadlocking the vblank hrtimer.
>
> Fixes: 64229b846a7e ("drm/vkms: Allow to attach connectors and encoders v=
ia configfs")
> Cc: stable@vger.kernel.org # v6.19+
> Reported-by: Joel Winarske <joel.winarske@gmail.com>
> Link: https://lore.kernel.org/all/CABKMkP+JCX7V_WPM4u4bVFU4ZKxeQY3Ax7nnLr=
Mk9E5V8jMf5Q@mail.gmail.com/
> Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
> ---
> Joel's configfs two-CRTC reproducer triggers lockdep on
> vkms_output->lock, or a CPU stall in the vblank hrtimer without lockdep.
>
> Stable backport note: v6.19 uses struct drm_atomic_state * in
> atomic_flush(), so context adaptation is needed there.
> ---
> Changes in v2:
> - Also hold vkms_output->lock across event handling in atomic_flush(),
>   keeping event_lock under it.
> - Link to v1: https://patch.msgid.link/20261218-vkms-lock-scope-v1-1-f013=
90694a12@gmail.com
> ---
>  drivers/gpu/drm/vkms/vkms_crtc.c | 16 ++--------------
>  1 file changed, 2 insertions(+), 14 deletions(-)
>
> diff --git a/drivers/gpu/drm/vkms/vkms_crtc.c b/drivers/gpu/drm/vkms/vkms=
_crtc.c
> index ab8ef23d93c4..42c278760f4b 100644
> --- a/drivers/gpu/drm/vkms/vkms_crtc.c
> +++ b/drivers/gpu/drm/vkms/vkms_crtc.c
> @@ -159,23 +159,13 @@ static int vkms_crtc_atomic_check(struct drm_crtc *=
crtc,
>         return 0;
>  }
>
> -static void vkms_crtc_atomic_begin(struct drm_crtc *crtc,
> +static void vkms_crtc_atomic_flush(struct drm_crtc *crtc,
>                                    struct drm_atomic_commit *state)
> -       __acquires(&vkms_output->lock)
>  {
>         struct vkms_output *vkms_output =3D drm_crtc_to_vkms_output(crtc)=
;
>
> -       /* This lock is held across the atomic commit to block vblank tim=
er
> -        * from scheduling vkms_composer_worker until the composer is upd=
ated
> -        */
> +       /* Keep event handling and composer_state update atomic for vblan=
k. */
>         spin_lock_irq(&vkms_output->lock);
> -}
> -
> -static void vkms_crtc_atomic_flush(struct drm_crtc *crtc,
> -                                  struct drm_atomic_commit *state)
> -       __releases(&vkms_output->lock)
> -{
> -       struct vkms_output *vkms_output =3D drm_crtc_to_vkms_output(crtc)=
;
>
>         if (crtc->state->event) {
>                 spin_lock(&crtc->dev->event_lock);
> @@ -191,13 +181,11 @@ static void vkms_crtc_atomic_flush(struct drm_crtc =
*crtc,
>         }
>
>         vkms_output->composer_state =3D to_vkms_crtc_state(crtc->state);
> -
>         spin_unlock_irq(&vkms_output->lock);
>  }
>
>  static const struct drm_crtc_helper_funcs vkms_crtc_helper_funcs =3D {
>         .atomic_check   =3D vkms_crtc_atomic_check,
> -       .atomic_begin   =3D vkms_crtc_atomic_begin,
>         .atomic_flush   =3D vkms_crtc_atomic_flush,
>         .atomic_enable  =3D drm_crtc_vblank_atomic_enable,
>         .atomic_disable =3D drm_crtc_vblank_atomic_disable,
>
> ---
> base-commit: 9d3951739d71e676a1be144df83b6e3fcb6ef78a
> change-id: 20261218-vkms-lock-scope-77f74f231121
>
> Best regards,
> --
> Oarora Etimis <oaroraetimis@gmail.com>
>
