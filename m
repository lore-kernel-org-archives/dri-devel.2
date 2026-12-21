Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EA6B606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 08:35:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=peoNmLx7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BB90110F82C;
	Tue, 22 Dec 2026 08:35:34 +0000 (UTC)
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com
 [209.85.210.171])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5F11A10E308
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 14:30:28 +0000 (UTC)
Received: by mail-pf1-f171.google.com with SMTP id
 d2e1a72fcca58-8b271e573adso1861306b3a.2
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 06:30:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797863428; cv=none;
 d=google.com; s=arc-20260327;
 b=sfW2vKAcxUAzcs0268JHFFB7/HP4jHjweovyo7Gi4ZufsZZMCXokELkZo+idAbeewQ
 bYjruPH+9pqiuWSowYzYS5mpAjKSFW2/RfQSkvmIx32R/OeUHGeVr0+VGEGzZ552AvNq
 F3EyRTytqlB9Pvk/JHu21oF/j4q3z8idmoLmRwVw6eTebAdNR/899p0AVnzegSSR/8SE
 dvtF6+exbTGr2KRxxt9Cz3olY8rCDsvr1hA4fhtPXQb+Dslc8OCm9ECc0N/+2cHSe51P
 CX/l96aosP2VBIkiP8qgOmU+uUeeeBbtmKzlcRNnOzraoyogL8Bbw68P8545VrH3DYA2
 jrcw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:references:in-reply-to:from
 :mime-version:dkim-signature;
 bh=Z+dEDaNwSc203b2QaM8nslnVXH6Rcy8I55eIINSBaCE=;
 fh=1h0TZodHCVUqOmKHOGtTHFipvUywKboRdQGY98onCos=;
 b=JIfDWw/U8tzZYDNHJpacXva2VZsriQ1mdbIrMVizXioKnPg5GTU+1ly7A/3y6ucKnH
 0N6xDrd/KQ8FILYnziBO4hPfENuO5F4bc2ehSfVxFct1yUwYCecXVthpx7Ss3bfLaD0z
 ZJcouwNHhgPbQHbY1keGg70eOUfhq+w8TqbPPqFP5f7hQ1Q4z7jnB636gwvvgIqnkLPT
 8jKTO0uaTMzRqoMTOebGqKt9fnB2Eg82rv7sFwWM8vStpoODDNEvZGENEZeDAFY+2Q+x
 /vad5Orlt+A2/jizRHMLG06TUlH9x/viVzBg1qo5Mx157XWZAa9fdjxbmmCOo8mD/I2A
 DHUA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797863428; x=1798468228; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:references:in-reply-to
 :from:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Z+dEDaNwSc203b2QaM8nslnVXH6Rcy8I55eIINSBaCE=;
 b=peoNmLx7M/5AMoE18zp6cPww8T9UyRES8iwuN8NjnzzwcXt/WIrBE9ZrzubKTnlDGR
 6M0R3FVGF0/USBIZ+NwuY97sZ0Qyj3lKlonHVaMn+OkXjxyWoaNs+cLfvjPZ6Nn66rrx
 l25uPhd7hU606Bnb4TigJ8dNsKjAGTeIAEQyoNwnvBQL22hCnR3VzDfsJd8tbzMEinYd
 cjJNZJQjgOk6cHzkOmU1pHweWMk7OKKrUfK3UD+itSLBaseZ27IdsOE3/WGQVRPw8K7b
 7drJOIco8NuN0Th/bxfk6arRXKgZrttll+X8AI550mYyAKpmQ8Uh8YXFIyUFiXwXtMLV
 nBbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797863428; x=1798468228;
 h=content-type:cc:to:subject:message-id:date:references:in-reply-to
 :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Z+dEDaNwSc203b2QaM8nslnVXH6Rcy8I55eIINSBaCE=;
 b=U7e5Z30iUK17fN0DgvPygX85BBOMKZR2ccOuWDw7cLlKX6QI+4QwGr+1tVdhAPz4Pe
 axmcBkK2tfaXPE/L6u06d+Xooj56LotF0PZzNkP5lLNaJhOd20qFh448Liu0F2fwRYvY
 1fDEBnPbbZdXJN1eB5SGqRdI6WpgffCOASMIcIr1O/hmni/UglDdaklCnThhVSDyVnyS
 H4dyoZ7Xw+oztIO2i99etl6jkfHCFSdWUsyCqFDFUNxtpPVrIvdqXquHgy6JMZlV0WLR
 WxLNxPU4ktzFuLI+wY1KhMnH97JZXIasxHApNbeNeScs7LTRDToYIcwzJvEsuD6l9vqb
 SmLg==
