Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE6EE606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 08:34:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0sPRTMMk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F15F910F287;
	Tue, 22 Dec 2026 08:34:47 +0000 (UTC)
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com
 [209.85.210.170])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BCFB610F84C
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 17:23:49 +0000 (UTC)
Received: by mail-pf1-f170.google.com with SMTP id
 d2e1a72fcca58-8e8253e8cc1so1988172b3a.1
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 09:23:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797873829; cv=none;
 d=google.com; s=arc-20260327;
 b=FK0lG4q1T3tgVF4Lfp45iM3MrwZRA0V0NHaKuMGSyJyFeINEnVAbKBqZdwpzB8TJOO
 OJ4jfMMDmgCTmQVSCHiv68w/WyD9yZAZjEXasudtXaof8qb1HM0TQWJvcTZ8cu2tj0pz
 PR+hm8nkvqWf+XsFygsUcaukS2hzGggN5RpLc8YnWa4lOARrDpvWRQLRHlYCIQbaVTx4
 6f2chhnilGcUsjbJRuA67NYcqo8u+RGNMytSYyjXEkeiamtYo4FlaTL/A0eH/ewjYKjG
 /wp4a6XesWqJtP8Hu+WGKEYGNRd/E+3HWHsGDKSK3Tlee3DkRIjXwh4Zffj162RnlLRn
 yfFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
 :from:dkim-signature;
 bh=vLzza1SSoJq+vmoOF//bnBWjy8Q0QTn0f7iqffrSMIU=;
 fh=K+xdoPXhN1DBdCpkR0vFvGydr7FtqeUJ7lvauLQf0EE=;
 b=Lg0koiqyJpR3Ctt9isFVgLbeSrGxKbVFiM/duOoWR4eLC71MFBlr1cKQ+oq8pjMpP6
 XwNlPpSqrP9KxnCTg85LEPIfyOKZoXUspYMzmaJlCV/HWEIQc53Ndf1MKOZnsALpqwZq
 Xby1xBSpPOLbQDNK7tMNt4iNXMqQVV8U7JsWVThUPim3vtYnMKwBrFFgREO+yC3Dn3TV
 Y9VKSV9WwtZJUKmtOX/cjor0pwECJM3GwdTrz+Ye4k5AR0Dsj6TJU1CCzgmtSPXkwBTS
 nrxEoGkC70CwBVh8P8p8ABHxd5D2O43CN3OUnFx/jbe5J+xEAWbTd8b4spMN5HOedzyk
 Wlrw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797873829; x=1798478629; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:mime-version:references
 :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=vLzza1SSoJq+vmoOF//bnBWjy8Q0QTn0f7iqffrSMIU=;
 b=0sPRTMMktNRQWDRCRagy3Vb2loHZLI2IPusjjiVZKRc1JfcofES6YhvM8fZy2A/KfZ
 RCzJ8+xQPnWi6uewK9EKR8MfjXdHWCmVXAOuMMBlLkcctHCSKA9thEdp+y+2MbPTJ9DM
 3zMB1ZnxITPMvQCbfCwb85v8XBZn1hGfJVJsyUsIiq2Kp0i6Vgjv7l8RagIwIVQYIqh3
 Tl93UF8A+uZJVugZI1b2eE4XKOCi8gpPRpEEXNXyCJxV0x4akEL0ZLOaaRkyhuS9CzFG
 VQxfgsx7fN38oY0YKzjBTPnNYTI1Iz8g3LOs0tS+mnB4NcJPsKNFbzvfTOLlZ96sawjQ
 hzHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797873829; x=1798478629;
 h=content-type:cc:to:subject:message-id:date:mime-version:references
 :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vLzza1SSoJq+vmoOF//bnBWjy8Q0QTn0f7iqffrSMIU=;
 b=o2dJuGLatpJSQ4VngfUDPe5bXJgPtwMyAS46C/BL97XADUBHGx8idZUzioiiW8Hyx5
 +z17YOpg44gkI5DM2WAAKyxWDMy+hGB8sypMCjM2aa5Ast0xDrK1rAew2E8i2KENCh3T
 OZYX9+cfy/ENAvSxN9EjWRAtDgJ5sqzNMWjByfzDolvyEGGVbFcLthXHO1euragfSGok
 3AJ2ZHdRIZh0UBMmzvqLlEMuWmB14dTN+7BFLKzxnblcN+pFmOouAEXj1ivDeTEpcPz2
 Z0UTOZTyld2vV98VkVnpAqsJwxoI27h57KfOOQ9G5H5ZhvoOOQelkjGYgt+YZA4rX2Nw
 iD9w==
