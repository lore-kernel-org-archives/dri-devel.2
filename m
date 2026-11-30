Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64312606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 22:25:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=AE6UfmAd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C53A310E317;
	Mon, 30 Nov 2026 22:25:46 +0000 (UTC)
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com
 [209.85.208.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 651A310E317
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 22:25:40 +0000 (UTC)
Received: by mail-ed1-f52.google.com with SMTP id
 4fb4d7f45d1cf-6b87a1a2babso20425878a12.0
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 14:25:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=chromium.org; s=google; t=1796077539; x=1796682339;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=8uaiMprnjsP/xuR9kRSb9H1wJ3qhrUSkuLCDProKkkg=;
 b=AE6UfmAd+JRqzqzM9glBtyr2cblchGduBUgi2yLEcT8tgdtQZXanE8vZEwHbr8YgE7
 dxsu3SOaJoyTNaeQENW5AlHZEVH+8fagFezXW0ArBGf23eR2RBoaT6XLCvLfChbljBtj
 Azuna/oKQBaJFxgYK0acx7iXlyJr9LE18yem4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796077539; x=1796682339;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=8uaiMprnjsP/xuR9kRSb9H1wJ3qhrUSkuLCDProKkkg=;
 b=bmkmEL90IMut37j/Ro2Y93KxkraqR1hBvWhr0bQiZ+2BroN9q5gJlwT4evrWzVOknA
 PDWiblyFpD2Y87xu/K10CuNtfVRKklQF7OrNuieFthGLKjYCleg97uZ8ERuUm2/ruhZM
 8DxYtfTpiVUDxYRcMOAz2HBLOtQm7c4RFxWIPn/PfTi5OMTZuqmnEUKmTFm9ABdUTfx0
 NwlAZ4DVRoakhWqBqiw3Gsi1cKqXHpneKL0cYqAnbsU6SWlCRa94ErRH5RKat8EfiaPO
 wGFsdA4K8QZoDHoUWh5Zx2XBj63c/RX+n7UA542exbQbr0mxyrtVIK3ywbDOERdrAZ4K
 QX8g==
X-Forwarded-Encrypted: i=1;
 AL+hErHEdXCroz6s6dWva8Viz0q4U7YctWRVItQhzlEFOvJ1GzEVU1lzdCm0GyIXW/tByDLUfGpsVI9eBH8=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+z5/QnUlNRrLmnF7rYzQWfD2FjF3+nktK3RWD3NKPpBUfBUkHs
 R5iZL9ltdYZJeMFDs+9+ojE6kFSLm4OoeeUNNAqOEkqOPQLYS979Jjp2tOGuhzkXC0FuX2lNIen
 AOGcWuzic
X-Gm-Gg: AZFdTZcnleG5KSeTszAp5ojRU7Lhi10nR2HnA1PYLib/2oBMo1CudTQb7LjE46TZKmG
 Y8QrfvYsjofoKwWTZ8aw+thiLxakw8/75nbjiBTX3eAB5TvV5EiSn64ZGBtaodbR3tDaEIHpaGi
 kRo015dnRyYOMrA2lZJo/LYrGJy7ybxe8iPhcbsKtk6PhbpsVdowjxt/J5qJPwHfXE3nPMqwlro
 N91TF0vNPP36ui6CPDkMDo39ldpZnwadheveYVqUAfEH7xuDlJjHt8iiSaqcKEuTgBF7wrG+GqG
 8OWSkTkBGpmse1XE/nweWmX0aXncgILXIw8jCJCu8we016e2J7vVa2ISvWQYvnv/nmj3xy7Zqv7
 hpTlC/9Wj9hukfh4ETJA1ypHb5jN7GQNvCcbckQbgstsVm3GwZS74iFmw7JpHpMWZdIpye1idi4
 IRyt/k7XI8ZhIV2ER3OEo6YvY4NDWTg2bWfuDc7cgyTBBuoHvCLzzyFYHAYJmq6tklEAvkIj4DQ
 xlh1HzNmBBEms5e6S+YcgwBVnjpKP35t+jj7Yt9uontB0ZvZfuSnJNdawIXaW8CVpZ2TE20yE9e
 9Jp/KfYmCFwDwlypuQjwl+kmRWX1nJKbpInn4hea3cX7AKxfsZ7e2mgXFjmYjj2W1BHW
X-Received: by 2002:a17:906:184e:b0:c51:b2d:acf4 with SMTP id
 a640c23a62f3a-c513a856e78mr1899554766b.14.1796077538752; 
 Mon, 30 Nov 2026 14:25:38 -0800 (PST)
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com.
 [209.85.208.50]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c513ad01b0bsm1181417766b.10.2026.11.30.14.25.38
 for <dri-devel@lists.freedesktop.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 14:25:38 -0800 (PST)
Received: by mail-ed1-f50.google.com with SMTP id
 4fb4d7f45d1cf-6b87a1a2babso20425860a12.0
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 14:25:38 -0800 (PST)
X-Forwarded-Encrypted: i=1;
 AL+hErFkKGvmmPSt6aSkSclVlznVKXnZYJCd9f5tth3/LEpDLMlhgTgpP5gBqierd272pGo8gBc8dg7r900=@lists.freedesktop.org
X-Received: by 2002:a2e:bc8d:0:b0:3ab:13e6:c351 with SMTP id
 38308e7fff4ca-3ae7f95f742mr80749261fa.2.1796077184446; Mon, 30 Nov 2026
 14:19:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <tencent_C15FAC4A92FAE82277C8765D29277E408C07@qq.com>
In-Reply-To: <tencent_C15FAC4A92FAE82277C8765D29277E408C07@qq.com>
From: Doug Anderson <dianders@chromium.org>
Date: Mon, 30 Nov 2026 14:19:31 -0800
X-Gmail-Original-Message-ID: <CAD=FV=X01ZGGMo44xQa9EvAfOMPU3BHVo2QwcigboxUdxFxvPg@mail.gmail.com>
X-Gm-Features: Aa3M54qKFbqdx_aMgOOdlSMhk0VX4sabRGX4YHbZv2VatIfyVJRZg245KnluPyc
Message-ID: <CAD=FV=X01ZGGMo44xQa9EvAfOMPU3BHVo2QwcigboxUdxFxvPg@mail.gmail.com>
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Reviewed-by: Douglas Anderson <dianders@chromium.org>

Unless something else comes up (or someone else feels like landing it
sooner), I'll plan to apply this to drm-misc-next next week. This
doesn't feel important enough to land in drm-misc-fixes.

-Doug