X-Forwarded-Encrypted: i=1;
 AL+hErGG4K67Pvy8U2o8goC0PuduRuIftna+++avcEtdtAHs4P60D/7NpfyAJAH+y3DvjtgmnM4yD7bb03Q=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFRbi3k9x2fMfQVwtZocPSRUZOnaTHXXnlZNWDwtzTKRX3eANzc
 g+X76VsPHAaKvdq2JqX1iGQUQ2afUikSsRzQ79xY/Zw6dLc8C74LEuK8fF4O43AIkzvS7/QtVl8
 6URuBYv02WHCPR3KY49chI1PSW8rvJYY=
X-Gm-Gg: AZFdTZearldnyK9ghVyeBOoka3skSXNNHv+wJkGvcWUaN+CoEhkaUB9/0Du8z3RQb7K
 JGn7eCyBhAq6zRPMgxDuIBTskdMh42MNJG2n2MCTGJowfVpuMSnzTj6f5J1UDLo8CIkU264/vOz
 TIs4Y2O7elT0FRq7FpkgqRT8YcDvtwRRKhfXY+IH9isL2bLGLwFkU2nflPIfCy6iFNhv7AG3Sfl
 0fFimrKb/fAxMIDBc/ltQK4gwFGwy38dNMnyfX8nMZHSV04TtKpICJ3ZeEsXgLqIi/21Om+nk1x
 otch8Fm+pgjarSCkE23rVnFNRA1NC7fZ8UUey2eo8RkhZyFf2d/OoqLjqzHwwtbNP3cp9y6Q9kD
 uqzPC2gE3afGCgn1VIT2E5StNDf3OGtvW4NBpv14714Lpkc4MHKCQnxx7RWaZh+Y5Ni3Mtzh53u
 V6JetV4g+KeoLCWsxGhCqSVuEG8DCnRd0QNJbBqlT0H1pJGcy7
X-Received: by 2002:a05:6a00:2e26:b0:8f2:3ad8:43dc with SMTP id
 d2e1a72fcca58-8f246d4295cmr4967903b3a.24.1797863427712; Mon, 21 Dec 2026
 06:30:27 -0800 (PST)
Received: from 138594053405 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 21 Dec 2026 06:30:26 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Received: from 138594053405 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 21 Dec 2026 06:28:57 -0800
From: John Mehawej <john.mehawej@gmail.com>
In-Reply-To: <39dd7f51-4d9d-4c94-a4f7-65705840272c@suse.de>
References: <39dd7f51-4d9d-4c94-a4f7-65705840272c@suse.de>
Date: Mon, 21 Dec 2026 06:30:26 -0800
X-Gm-Features: Aa3M54pOq6-4toQ0i12CL8PMwgcIJQ9R4GEfmVUIL9YozhACGQQiyxiho1uU34A
Message-ID: <CAEdMny5YvE4Ozg2Nb=9RpxjnVs_3CqS7VBX21cnT0JmvA8N+5w@mail.gmail.com>
Subject: Re: [PATCH v4] drm/fb-helper: Keep blanked outputs off across
 restore, hotplug and pan
To: Anush Veeranala <j@gnu.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona.vetter@ffwll.ch>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org
Content-Type: multipart/alternative; boundary="000000000000f6ace5066325b2be"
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

--000000000000f6ace5066325b2be
Content-Type: text/plain; charset="UTF-8"

Hi Anush,

I hit this on real hardware and tested a backport of v4 to 6.18.