X-Forwarded-Encrypted: i=1;
 AL+hErF2R2/l4D5BW/JmH4IyXFM3V8mHVO0TkEZ6ZtC7nTsdu0RomjFQ3adtt4dI+th0cxa19wXBixLsRbg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE/Oi/5sOBo7J/L7E+WZMHF/ScYW5n5EnY13c/gTuIxZpH3LxQM
 5IDt7hLHWcgyw4ztwxmzOlQVwebzUbYhRB/J35U16Htt3MiEXv2LgWOydloinMVMe5KxH+SymRw
 MoG5uRHRP9eqMA3yPgLfLVYzQfQ9itg0=
X-Gm-Gg: AZFdTZfk/nnYdSSuUS+yRawz95ovoO4i9PLkejk7nHpo/lNgkxn0Z6uonqVslxxzIVG
 jhUIHzi7EF6ycjNosnsx54ju25KzHdFDOfAdE1YS5mHCJkxfLVZ9sZabKkVqgJ7PNi+4doD09fe
 ZrwrPkIVQ06Gb9ynEv8MspKOrwv8wwDp8NyhPrlSXqZRTwPgCzaHuy+OV2jGvjgS9cVWRvBwpe+
 5LEncI8Uc+zlRQ1pEFi72AkgDuvI/BL0GqnSEuQ9IYKo5Yhk8UXZ69tdayIHCawT6IrfhKs9csy
 9PwP6MReQpSDATXYRHyrB8jriuXYVe7fM53zitNerLHDRiHvhLcb33MrCaMpi1gwPpLft+heDxw
 zqWkFZLVBPyyz8rne5O0MeCybEqncJvMFL7CI7DmkfT8k98tr2QNxUDh61V5YSjFc8s6E648aZq
 NB9pXAlWbGQD3DoHXsEnOgJTkozkWiSdnGzJLrtFBmalcCpm+utoRWjg==
X-Received: by 2002:a05:6a00:298d:b0:8f2:3438:5b3d with SMTP id
 d2e1a72fcca58-8f24610fd3fmr5421465b3a.43.1797873829006; Mon, 21 Dec 2026
 09:23:49 -0800 (PST)
Received: from 138594053405 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 21 Dec 2026 09:23:48 -0800
Received: from 138594053405 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 21 Dec 2026 09:23:16 -0800
From: John Mehawej <john.mehawej@gmail.com>
In-Reply-To: <cover.1797587418.git.j@gnu.org>
References: <cover.1797587418.git.j@gnu.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 09:23:48 -0800
X-Gm-Features: Aa3M54rGEn0FDXHzMr54ZiiW8GocEEMdjN2Psd65TDLIh9qT_nVtUu_AFZHb_Tw
Message-ID: <CAEdMny4jeDAGhB5UtRn=pt7bfdL2KnA4dLgbub3kvBB0GteFSA@mail.gmail.com>
Subject: Re: [PATCH v5 0/3] drm/fb-helper: Keep blanked outputs off across
 restores and pans
To: Anush Veeranala <j@gnu.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 Helge Deller <deller@gmx.de>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Scott Wells <gscottwells@protonmail.com>, 
 dri-devel@lists.freedesktop.org, linux-fbdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org
