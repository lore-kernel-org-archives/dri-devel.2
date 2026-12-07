Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F09E5606A31C
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 21:52:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=PYWVWIR7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5576210F634;
	Mon,  7 Dec 2026 21:51:55 +0000 (UTC)
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com
 [209.85.208.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6B6E110F6D2
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 21:51:49 +0000 (UTC)
Received: by mail-ed1-f43.google.com with SMTP id
 4fb4d7f45d1cf-6b87a1a2babso549203a12.0
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 13:51:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=chromium.org; s=google; t=1796680307; x=1797285107;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=3u7JXD3spocRjrJ9mMcyMTRlTvfl2LaAb17kRZXzFGo=;
 b=PYWVWIR7LyzqP95A1ujIXuUZ8yX3AudJuCprGXDVCpR4XsbjjiWgCLGjRKhG+pR9GA
 e1dToqWHYAXz8Rx53XNaiG2cfVyxYRYDbQy5dZRxnIq7MK1masHLxTbV176UDNWDchV3
 quluA91vSaNzBLfAYG0XzKK3oYE2UCfqPsA8Y=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796680307; x=1797285107;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=3u7JXD3spocRjrJ9mMcyMTRlTvfl2LaAb17kRZXzFGo=;
 b=cTxSquPTNdSqvky3AvWKFDn1KhQJPTbmSnW5gaBnxYouHLTl0W7qwmuA/54zC4h8l8
 DmOf90uDcry7+SdJiEkwWIs4twL/mMDbICmvfYlFjJyZgVJS5zXVAxRLJb4imvEPz7bp
 Sb5e1PWEmyyM47KBOWYaHUyCcckzHwcKAA/gfT3zkoi69WAGfd0wHWKUonGg231bFi83
 3aFBhmRP/I48dpCu8DVHM57HbBciOYnqtdSOEavWxq93eBUbZc0zY3PDeR6r4aYDwPM5
 fUAVvtzOi6zipYrkwTDgpVQy1JhTYTYtsX1OU2r39/ZEEroCnWaT2Q1Q58YejXL7K5R3
 lsoA==
X-Forwarded-Encrypted: i=1;
 AL+hErH6JWsw5Wgm5XozRYPME95l/7a7/g8vPsiNm0E1knpZGmpBdqa1AIee+ubmwJ1xqZs/GzD58y0a/8c=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+ZGk4/+1euZ2OSKFdL2N25qhnvfBAU96pfSp5nlthtuM2xWzOs
 ReZ9BVQL8J18LMZEccbZiso/tmEljGeFLu7EvKccdqnCgOswtUwy36dN3iD9+YlC9CjMbhtKiLf
 AbwnBWQ==
X-Gm-Gg: AZFdTZdLiDMtNgyY8JhBkC+One0b4ArB7RR0/+2Gp/0xmuR7morfVB5gkbf+8wk1G+m
 lRNYg/2iUnpjOMANDMqKlms9CMbJLIOWqsC1rSQPgpx5KyPu/J/ax9cqc0u9yLlyZplXxXkaFyS
 jOBKFNMOoph9KlQGswek16C7ajZL9GcR9Qhd+3q2bo9ZPAOmsoucXD4YQJUifAi2ll6dcbSQXTz
 D925lX7cLrnBeRAwX5Iu3RFFRvmvwTO2gvNwtaf6a1Nwlnitor1Ja1NsYQmxomZ5uQ/ZtwPDrPw
 dhsfHphxOGLTLIcOnH2H+OdTFP3xWEbPdIGZlUewh4B2eZx/4jYrMwEerq1lU6C3BmevvytvxWW
 W/1hUJUuTvIKAya9NskiI7dMiCj741WPIng3pr+KEJOXZLF9vI2WCYEeb38yv+JzuFKKT5YAk/r
 /6/0OU90wzp8m6TmifwkqcBV3dbgcdJlQ2PPzSLhfFImnaS1xQZa5RfT68nHLOkG35VBZ92QPvj
 Bn20lf+IGA4jZNXcVYUb9ILlajzN+Jd6YJKejfP7HzgdW7Q8R9CvwKxABjlf0rT4Cg1TJ74sDxB
 FEqZaBNghO5DfTiwyLb5k5hI0w+pLRLRq0kV1OHU7OrbdUvBjs3U4ywNb2FFuqMfa8+e
X-Received: by 2002:a17:906:d54a:b0:c51:45a:1a5a with SMTP id
 a640c23a62f3a-c5576228ab1mr62378666b.0.1796680307003; 
 Mon, 07 Dec 2026 13:51:47 -0800 (PST)
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com.
 [209.85.221.42]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c525b380300sm463069566b.23.2026.12.07.13.51.45
 for <dri-devel@lists.freedesktop.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 07 Dec 2026 13:51:45 -0800 (PST)
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-4c3f0acc1easo224458f8f.0
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 13:51:45 -0800 (PST)
X-Forwarded-Encrypted: i=1;
 AL+hErEhyMi3xktQ502i4lfjonJVHt/LRahsEkoa4FbJfFOhd4TDYeq32j9O6Gh3hwFLIWCQUaEuI4+Lzpw=@lists.freedesktop.org
X-Received: by 2002:a05:6000:45c1:b0:4a6:4ac6:d94f with SMTP id
 ffacd0b85a97d-4dd7c9a2d73mr890014f8f.19.1796680304661; Mon, 07 Dec 2026
 13:51:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <tencent_C15FAC4A92FAE82277C8765D29277E408C07@qq.com>
In-Reply-To: <tencent_C15FAC4A92FAE82277C8765D29277E408C07@qq.com>
From: Doug Anderson <dianders@chromium.org>
Date: Mon, 7 Dec 2026 13:51:33 -0800
X-Gmail-Original-Message-ID: <CAD=FV=UPzChLatM7-H1mdK=vuaHrcA621wWNQpH4ZTJ7at5tYQ@mail.gmail.com>
X-Gm-Features: Aa3M54pi_L7ACsZMjKHCFySGXPgmhwyIyvIUK7GNn-eDIHdLdvDssIwsSBOJHlU
Message-ID: <CAD=FV=UPzChLatM7-H1mdK=vuaHrcA621wWNQpH4ZTJ7at5tYQ@mail.gmail.com>
Subject: Re: [PATCH] drm/bridge: ti-sn65dsi86: fail PWM probe if runtime PM
 setup fails
To: Jiawen Liu <1298662399@qq.com>
Cc: Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Robert Foss <rfoss@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Sun, Nov 29, 2026 at 5:44=E2=80=AFAM Jiawen Liu <1298662399@qq.com> wrot=
e:
>
> ti_sn_pwm_probe() ignored a failure from devm_pm_runtime_enable(). The
> helper rolls runtime PM back when action registration fails, but the
> probe could then successfully register the PWM chip. A later PWM apply
> operation would be unable to resume the auxiliary device.
>
> Propagate the runtime PM setup error before registering the PWM chip.
>
> Fixes: eb3f7cbee294 ("drm/bridge: ti-sn65dsi86: Associate PWM device to a=
uxiliary device")
> Signed-off-by: Jiawen Liu <1298662399@qq.com>
> ---
>  drivers/gpu/drm/bridge/ti-sn65dsi86.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)

Pushed to drm-misc-next:

[1/1] drm/bridge: ti-sn65dsi86: fail PWM probe if runtime PM setup fails
      commit: ad2031a12d3e6027c5bd1c1cd7804ec48822e10c
