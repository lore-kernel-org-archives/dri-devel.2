Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13D13606A321
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 08:08:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xRFEPUrs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7AA7B10E05F;
	Sun,  6 Dec 2026 08:08:08 +0000 (UTC)
Received: from mail-oa1-f45.google.com (mail-oa1-f45.google.com
 [209.85.160.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B714010E05F
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 08:08:01 +0000 (UTC)
Received: by mail-oa1-f45.google.com with SMTP id
 586e51a60fabf-4d113bb814eso1989491fac.0
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 00:08:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796544481; cv=none;
 d=google.com; s=arc-20260327;
 b=LYuspjDIExU81XhQ+t/JLdmz2eotUASKx13U/JIaSi1DGqNuxiGXcAeZ7PcCTVlH/8
 cAX4Zif0AFzpGgxW/oX+oD+GzHDurOVNcAAEDxhXoSFI363+mOjgdUqahRaiTxEiypKH
 LnozpFmnwMhh1hMYToMZ5BHK1nNgC4WwAVprVLccWTfKORrXy3lalYzNUvkrJ8Nt0C0a
 BCEGMClgXRn3m7Gokq1pzD8KFAMSajNrpix4pLWImKMP+5UbA/OqIpQy4735Pj9Nrrl9
 wQG6I1bpoNRZDlCCXweuO4Tyigo/VI8tNI83Y0NaVeM1I0lliRUJiRMggTgmN53faGPD
 4VwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :dkim-signature;
 bh=p9y1+EpF95Sqt8uyDjCZLtb7Ybx+pO0rFiFQeJW0WSI=;
 fh=rdVGboUKQTe2PQPC07+N7izNoR5Mh+KRwIz2BQB2NMY=;
 b=D+L/ENb7yZPkE0OIgy92qd8xNGww4lfOQ8n887Zo9HFrVwxqZ/iYOVbjpY33Z6AtAa
 Ztd0vYdOVzi/9vX9OufM35l+M/kW9g5Wq6sqHmQhvCNc/V3SVQ9Sg3Bx4OQiUesjHX6b
 bzEkMUqsD5kl+56OdYRPXo52Ctv+o+5FOTjVRTlODYryihLQglAk8ve2uFszcygVY8Ht
 37c8XMtHPn2hb1XMZLQKl4JDZmgBd5aEUy5ub7d0wQk+MEn7EI9PJQyeFIGZX0gOc4Va
 hZsFwYvX+85HyOCSOrBlm47Wo959ReeuJFbSnn9RxqTRzzAHmqEVs5qiCafXhOAcxw9q
 8AXA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796544481; x=1797149281; darn=lists.freedesktop.org;
 h=content-type:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=p9y1+EpF95Sqt8uyDjCZLtb7Ybx+pO0rFiFQeJW0WSI=;
 b=xRFEPUrsphvm6/OPqWW+DEeG4eU7d/BNzBJ02ZYpIl3cxDHzL1+2bFXE+IUaBXcdVy
 tADxO58k5t6eu1DQa2iP7qPPwsXdxaFyU468APQ/5PlLrLSC80SzTbG6dc5WDnx+qtNU
 twej3ES8hlhmOAA8+ahXwQV19F3F069LvAfteETJK5PBEE8SG7udNlOM1ZQXpwUtk+FH
 dySv67+SRXiXkCjV/qb5JCl9EXU5uevfRGWBvxmFoPdphIrF6yJ/mujB9cmipv5MIORO
 Lqf7i+xTdo5nlrIxzH7Or95KNx14Iluiycn1jSPfn3tPa3jdPRAPfYWJosUYr8plsT2i
 IlKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796544481; x=1797149281;
 h=content-type:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=p9y1+EpF95Sqt8uyDjCZLtb7Ybx+pO0rFiFQeJW0WSI=;
 b=GFVZ2vX4QBINLf0Db9lxw9dm89C2XM17H8K/er4ZVdtoOHAdk7MGsm1oqSKD9xTp2V
 tBXemOc3n8kLDhnUSRjUnnNeou/NxN0JoJtiMwItDnxt5oM4lPA5QsymlS2lrUBoqVIS
 XDy7qkYPa65AsJcidqYPhMNS7howfw4rML2brgXi3PWVEIvguQTvdMgFNfTwJu1+8jy3
 6LnRgcMB7bU+CycZfBnSwZnfX3PX+LPZpK7mCXQK/lS2iF9bJ5wp/SV3SyNwMSBrT8Gj
 GE+PBT+MYDLtGkmGLIPza/475DdMzKA3vyqHOhYdM0EPWB+4vZH1HnGqZFoT4R0Fa6z2
 /ymQ==
X-Gm-Message-State: AB4q+uHV/+K4pSYHUKBBysGzAj+L3DbRo0+S5LTFTZPo0zYxQpSvwCvz
 mY86vlWioptEwVNNaysKfJm38zGdlIzdouJSTR7Zfj3CAtCS8niEKzUbdddv83IY3/B5/h8kXGg
 YuLQ9qscnG/mDGyHkRUqCU9lEeoMAExYndcw8oRo=
X-Gm-Gg: AZFdTZe4QbPjwixFuBB4W3PcLUWUZQ8XRDhApSMikNUmn0B3nhhbEbW81XywDYR+Cya
 KCQ5P/uoMM2kSqQx9Zsb7uBa/iSjaQbe9QpC9IUPNF7HL+mKV7ZX641ODv9wyDAWqb9ax3Mp5K/
 qYBC4+jj9jR/izkeGgXwNkeWW3vVeBpgeKzvBd6rsvx2kzIX3XHza+1tpBeZXdg5N0WlWCe833H
 U1J2rahIQT013DJnkFS+d8zWpq4V9BRIDFBPipiFrcHXNlnQl/Ar0W5OnfUGtqOcUCP7JkQV7qS
 Qr2EOScLGnrNYELxNdIj8OUPdV00rhZAT82lCq5RIT5Fnma+vd42A7qkKCzQ9F8PfPW6fvx6P8f
 Fw/eVrZP7K+wybWFbgioL6K0dP+ncb3oHPAaTYJrUX4sRQSYeS9V7wdscI3eiHVMegLv6yECN5s
 h1gWz/Z2b3Z6HhROy7wb6gJ8aGSp4RQLP1SXnkp4zOVR0txcV8JBIY
X-Received: by 2002:a05:6870:b013:b0:490:d828:a7e5 with SMTP id
 586e51a60fabf-4e0e18d43bamr6767708fac.30.1796544480730; Sun, 06 Dec 2026
 00:08:00 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261206080229.102629-1-hjf3108@gmail.com>
In-Reply-To: <20261206080229.102629-1-hjf3108@gmail.com>
From: Jie Feng <hjf3108@gmail.com>
Date: Sun, 6 Dec 2026 16:07:24 +0800
X-Gm-Features: Aa3M54ohSVDMisgca_2H3ae562TIKW5VM2uu-ockuYMQp8q2rz3iHczAQryu2-g
Message-ID: <CABOQOSVJ=gmiSNMsAR_-BLTcd1OC7M96oQ6vtJCYBJ6H8=LQdw@mail.gmail.com>
Subject: Re: [PATCH v3 0/4] drm: Add MacroSilicon MS912x/MS913x USB display
 support
To: dri-devel@lists.freedesktop.org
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Ignore this version, I picked the wrong patch for 1/3, so additional
things meant for another patch were inside.

On Sun, 6 Dec 2026 at 16:02, Ho Jie Feng <hjf3108@gmail.com> wrote:
>
> From: Jie Feng <hjf3108@gmail.com>
>
> This series adds a DRM/KMS driver for MacroSilicon MS912x/MS913x
> USB display adapters. These chips are commonly found in low-cost
> USB to HDMI/VGA adapters.
>
> Chip support:
> - MS9120 to MS9125 (USB 2)
> - MS9132 and MS9133 (USB 3)
>
> The four patches add:
>   1. XRGB8888-to-UYVY conversion helper.
>   2. Register access and connector support.
>   3. Atomic modesetting and USB framebuffer transfers.
>   4. Kconfig, Makefile and MAINTAINERS integration.
>
> The custom-timing support is based on MacroSilicon's GPLv2 Linux
> driver.
>
> Tested on USB to composite, VGA and HDMI adapters, covering both
> USB 2 and USB 3 devices.
>
> Changelog v3:
> - Replace the USB transfer worker and vmalloc frame buffers
>   with eight URBs that send the frame in whole-row chunks using the
>   DRM XRGB8888-to-UYVY helper. Send the frame trailer in its own URB.
> - Clip damage to the visible source and use scanout-relative offsets.
> - Align updates to whole UYVY pixel pairs.
> - Let DRM core provide fallback modes when neither EDID nor firmware
>   timings supply a mode.
>
> v2: https://patchwork.kernel.org/series/1201949/
>
> Changelog v2:
> - Reject custom timings with odd active widths for packed UYVY output.
> - Mark only one timing as preferred
> - Keep rects for UYVY conversion even width
>
> Ho Jie Feng (4):
>   drm/format-helper: Add XRGB8888 to UYVY conversion
>   drm/ms91xx: Add register access and connector support
>   drm/ms91xx: Add atomic modesetting and USB framebuffer transfers
>   drm/ms91xx: Add Kconfig and Makefile integration
>
>  MAINTAINERS                               |   7 +
>  drivers/gpu/drm/Kconfig                   |   1 +
>  drivers/gpu/drm/Makefile                  |   1 +
>  drivers/gpu/drm/drm_format_helper.c       | 102 +++--
>  drivers/gpu/drm/drm_format_internal.h     |  19 +
>  drivers/gpu/drm/ms91xx/Kconfig            |  13 +
>  drivers/gpu/drm/ms91xx/Makefile           |   9 +
>  drivers/gpu/drm/ms91xx/ms91xx.h           | 210 +++++++++
>  drivers/gpu/drm/ms91xx/ms91xx_connector.c | 253 +++++++++++
>  drivers/gpu/drm/ms91xx/ms91xx_drv.c       | 497 ++++++++++++++++++++++
>  drivers/gpu/drm/ms91xx/ms91xx_registers.c | 393 +++++++++++++++++
>  drivers/gpu/drm/ms91xx/ms91xx_transfer.c  | 257 +++++++++++
>  include/drm/drm_format_helper.h           |   4 +
>  13 files changed, 1740 insertions(+), 26 deletions(-)
>  create mode 100644 drivers/gpu/drm/ms91xx/Kconfig
>  create mode 100644 drivers/gpu/drm/ms91xx/Makefile
>  create mode 100644 drivers/gpu/drm/ms91xx/ms91xx.h
>  create mode 100644 drivers/gpu/drm/ms91xx/ms91xx_connector.c
>  create mode 100644 drivers/gpu/drm/ms91xx/ms91xx_drv.c
>  create mode 100644 drivers/gpu/drm/ms91xx/ms91xx_registers.c
>  create mode 100644 drivers/gpu/drm/ms91xx/ms91xx_transfer.c
>
>
> base-commit: b5a1ab58fb6535064d79c26f3d53936e88769339
> --
> 2.55.0
>