Content-Type: multipart/alternative; boundary="000000000000edd3960663281eb4"
X-Mailman-Approved-At: Tue, 22 Dec 2026 08:34:16 +0000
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
X-Spam-Status: No, score=-5.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000edd3960663281eb4
Content-Type: text/plain; charset="UTF-8"

Hi Anush,

I tested the v4 version of this series, backported to 6.18, on real
hardware.

Setup: Haswell i5-4210U laptop, i915, eDP-1 only, text console with
consoleblank=300, serving headless. Jellyfin VAAPI transcoding opens
/dev/dri/renderD128. Closing the last render fd ran the fbdev restore
and relit the blanked panel. fbcon still counted the console blanked,
so it never re-blanked, and the lit pipe held the GPU awake.

Before the patch, closing the last render fd relit the panel,
bl_power 4 to 0. After the patch, same test on 6.18.68:

- Closing the last render fd: panel stayed dark, bl_power 4. The
  restore still ran. The log shows drm_client_dev_restore
  returning 0.
- Unblank still works. A console poke lit the panel, bl_power 0,
  and a forced blank darkened it again, bl_power 4.
- Real trigger also passes. A Jellyfin VAAPI transcode ended with
  ffmpeg closing the render node, and the panel stayed dark.

The backport only moved the files. v4 targets
drivers/gpu/drm/clients/drm_fbdev_helper.c. On 6.18 the same code is
in drivers/gpu/drm/drm_fb_helper.c, and every hunk applied with the
same context. I have not tested the v5 split itself, including the
fbcon blank-state patch and the oops_in_progress check.

One request: please consider Cc: stable. My server runs the 6.18
stable series, and I am carrying a backport locally until the fix
reaches it. The bug is old and the change is small, so it looks
like a good stable candidate.

Tested-by: John Mehawej <john.mehawej@gmail.com>

John

--000000000000edd3960663281eb4
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Hi Anush,<br>
<br>
I tested the v4 version of this series, backported to 6.18, on real<br>
hardware.<br>
<br>
Setup: Haswell i5-4210U laptop, i915, eDP-1 only, text console with<br>
consoleblank=3D300, serving headless. Jellyfin VAAPI transcoding opens<br>
/dev/dri/renderD128. Closing the last render fd ran the fbdev restore<br>
and relit the blanked panel. fbcon still counted the console blanked,<br>
so it never re-blanked, and the lit pipe held the GPU awake.<br>
<br>
Before the patch, closing the last render fd relit the panel,<br>
bl_power 4 to 0. After the patch, same test on 6.18.68:<br>
<br>
- Closing the last render fd: panel stayed dark, bl_power 4. The<br>
=C2=A0=C2=A0restore still ran. The log shows drm_client_dev_restore<br>
=C2=A0=C2=A0returning 0.<br>
- Unblank still works. A console poke lit the panel, bl_power 0,<br>
=C2=A0=C2=A0and a forced blank darkened it again, bl_power 4.<br>
- Real trigger also passes. A Jellyfin VAAPI transcode ended with<br>
=C2=A0=C2=A0ffmpeg closing the render node, and the panel stayed dark.<br>
<br>
The backport only moved the files. v4 targets<br>
drivers/gpu/drm/clients/drm_fbdev_helper.c. On 6.18 the same code is<br>
in drivers/gpu/drm/drm_fb_helper.c, and every hunk applied with the<br>
same context. I have not tested the v5 split itself, including the<br>
fbcon blank-state patch and the oops_in_progress check.<br>
<br>
One request: please consider Cc: stable. My server runs the 6.18<br>
stable series, and I am carrying a backport locally until the fix<br>
reaches it. The bug is old and the change is small, so it looks<br>
like a good stable candidate.<br>
<br>
Tested-by: John Mehawej &lt;<a href=3D"mailto:john.mehawej@gmail.com">john.=
mehawej@gmail.com</a>&gt;<br>
<br>
John</div>

--000000000000edd3960663281eb4--
