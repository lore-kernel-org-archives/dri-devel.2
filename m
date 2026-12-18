Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77685606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 18:30:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ulptfF1D
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D75131139AB;
	Fri, 18 Dec 2026 18:30:07 +0000 (UTC)
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DB7FB1139B3
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 18:30:01 +0000 (UTC)
Received: by mail-dl1-f49.google.com with SMTP id
 a92af1059eb24-1c00498b961so867338c88.0
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 10:30:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797618601; x=1798223401; darn=lists.freedesktop.org;
 h=in-reply-to:references:to:from:subject:cc:message-id:date
 :content-type:content-transfer-encoding:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=HY/JPS5ceVxiA9n/6awHZDbsrNdvYGE01l+lW0GpO64=;
 b=ulptfF1D/sjyd1S+knKE2hh/PUjYvKTKB3JUYLlob/q6ateusxGg7Ww5nLyMCCw3Qx
 gFQhI/vwZo8WDLQsCUmrX7d3WRJAbnogtQRpVLrV+ljnldnAqaW2XqXSL+xRyLUPBlX4
 rZHg5JEhpXdCwDyMtfrliAMbwQ4NLyl/YUazzlg+v+gwXug/tVj6uiTWw0ECctVKotWW
 zbbpkZNDwnWGS2YA19GoVHDs41sx3hLH05bkGlCwgj2lYGUiLSCzpmKDjIbTvrKHFix/
 bAOZ7Aw+tXp+QeHg769UzY6RfYul1HfoIBkqmLkZeI+SXwlZjhgYSAwlmZmx3KV+4F0i
 7hoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797618601; x=1798223401;
 h=in-reply-to:references:to:from:subject:cc:message-id:date
 :content-type:content-transfer-encoding:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=HY/JPS5ceVxiA9n/6awHZDbsrNdvYGE01l+lW0GpO64=;
 b=Xsxxw0wUHpBW5ZZW+efM/lnSJ6wFDTZRF5hTOI4G0xJGHUQPic5Bz/8qMvmZBzsnsg
 6yFt6IcnEM6llSf352ligE+njzSqtmH3U+0Xa4Hxpm9HmtYOqeD7QvzuqnROlbfosRb8
 ZBsENJiaZEk/DCN19E/XMdd4bv4YiBN0p7W8BFtCrshPh0lLWSOaP2vEXewnGGKX95M2
 Wx0UMmijxdAblpVFdXrH9amqLsMrw/evEC85M0lHhNxFcu6mFQlgdWNElGirZtvL7iKY
 XJaE919373vyT7ieHvDBj1EPic9mFsoKYyzMAV5b3XSU8OLhSngYUSzkztiZEoXHzOUS
 0EWw==
X-Forwarded-Encrypted: i=1;
 AL+hErFi0IRjjrz/Hp7PKqorerOqMcZilcjsZH3tdZtB2uSkBJqnQ+YQAQEgPqtGKdOB7Udu2T5j8tRfzD8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEedSGuEsnT2F5jnjd7WJtRaZ3NXbdbxpfU3Z4FgpQMiQI6McNG
 bKgdeTUy6yh03JT1bGhN87NvCg9EdEVJ48+tG7Jl0CToYEW0qi4Bs1o=
X-Gm-Gg: AZFdTZeCKEOe6mZuAyxiGCREVLWlzB9hcdRB1L/DUaj0pnAYZzLGwjw0ogucQ2tYHee
 R0um7+ZBBziWEPDNzFkTKwrJy6NSjwJE0bUsnQAd/pOnzDnKlG5zr2/nD4+ieS3znZ/GZXy9K2J
 cUzom+FM9M1ojMh3QS4I5TCN5MjxGl6rSC6G6PtsU7edPtSyPUJcVttyOFmgyzFFjOFE3M5qhBv
 cAwKRNtkCA7ZuGs/boFrA9RX1IcKZZrB+6/DOAKQ617QiYItuV9B6wFtPvJhNJm/nUn65vwuRSr
 4BAWkvdfXazpH3hWpa+mobeGgcUgRwWw1SjJZlUDwn+7cSKTe2xKlcevKkLVrP3Ie3WNrYwoEG6
 FCbTQhIFCLoWrfVrCwPbEU3/oQKbRc69zMAbv7TE4UJnpNQ9ucLjPbHcOxtbbTX6SsXKfUdXkQi
 wcR/CRQdjpY6xP7JGWQdz9uKfut03ZzFleFIV+bkDneyhssFfjU3PpLBRrp8nwOYm++liBEheOX
 fDrvP95S3s785gFmskEVi0+Ebf5k2TkNjv1rhlAHwPI6rnMKt1X2J1cCWxSAZ5T472UoSwQYPgQ
 uvr+aiRbhk0UyT4A7AHs0TfdPx6GQqo0PcqbZbZYNVZ0JGe+0NjOK8byhXxjUJYThJpaYL9oRKr
 xhreqA+9SaFRtjJWxStGw1QNOerhHauGYJ4x9rwwxR8Q7RMe8wajUgB1coq7xQ6PLpJI=
X-Received: by 2002:a05:701a:6991:20b0:1ba:97e5:8d82 with SMTP id
 a92af1059eb24-1bc0c203f03mr6159859c88.32.1797618600979; 
 Fri, 18 Dec 2026 10:30:00 -0800 (PST)
