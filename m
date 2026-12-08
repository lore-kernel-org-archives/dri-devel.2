Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93AA0606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 19:35:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=NNbddR1R
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E527410E470;
	Tue,  8 Dec 2026 19:35:21 +0000 (UTC)
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com
 [209.85.218.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1C7C510E802
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 19:35:16 +0000 (UTC)
Received: by mail-ej1-f49.google.com with SMTP id
 a640c23a62f3a-c505b2e1cb9so11691466b.2
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 11:35:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=chromium.org; s=google; t=1796758514; x=1797363314;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=7kf3wD9ISLy3kix5RqFJuVpy5Ms9KDnThRBz2FBx6tw=;
 b=NNbddR1R14xVCiUXMS+qEfy6tTUrqGFL1fNe0w7T0eyMymflhR3H2KMPy+X4YxYiJe
 gqpcqVa7hqdLV9V2CDKNzO8mX4TDAbIUGbBtfC6GUUZHPxnD/6Qyl55Z1B645loa900w
 3ilkPgPGZFV8QeYIzgAZ54Yz8GsQLIdNrMX8c=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796758514; x=1797363314;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=7kf3wD9ISLy3kix5RqFJuVpy5Ms9KDnThRBz2FBx6tw=;
 b=MJ134OMx5k65TFzFRg0/mMxeQNo97ZoJlY6AAL4xJ5qk+XI2kolKHrKlNmA9CwR7XV
 JNLSpnyYFKWsidyf4yywspCMOzADlHejrPnC5ICIzUHZHZJkRwwpNMm5U8wR5UOlTdQ/
 DTtroPZmYNKd3lw/jGFAxM+k72dLOxR0IdcQkKY9pCh/JCocML+e2amT5KisTKgVzv1V
 O6DROE0w1gkvfE1CX1kG++rvZUUoInVFHb9BIm1dnV5UnUq5a6IqDGLN7s+cFzCIbFYr
 vb4riToTO9Ujh1IqS38Yh6ADQXfUUR/g/8DU76EpwQn75I0n8RZFbkhyoPhuvUMkSVAa
 WTyw==
X-Forwarded-Encrypted: i=1;
 AL+hErEfxRw0WgJwWkTVvxwLO2Fyld+t8KsMqZfNUfCsrFYHXeB8fWCZO89+e/+VG/4KqMR/g86sPA2jHY0=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/5G0ZjGwN0J9CDJCX/DjvCxVA6AOG0j6p6KLcFEhheV8fys7al
 3asLV8uLWfooG00gljogqzyWdUgYbBdp/6rbrakQ2NJDsKbsqqY6P8msgW5KeTNUBz65pe/K8a0
 wNnIXQOxf
X-Gm-Gg: AZFdTZc3qJYfZpM0c4CtxfGHJZsd32W/IDmC54GbysyMMjpdHqPjbhp2W8udLlXRlQO
 ODb4L+oA2oYymTW28rXoyelyQYnSvhHhk/ZdB3dCsy0Aqg0eYLWjQCeAbpdcf//LjaMfjPU2jom
 zwimdOzFXBsNhcr8Koa2Yi41xNMZRRbGwFlwkf8KADl9Y+L7G/eBctfSwNY/6bfG9pvryruAyoR
 rrwD+xFvkc8gbHywLb9u5OWWcrWgI71RLOcOFSUpbLp+xIoUiN3ZpyPpwXkxttnX1woEDikhoj5
 iKx+eJZkhAE5qKDFzbPkIr5sPohr3KKQjGwLhWmLqWUtnHMSpETwLL97mZM48OpmLr8U3wisVap
 jCNkBmlcfCn/B7RfxoAoaWZ5Fqli+aHc5Y6Lim2XfpK5VMXIN3NjeqUDXopIcif80ioOa/J/Eb4
 ntEvwfZktdkUuPGVxyagwKUZAJdgdYxRnieEs4OAanAs2cO5afS1lEKDPEtAe4IeQSSFvyfKFp6
 m7jZMXzRabO7+KRsfUsCjFNTo2NnVehAY1FaDdJB3Mgrp5xRibMKRd4/ETUViuH/sI0FAEPkp4s
 Gs4DLoESebMC2XhfgmeNcHmqVmsbx2f2HbiPHf3dPAWK+qFuP8SClPZBFAZOmLeCKcs=
X-Received: by 2002:a17:906:360b:b0:c55:4b8a:c50f with SMTP id
 a640c23a62f3a-c559642a76bmr27805666b.13.1796758514290; 
 Tue, 08 Dec 2026 11:35:14 -0800 (PST)
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com.
 [209.85.208.45]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5597c7d97csm5882966b.69.2026.12.08.11.35.13
 for <dri-devel@lists.freedesktop.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 08 Dec 2026 11:35:14 -0800 (PST)
Received: by mail-ed1-f45.google.com with SMTP id
 4fb4d7f45d1cf-6ba1e22ff4dso160223a12.2
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 11:35:13 -0800 (PST)
X-Forwarded-Encrypted: i=1;
 AL+hErGhNweGJ3BBEZFZCcnA+QRMwb6C0KBgZf0e7UrXDWWRq7POgbcijH5QQGxEXqLwT3H4k0jLoehMWm0=@lists.freedesktop.org
X-Received: by 2002:a05:6000:2887:b0:4a7:557:fc0 with SMTP id
 ffacd0b85a97d-4e048983425mr649227f8f.32.1796758168999; Tue, 08 Dec 2026
 11:29:28 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261206-drm-misc-next-manta-auxbus-v2-0-390b739ce0db@a-marquet.fr>
 <20261206-drm-misc-next-manta-auxbus-v2-4-390b739ce0db@a-marquet.fr>
In-Reply-To: <20261206-drm-misc-next-manta-auxbus-v2-4-390b739ce0db@a-marquet.fr>
From: Doug Anderson <dianders@chromium.org>
Date: Tue, 8 Dec 2026 11:29:17 -0800
X-Gmail-Original-Message-ID: <CAD=FV=VqpMBJQ2H-TTxAuwA-VKHEa+0fH6PBoKspPP29rh_7fQ@mail.gmail.com>
X-Gm-Features: Aa3M54ohTpmCZAkg2TiKYWBWeaM_UVxBr-x1dLYpqSa2Plrx4pUZSnJ3QPXxUjI
Message-ID: <CAD=FV=VqpMBJQ2H-TTxAuwA-VKHEa+0fH6PBoKspPP29rh_7fQ@mail.gmail.com>
Subject: Re: [PATCH v2 4/4] drm/panel-edp: Add SEC LTL101DL02-002 panel
To: tb@a-marquet.fr
Cc: Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, 
 Jingoo Han <jingoohan1@gmail.com>, Inki Dae <inki.dae@samsung.com>, 
 Inki Dae <daeinki@gmail.com>, Seung-Woo Kim <sw0312.kim@samsung.com>, 
 Kyungmin Park <kyungmin.park@samsung.com>,
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, Alim Akhtar <alim.akhtar@samsung.com>,
 Jessica Zhang <jesszhan0024@gmail.com>, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org, Lukas Timmermann <linux@timmermann.space>, 
 Henrik Grimler <henrik@grimler.se>, Hendrik Noack <hendrik-noack@gmx.de>, 
 Nikita Zhandarovich <n.zhandarovich@fintech.ru>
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Sat, Dec 5, 2026 at 3:44=E2=80=AFPM Alexandre Marquet via B4 Relay
<devnull+tb.a-marquet.fr@kernel.org> wrote:
>
> From: Alexandre Marquet <tb@a-marquet.fr>
>
> Add an entry for the eDP SEC LTL101DL02-002 panel used in
> google-manta.
>
> Delays were matched from the code of the downstream kernel that shipped
> with the device, which waits:
>  - at least 500ms before toggling the power-on GPIO: matched to
>    .unprepare.
>  - 200ms after toggling the power-on GPIO: matched to .hpd_absent.
>  - 97ms before toggling the backlight power-on GPIO: matched to .enable.
>
> Raw EDID dump:
>
> 00 ff ff ff ff ff ff 00 4c a3 0f 9c 00 00 00 00
> 05 0e 01 03 80 21 19 78 0a 87 fe 98 57 51 8c 27
> 21 50 54 00 00 00 01 01 01 01 01 01 01 01 01 01
> 01 01 01 01 01 01 14 69 00 a0 a0 40 2e 60 30 20
> 36 00 1e d6 10 00 00 19 00 00 00 00 00 00 00 00
> 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
> 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
> 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 9e
>
> Signed-off-by: Alexandre Marquet <tb@a-marquet.fr>
> ---
>  drivers/gpu/drm/panel/panel-edp.c | 8 ++++++++
>  1 file changed, 8 insertions(+)

Reviewed-by: Douglas Anderson <dianders@chromium.org>

Pushed to drm-misc-next:

[4/4] drm/panel-edp: Add SEC LTL101DL02-002 panel
      commit: 2e9292a0e30062868b1caaa8335a8d3991a3a631