Setup: Haswell i5-4210U laptop, i915, eDP-1 only, text console with
consoleblank=300, serving headless. Jellyfin VAAPI transcoding opens
/dev/dri/renderD128. Closing the last render fd ran the fbdev restore
and relit the blanked panel. fbcon still counted the console blanked, so
it never re-blanked, and the lit pipe held the GPU awake.

Before the patch, with the console blanked and the GPU suspended:

- Holding one render fd open while opening and closing a second: panel
  stayed dark.

- Closing the held fd, the last close: panel relit, bl_power 4 to 0.

After the patch, same test on 6.18.68:

- Holding one render fd open while opening and closing a second: panel
  stayed dark, bl_power 4.

- Closing the held fd, the last close: panel stayed dark, bl_power 4.
  The restore still ran. The log shows drm_client_dev_restore returning
  0.

- Unblank still works. A console poke lit the panel, bl_power 0, and a
  forced blank darkened it again, bl_power 4.

- Real trigger also passes. A Jellyfin VAAPI transcode the next morning
  ended with ffmpeg closing the render node, and the panel stayed dark.

The backport only moved the files. v4 targets
drivers/gpu/drm/clients/drm_fbdev_helper.c. On 6.18 the same code is in
drivers/gpu/drm/drm_fb_helper.c, and every hunk applied with the same
context.

One request: please consider Cc: stable for v5. My server runs the 6.18
stable series, and I am carrying a backport locally until the fix
reaches it. The bug is old and the change is small, so it looks like a
good stable candidate.

Tested-by: John Mehawej <john.mehawej@gmail.com>

John

--000000000000f6ace5066325b2be
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Hi Anush,<br>
<br>
I hit this on real hardware and tested a backport of v4 to 6.18.<br>
<br>
Setup: Haswell i5-4210U laptop, i915, eDP-1 only, text console with<br>
consoleblank=3D300, serving headless. Jellyfin VAAPI transcoding opens<br>
/dev/dri/renderD128. Closing the last render fd ran the fbdev restore<br>
and relit the blanked panel. fbcon still counted the console blanked, so<br=
>
it never re-blanked, and the lit pipe held the GPU awake.<br>
<br>
Before the patch, with the console blanked and the GPU suspended:<br>
<br>
- Holding one render fd open while opening and closing a second: panel<br>
=C2=A0=C2=A0stayed dark.<br>
<br>
- Closing the held fd, the last close: panel relit, bl_power 4 to 0.<br>
<br>
After the patch, same test on 6.18.68:<br>
<br>
- Holding one render fd open while opening and closing a second: panel<br>
=C2=A0=C2=A0stayed dark, bl_power 4.<br>
<br>
- Closing the held fd, the last close: panel stayed dark, bl_power 4.<br>
=C2=A0=C2=A0The restore still ran. The log shows drm_client_dev_restore ret=
urning<br>
=C2=A0=C2=A00.<br>
<br>
- Unblank still works. A console poke lit the panel, bl_power 0, and a<br>
=C2=A0=C2=A0forced blank darkened it again, bl_power 4.<br>
<br>
- Real trigger also passes. A Jellyfin VAAPI transcode the next morning<br>
=C2=A0=C2=A0ended with ffmpeg closing the render node, and the panel stayed=
 dark.<br>
<br>
The backport only moved the files. v4 targets<br>
drivers/gpu/drm/clients/drm_fbdev_helper.c. On 6.18 the same code is in<br>
drivers/gpu/drm/drm_fb_helper.c, and every hunk applied with the same<br>
context.<br>
<br>
One request: please consider Cc: stable for v5. My server runs the 6.18<br>
stable series, and I am carrying a backport locally until the fix<br>
reaches it. The bug is old and the change is small, so it looks like a<br>
good stable candidate.<br>
<br>
Tested-by: John Mehawej &lt;<a href=3D"mailto:john.mehawej@gmail.com">john.=
mehawej@gmail.com</a>&gt;<br>
<br>
John</div>

--000000000000f6ace5066325b2be--
