Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC64F606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 08:34:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lb66wych
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 18DF010F446;
	Tue, 22 Dec 2026 08:34:48 +0000 (UTC)
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com
 [209.85.210.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EF1FD10F896
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 17:29:34 +0000 (UTC)
Received: by mail-pf1-f174.google.com with SMTP id
 d2e1a72fcca58-8e18ee32ab6so2145514b3a.2
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 09:29:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797874174; cv=none;
 d=google.com; s=arc-20260327;
 b=T4ZJZHeCYoFVOx0JLVoBwnW0qClx16m+wAaQ9yaobYOIHmaRtBQgnIPlvVuL6Jmrfp
 2capOmDXUcHm7dykBM8tY6gsQnvUGeM2IWYJ+/BzFLU4LTOd8K+ndfS6hhV0kIemWhzg
 PwBsF7TO9PsBGipfqeaKzn9WW/ryA2cR4FEW2SN0iPO4CTrkwtE4+9hS/tbMMXiL3IVr
 3N6Vnn3uM97QEqg4wjsTx5/Zmv/ViwM/OhkQ918gyODtQDaYXl/qDgro6uB5DkFWr4B3
 V/5OO9/22XROoRIXHT2FjCSEhEAzHPU1ughSB+rIprCM6UiVlriA445hNEoZ3gcNP3En
 nCeg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=/k9NoZgjI82rBQUCjxzB+Fe3q8YvSjYfDc6TO8nB1oU=;
 fh=QhCtblfB0M8YIAJQlTCqElg0F1HIKVLO7U/cVS6gkzs=;
 b=ULoR7KHjvqBa21lFXr/ZZwlAh7eSF3Z8uLGmik2zpLsox8smxdAzPFstrdCggbwvgt
 vlbUTJqHkK5iBQVDYdcwZFxu8loZL0D6IwWw9Le1QDXg2kEX4y5JV5PIa9zlKq1N+1H2
 s45kz5v0P2n/SGNgmxLcNYl7vrOiVHD2RyGeflmtJkOQeWE73nvQgMBLwcX0AXchQ+P0
 yDvS23oihXd8lQx0S1vD0dNeUe+PtwtsnNrrmotUBXD81LPlWy+Doxg0CcZh0mOaH4OY
 662eb7wf2U1ZEd3p6cl2lry4wg0JxtYK0s6XalO+O0M0t9ehXbUZiuhGFx4Qv2Dy+eGI
 rtCw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797874174; x=1798478974; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=/k9NoZgjI82rBQUCjxzB+Fe3q8YvSjYfDc6TO8nB1oU=;
 b=Lb66wychLVDitKZMolOXoA4JNF0y8W+AIfaExqXmcVnECOapjK3qLnDQQ1wqsjg9ZH
 +bcfdLFUfzcp6FonuBYs/AgR1Lvi8pb0zLZz3uQNfYWouNc9QhyXNIkBxPec2vFUGhbo
 wyEwbYYrqE0JaOtp86m96gcYffOnjjhsZeSYhhFNK/IR/h4pUssto3XDT0ixqUycwZ+4
 Y7+JZaNnoUoNXELyfp82iiIE/HWsoCUNM3qVX9fY5xbcKt0LpckkL1psH6uREqEo7B8+
 FTv715hDcjbDWEhxygPuQLnGrVSB+KZijaQYGDl0DESUIJUHrGCwXKTPHVnI34xWQgor
 Ebyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797874174; x=1798478974;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=/k9NoZgjI82rBQUCjxzB+Fe3q8YvSjYfDc6TO8nB1oU=;
 b=ZHs8Hj/c8/ckXxJewbBFYMlpScZumYvpGurPU83TC2ChhHwToC4xvuCz+Sd/VMFLFX
 KleC9m9BNIf7mkuR0rtOWBdvaDm0vPjU0PhGtuSQW5xg8EvPFxhiAt19zHBPFOA3Zc+P
 qF+Vxt9RIcW+fuzYWwSDjmP7HQAFAyb/5jP8ZyyTiLJkrpyG2aemv2XVTjJLpOtQJewN
 EYroN1e0i/g02lF94NkvzSFJguNW0E4lw1XkeRmBprpjUTmtU9njd9FYV9F4bW4dpFFS
 WhNdHMU+kG703JariIp0lsA5ZOoq5nhs4LH9RDcFD6Jd1gFVP7Je2JX0K1XccwfZnTqo
 NbzQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEBnIXaGyTIof2ZGX8ZRvXcY+HGXG6sGTRy0VM4kQTvubcP/ievnz/4YeBTGwGcLudPIpBeLk7MOCw=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFyTsXe++ibDGpKWikvXvupCQHPMACeoWHme2lf9lIZs9M5bhkW
 kESXa/PCNiXhiMCfBrPWnvB7MSXgf4mGUBCYuH49V4PTlphO8PyUVZ3x9r3SgGqUTzDp0wSdBqV
 to8EvM5qUZL9RPHBckWtLh1sT7oociXE=
X-Gm-Gg: AZFdTZfiuFENvhbaqWdwlhyWCrt+KNf4/MgxJ+HzJvRXF6F9EaXiHMljGvGtNMdrvkV
 yutNtlAFjL/Rz/QUi8OOagHg4EK4V7PYdKMEHDsxjna2zIRC1IHONil9Qot95QE85jo8Vag9gx2
 w9gO6Qkukpw+kPEqR9ebjZANLYIu0j3LUE9aYt+j0Burd/jy45ZJUeEH67uf2AdFy3z/QsIw9zJ
 sz0YZEpO/++ZZUq2K4eYugyC1KcoXu8vRJYe+lvlzBcVlQj9CA6i9h11Fx8AWApfue8d7hWkCY6
 zugd3mFeM0ss3NuWwqSEIgxks660zf5DTCGfLFPvti+MjDroIR7gUQiSfw/CF3UwZjlAcLatD6f
 5eN3y0+WZXT/vPLd4Ixu4FHNbILLlJ7ah1MaNYIk0CoTPjytbeIM5bkmEM0W/A0kzcpouMC3g3g
 xv44yp/YzsmE8J494=
X-Received: by 2002:a05:6a00:2d95:b0:8e3:8263:7cd8 with SMTP id
 d2e1a72fcca58-8f246085a39mr6888073b3a.20.1797874174342; Mon, 21 Dec 2026
 09:29:34 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: John Mehawej <john.mehawej@gmail.com>
Date: Mon, 21 Dec 2026 11:29:23 -0600
X-Gm-Features: Aa3M54q6xWAf7XGbAKal4VkbTr2kJePPnO02plkUi8oXMhjGp1gtYMsr9t94kcQ
Message-ID: <CAEdMny6Uonw-scd-vHecywKqhJYrD2tp4T9PerxumzyE7PtWcw@mail.gmail.com>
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
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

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

Side note: My apologies if you received this email multiple times.
I was struggling to send the message as plain text via gmail.

Tested-by: John Mehawej <john.mehawej@gmail.com>

John
