Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C70BC606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 11:49:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XNP7F/yG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2B18410F54F;
	Mon, 14 Dec 2026 11:49:25 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A2B4210F53C
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 11:49:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797248957;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=R9CntHveFQ4fL9xosook14aaW7TmVIj2KsnsMUHfWz8=;
 b=XNP7F/yG0lz94rWNTYPpNw4eIUB2v5CfN4wCu40HjVq0d5+M47VGytq8muSDv8/7qF7zl2
 gc260a4cja0SQsfXHySas6okO5msUHICWcouFbTBeGbEm2OwrxM5JDVKOWkgt/1td6So9n
 hx/61Ut86KiozCquePjawqhmVW+Ct88=
X-MC-Rep: binary re single
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-192-JtE9-mtTPISRy_l-PWDCng-1; Mon, 14 Dec 2026 11:49:16 +0000
X-MC-Unique: JtE9-mtTPISRy_l-PWDCng-1
X-Mimecast-MFC-AGG-ID: JtE9-mtTPISRy_l-PWDCng_1797248955
Received: by mail-wm1-f72.google.com with SMTP id
 5b1f17b1804b1-49953abe51fso33952405e9.1
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 03:49:15 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797248955; x=1797853755;
 h=content-type:mime-version:message-id:date:references:in-reply-to
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=R9CntHveFQ4fL9xosook14aaW7TmVIj2KsnsMUHfWz8=;
 b=1bAxT31kpmgE81MCRI6ipxug7D156T6u1dMv8A//Rbt8c08AiNCAUYXSVTD251RjKu
 +PeTnKWM+gCRk9Y3VVBYBF/6f5QJFYBIv8PsWwqLO8RJbW0/giWkqsDzUgZfz4fkkLez
 O+iY2Uw0DRk/5fqUh36zZrLOjYjsbkSms2NauRls7uyVEiYUAbFflcpXvCdfw2XaWM6z
 FFoZW2nQ9V3AFYs3dEBcp2oCuwZuxyb2jr6HcixUWN91OFI9fce6WjUF6vOa/KVBMyHc
 7ts+8KOotLSzfuWeVcwhp+2HUe7SrFeTgpQ2zCPci+kN9aleyestbwPI2X1PFh4NKVuj
 UWrw==
X-Forwarded-Encrypted: i=1;
 AL+hErGDScp0qTiQaTUuuMw6Z0K0ZIYFfARJDfNz26ML1xRGEVMbqdGABJvX6JbNcWYnm75+tufj4zbxtWo=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/mHLhiS8haFQ2caFy1JPtfgqoRrUxnSFrhWKQ8Hdf062fj68YJ
 CP2HCvCepQ0wynpdNEf6pELpR8RUQ2icvrc84rz3z49332Y0OvTV3gbdafPuv7YxCa4idjWmlK0
 Ltd6UKxLov9tXWsVdOoDR5JqaCZrMcrHxeFU3c55SOrBLMVEmLQtAPQZUX7bB77BS3K+/lA==
X-Gm-Gg: AZFdTZfGpIIONEgglrYe4a5JRpDQZ/SMvtL+dW30yX4EpjH3t+T9X5b7aGjRekXItR3
 GA5j1wntzwmeMPobpTr6Cwoo9z4RgLp03gjrATR6WoAmUYyrKyO7528uDZMxLcHX3dabfGG//uH
 BXORu3pdkIojWFAWOujidB7KH7Yzyh0Mw6/mhNYXNlmtjq2j3F4jDFX48b8vXbnlwqXH3w4OThF
 tdNboxYuM9X7rR7gkepg5ByDj2nxXlZvV3xf7u+rRZwfgDxLR3T/OuWQrvOZxVnob/xXtuZHKrN
 2kKptdroCiwoC08gpiizY8fa6CjcaBXOMTkGLebC1q8OIg2zT+pGzViqjr5ZYXpm8qU+T5nXg41
 v9dKgzvbA2q0V+NczETAaKtJb/6rNZtCrcohFDUKanUnVxhsWSlGTMcyz1+cx66OxoBpnfIfw6u
 n1quAMOy53H+sxGxv0kHdwmWJZ5etKvsN8jWr1IZI=
X-Received: by 2002:a05:600c:1c06:b0:4bc:c059:a342 with SMTP id
 5b1f17b1804b1-4bcc059a604mr69594885e9.9.1797248954759; 
 Mon, 14 Dec 2026 03:49:14 -0800 (PST)
