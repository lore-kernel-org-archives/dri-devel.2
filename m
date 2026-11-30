Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6654606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 22:19:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=kXuSwKmr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3F0A210E738;
	Mon, 30 Nov 2026 22:19:37 +0000 (UTC)
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com
 [209.85.208.176])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BDC7410E738
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 22:19:31 +0000 (UTC)
Received: by mail-lj1-f176.google.com with SMTP id
 38308e7fff4ca-3ae25c846edso75205181fa.2
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 14:19:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=chromium.org; s=google; t=1796077169; x=1796681969;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=wTd5f3r26FTWB/mMxboPGaAGJF+mYFccplt1hMP9x8c=;
 b=kXuSwKmrAGvdbLdCWqOV/c7onmQ4Q//FiaIPxSLz62zK7zkJzGR8BHwctzSbywiA2u
 IKt0zonuQQGdVMhLSRTdp/Xng6Y2PsoqFYhyivDTuSIp4O2AFUeVqw3nWN/bh9Jqzd7f
 Ji6XyOhsU6BqvmzgeOmtD29KO3x5cx1pTHlQw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796077169; x=1796681969;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=wTd5f3r26FTWB/mMxboPGaAGJF+mYFccplt1hMP9x8c=;
 b=XN/SILZW1uV8SbvSo4c/VibARN+B49v+G/ri8zdbv6BfM5Ge5zZQEXhTXjyVirEGwT
 aS4yabPBX5gq4M5i/+U3PR59bZC1xne7X8Nzzf9Y+DjBOjMVdjhcOtCluh1U2ne8yxt8
 UNrhbOXy+idQXt/otngkpbzXJW+b9hxV+0sn4aJdOw6UzWw+k6KG7G3J5AN1eF1jLYyj
 0gM/x3kyJH3EZobPMGjsMlqIXPNpzB0x8Et7dWF6c8M7btHJ7mvfJZFmRJO+tzSh9MUy
 j3HGDdzoxWsd5loEKLfVYAhHGLDuXXo5n1pkklymNCqWOj2/K/gzqsxc5bFJ1R6jpqNn
 Wxbg==
X-Forwarded-Encrypted: i=1;
 AL+hErEG0OLWV0ey0JQkxy/JlhYvvN0xOtZIICM6l0BFTHmJkMxP3lTIOJniC0Bzqo0/IzuoYciWB2KDib0=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+4+haPrAJd3K4dpLlODdHAUEXsZ0B9V8CNEmr8mqA+Sqfpvxy8
 QZJrKceOhS+tUrnFB42wl/d1pgjo8hv6JzKEnK8yMOsodD+D7eQ5XFxJgRGjyVdUoXodu/VQU+5
 MrauE04Xe
X-Gm-Gg: AZFdTZe9cdw3H3BLILTD3cLQk+QTGPixezsBBq15cBNps+XOvS26MVhEHrwo9rIm6CH
 eKMqHyDdVdstJ+3CQ50mf1GdbR1Pvtf48E0HVAmsIhEobaQ4A1FN69aS3tfQ/cBm+HuOGpDhuKn
 wcWMtFBMw0x4jPO+z2p4zhK+WeB3HlokR8XX2l+bef1RZAqeseSOxX20qKns5zuNfqWH7LMsevm
 +9H0sos4SL2kRxaXtr65r+sAcHdtbcXoQdnExW/oVLnxfMV61Yep+2vfukOWjA0LSn+8XVqq+0I
 VEmxpXdUpE57m0hOTiNNCeinFzEpu34srT+y9GVFgLxOYEX/GULMReK1QvIMrOOu8ugXYTS95M3
 0yNxJQu+ccly6UewrLMsimSGg/kUfEx1suTorgv3lHVdLNv06A/3U/rr61Xj4iWAT/Nzqmu7WA7
 Pfn6Oh1NJMmb0np3GU31B1M37ezE3eE6LA2WS6XayPSEfwoZy/Jij9DT0VZgsHOYFYKUuAtRUGd
 5yuhGo8xSZOj8LGcSVxf6R+rtNM9mneNLWx6bEENLl87uesnbNkJshPTBtG13VxnQAm+rRXa/ob
 abaR1ZJir8o3Zp/PzZGL/xD5JU3RsHtZdHBR7sZuncNZwbLxnTqLvEg6LSkNw4Bwz+X8m+yGfaw
 omeFPB3SyxRjEgA==