Received: from localhost ([186.158.238.108]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b7841a6739sm27426654c88.6.2026.12.18.10.29.57
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 18 Dec 2026 10:30:00 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 15:29:55 -0300
Message-Id: <DNO2LY6LKBKQ.YRQPPQZRNXX3@gmail.com>
Cc: "Brigham Campbell" <me@brighamcampbell.com>, "Christophe JAILLET"
 <christophe.jaillet@wanadoo.fr>, "Jori Koolstra" <jkoolstra@xs4all.nl>,
 "Shuah Khan" <skhan@linuxfoundation.org>, <devicetree@vger.kernel.org>,
 <dri-devel@lists.freedesktop.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v7 2/2] drm/ch1115: add support for Chipwealth CH1115
 OLED controller
From: =?utf-8?q?Nicol=C3=A1s_Antinori?= <nico.antinori.7@gmail.com>
To: "Javier Martinez Canillas" <javierm@redhat.com>, "Maarten Lankhorst"
 <maarten.lankhorst@linux.intel.com>, "Maxime Ripard" <mripard@kernel.org>,
 "Thomas Zimmermann" <tzimmermann@suse.de>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Rob Herring"
 <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>
X-Mailer: aerc 0.20.0
References: <cover.1795008752.git.nico.antinori.7@gmail.com>
 <39277a7a51b0bc59e0aa6ec570e86076b6b64b4e.1795008752.git.nico.antinori.7@gmail.com>
 <xlv1fqvwnp6r.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
In-Reply-To: <xlv1fqvwnp6r.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Javier,

Thank you very much for the review!

On Thu Dec 17, 2026 at 8:04 AM -03, Javier Martinez Canillas wrote:
>> +static void ch1115_prepare_buffer(struct ch1115_device *ch1115,
>> +				  const struct iosys_map *vmap,
>> +				  struct drm_framebuffer *fb,
>> +				  struct drm_rect *rect,
>> +				  struct drm_format_conv_state *fmtcnv_state)
>> +{
>> +	unsigned int dst_pitch;
>> +	struct iosys_map dst;
>> +
>> +	dst_pitch =3D DIV_ROUND_UP(ch1115->width, 8);
>
> I think this needs to be after you calculate the rect? And then do

I think `ch1115->width` is the correct pitch. What is set as `dst` here
is `ch1115->hwbuf` whose size is the same as the panel size.

>
>         dst_pitch =3D DIV_ROUND_UP(drm_rect_width(rect), 8);
>> +
>> +	rect->y1 =3D round_down(rect->y1, CH1115_PAGE_HEIGHT);
>> +	rect->y2 =3D min_t(unsigned int, round_up(rect->y2, CH1115_PAGE_HEIGHT=
), ch1115->height);
>> +
>> +	rect->x1 =3D (rect->x1 / 8) * 8;
>> +	rect->x2 =3D min_t(unsigned int, DIV_ROUND_UP(rect->x2, 8) * 8, ch1115=
->width);
>> +
>> +	iosys_map_set_vaddr(&dst, ch1115->hwbuf + rect->y1 * dst_pitch + rect-=
>x1 / 8);

Here when I set the starting address in the iosys_map,=20
`rect->y1 * dst_pitch` sets the row and `rect->x1 / 8` sets the column.
When a new scanline needs to be processed, adding dst_pitch would move
the processing one row forward in hwbuf.

In the first version of the patch I used the rect width as the pitch and
it worked only when the whole screen had to be refreshed, I noticed it
using the panel directly as a TTY (characters would not show up until a
new line was produced, also the cursor did not blink, I thought it was
normal given the size of the screen). In the first version I tested the
panel using ssh and modetest and I did not notice it.

>> +	drm_fb_xrgb8888_to_mono(&dst, &dst_pitch, vmap, fb, rect, fmtcnv_state=
);
>> +}
>> +

>> +static int ch1115_mode_config_init(struct ch1115_device *ch1115)
>> +{
>> +	struct drm_device *dev =3D &ch1115->dev;
>> +	int ret;
>> +
>> +	ret =3D drmm_mode_config_init(dev);
>> +	if (ret)
>> +		return ret;
>> +
>
> Since you are using shawod-plane helpers (DRM_GEM_SHADOW_PLANE_FUNCS), I
> think you need to allow the max width/height to be bigger. Otherwise the
> framebuffer can't be bigger than the panel size. I suspect things like
> console scrolling with fbcon to not work in this case.
>
> So you need something like the following:
>
>         dev->mode_config.max_width =3D max_t(unsigned long, ch1115->width=
, DRM_SHADOW_PLANE_MAX_WIDTH);
>         dev->mode_config.max_height =3D max_t(unsigned long, ch1115->heig=
ht, DRM_SHADOW_PLANE_MAX_HEIGHT);

I reduced the size to the actual size of the screen in v4 because of
this Sashiko review [1]:

"Could this calculation result in an out-of-bounds heap memory access?
The damage rectangles returned by drm_atomic_helper_damage_iter_next are
in plane source coordinates. If a user sets a non-zero plane source
offset or a framebuffer larger than the panel, rect->x1 and rect->y1 can
exceed the panel dimensions, causing the absolute offsets to point
outside the hwbuf allocation. These coordinates should be translated to
the plane's destination coordinates first."

Although I did not use the sizes you suggested, they were the max width
and height this kind of panels accept.  I did it to simplify things.
Testing the device using the console, scrolls with no problem, but if it
is common to allow max width/height to be bigger when using shadow
planes I'll change it. This will also require solving the damage rect
translation to panel coordinates, my idea is to develop that and check
if the damage area intersects with the panel coordinates (as the ssd130x
driver does) to update the panel.

I'll send a v8 with all your suggestions applied (I won't add the
'Reviewed-by' tag because this point requires a little bit more work).

Thank you!
Nicol=C3=A1s

[1] https://sashiko.dev/#/patchset/cover.1787321297.git.nico.antinori.7%40g=
mail.com