X-Received: by 2002:a05:600c:1c06:b0:4bc:c059:a342 with SMTP id
 5b1f17b1804b1-4bcc059a604mr69594385e9.9.1797248954192; 
 Mon, 14 Dec 2026 03:49:14 -0800 (PST)
Received: from localhost (62-151-111-63.jazzfree.ya.com. [62.151.111.63])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd84d3c197sm41756935e9.9.2026.12.14.03.49.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 03:49:13 -0800 (PST)
From: Javier Martinez Canillas <javierm@redhat.com>
To: Mikhail Rudenko <xyzzy@yandex-team.ru>, Ard Biesheuvel
 <ardb@kernel.org>, Ilias Apalodimas <ilias.apalodimas@linaro.org>, Thomas
 Zimmermann <tzimmermann@suse.de>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Peter
 Jones <pjones@redhat.com>, Helge Deller <deller@gmx.de>, Hans de Goede
 <hansg@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan
 <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>
Cc: linux-efi@vger.kernel.org, linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-fbdev@vger.kernel.org,
 linux-doc@vger.kernel.org, Mikhail Rudenko <xyzzy@yandex-team.ru>
Subject: Re: [PATCH v3 3/3] video: aperture: hand off EFI earlycon on
 aperture ackquisition
In-Reply-To: <20261210-efi-earlycon-v3-3-126a3425417c@yandex-team.ru>
References: <20261210-efi-earlycon-v3-0-126a3425417c@yandex-team.ru>
 <20261210-efi-earlycon-v3-3-126a3425417c@yandex-team.ru>
Date: Mon, 14 Dec 2026 12:49:12 +0100
Message-ID: <xlv1tskgnkuf.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: kGswfySepBY2_hG-24x-Ia8hmCg-9AWdbUd0qROfgs0_1797248955
X-Mimecast-Originator: redhat.com
Content-Type: text/plain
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Mikhail Rudenko <xyzzy@yandex-team.ru> writes:

> With keep_bootcon, EFI earlycon can keep writing to the firmware
> framebuffer while a graphics driver takes over. Add a handoff option
> that unregisters it after framebuffer/drm device successfully acquires
> its aperture or when a conflicting-device removal helper is
> called. The option opt-in, default behavior is preserved.
>

I think you meant "The option is opt-in" here?

> When handoff option is effective, unregister the EFI earlycon when a
> graphics device driver ackquires aperture (unless it was unregistered

Is acquires. You have typos here and in the subject line.

> earlier).
>
> Signed-off-by: Mikhail Rudenko <xyzzy@yandex-team.ru>
> ---

I think all this makes sense.

[...]

> @@ -240,7 +241,13 @@ int devm_aperture_acquire_for_platform_device(struct platform_device *pdev,
>  					      resource_size_t base,
>  					      resource_size_t size)
>  {
> -	return devm_aperture_acquire(&pdev->dev, base, size, aperture_detach_platform_device);
> +	int ret;
> +
> +	ret = devm_aperture_acquire(&pdev->dev, base, size, aperture_detach_platform_device);
> +	if (!ret)
> +		efi_earlycon_unregister();
> +

The only thing I don't like that much is to have calls to EFI earlycon
specific helpers here. I know that efifb is the only framebuffer-based
earlycon but what if in the future a DT based or something is added ?

Maybe instead the aperture helpers could track an earlycon console and
provide a aperture_set_earlycon() or similar helper to allow earlycon
drivers to set a console that needs to be unregistered ?

Then efi_earlycon_setup() can do something like:

        if (fb_handoff)
                aperture_set_earlycon(device->con);


and then the aperture helpers just call to aperture_retire_earlycon()
that will have the logic to unregister the earlycon set:

static void aperture_retire_earlycon(void)
{
       if (aperture_earlycon && console_is_registered(aperture_earlycon))
               unregister_console(aperture_earlycon);
}

Or maybe I'm making this more complicated that it should be and we could
refactor if we ever have another framebuffer earlycon besides efifb...

Anyway, I agree is a good idea regardless of how is made.

Acked-by: Javier Martinez Canillas <javierm@redhat.com>

-- 
Best regards,

Javier Martinez Canillas
Core Platforms
Red Hat