X-Received: by 2002:a05:6512:1052:b0:5c1:5703:8b36 with SMTP id
 2adb3069b0e04-5c1bc7168a8mr10302013e87.9.1796077169418; 
 Mon, 30 Nov 2026 14:19:29 -0800 (PST)
Received: from mail-lf1-f44.google.com (mail-lf1-f44.google.com.
 [209.85.167.44]) by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3ae8050fdeasm92035561fa.15.2026.11.30.14.19.27
 for <dri-devel@lists.freedesktop.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 14:19:28 -0800 (PST)
Received: by mail-lf1-f44.google.com with SMTP id
 2adb3069b0e04-5c14f3dab0cso6415473e87.1
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 14:19:27 -0800 (PST)
X-Forwarded-Encrypted: i=1;
 AL+hErG/lvMm+e98SyVbLQUV/xW31P9zRfhz4rxo7HudChQ6qg4eKFpJ3NniKRd7n4LWwb+q7CbBREBa8Gc=@lists.freedesktop.org
X-Received: by 2002:a05:6512:3056:b0:5c1:ac31:b13b with SMTP id
 2adb3069b0e04-5c1bc866c06mr10698774e87.32.1796077166840; Mon, 30 Nov 2026
 14:19:26 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130124711.75164-1-hppiscas@163.com>
In-Reply-To: <20261130124711.75164-1-hppiscas@163.com>
From: Doug Anderson <dianders@chromium.org>
Date: Mon, 30 Nov 2026 14:19:14 -0800
X-Gmail-Original-Message-ID: <CAD=FV=Wr4nT5Md8Tz_DSCwJRB7cK7XDr0937ivDDxBvMWdK3Tw@mail.gmail.com>
X-Gm-Features: Aa3M54oiHaWJlF6C9Ihl54MynQp-v51WyeIAWSUdj_dSq2voxpKYYSiA3r4dtR4
Message-ID: <CAD=FV=Wr4nT5Md8Tz_DSCwJRB7cK7XDr0937ivDDxBvMWdK3Tw@mail.gmail.com>
Subject: Re: [PATCH] drm/bridge: parade-ps8640: select REGMAP_I2C
To: Pengpeng Hou <hppiscas@163.com>
Cc: neil.armstrong@linaro.org, lumag@kernel.org, rfoss@kernel.org, 
 Laurent.pinchart@ideasonboard.com, jernej.skrabec@gmail.com, 
 luca.ceresoli@bootlin.com, maarten.lankhorst@linux.intel.com, 
 mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch, 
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

On Mon, Nov 30, 2026 at 4:47=E2=80=AFAM Pengpeng Hou <hppiscas@163.com> wro=
te:
>
> parade-ps8640.c initializes an I2C regmap using
> devm_regmap_init_i2c(), but DRM_PARADE_PS8640 does not select
> REGMAP_I2C. The driver can therefore be enabled without the required
> register-transport implementation and fail to build.
>
> Select REGMAP_I2C so the backend is enabled at the linkage level
> required by this consumer, rather than relying on another driver to
> pull it in.
>
> The issue was found by our static-analysis tool and manually reviewed.
>
> Fixes: 692d8db0a5ca ("drm/bridge: parade-ps8640: Use regmap APIs")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>
> ---
> AI assistance: gpt 5 (patch preparation and review).
>
>  drivers/gpu/drm/bridge/Kconfig | 1 +
>  1 file changed, 1 insertion(+)

Reviewed-by: Douglas Anderson <dianders@chromium.org>

Unless something else comes up (or someone else feels like landing it
sooner), I'll plan to apply this to drm-misc-next next week. This
doesn't feel important enough to land in drm-misc-fixes.

-Doug
