Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6C97606A329
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 11:54:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AKxM9v+A
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 222CB10E5B4;
	Mon, 14 Dec 2026 11:54:33 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E8AB510E663
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 11:54:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797249266;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=+yPf/JDD3MhekljUuIyCb3AEKEFvtkPO5HqxLxWwwEk=;
 b=AKxM9v+AooEFVJh/XqFBoSs7NiVT959KT0hy995idZ0ow2JQGMJpXpuwjLS4FY4fTClqlD
 fzRiUq9q6zs28NTCEOUbj40l1jA845P7yrXicmEKF5R/oirCbotRjCjm7jF2f6Jr0V1MeI
 tIn/hSa9rsXRnGrHJnN2CRUFkAPIUgo=
X-MC-Rep: binary re single
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-520-41YpallAO0iItA3DvE7Yiw-1; Mon, 14 Dec 2026 11:54:24 +0000
X-MC-Unique: 41YpallAO0iItA3DvE7Yiw-1
X-Mimecast-MFC-AGG-ID: 41YpallAO0iItA3DvE7Yiw_1797249263
Received: by mail-wm1-f72.google.com with SMTP id
 5b1f17b1804b1-4bc1c59895aso20624965e9.1
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 03:54:24 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797249263; x=1797854063;
 h=content-type:mime-version:message-id:date:references:in-reply-to
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=+yPf/JDD3MhekljUuIyCb3AEKEFvtkPO5HqxLxWwwEk=;
 b=yX1FwcdudLVezvB8FbMiKHKj1cHuECYutadkjWFXIGrgx+dryioOt/6BDf0UCrp2CP
 bosxrPYtAze31zN61upW055f4lJdVzGlzOcvCecVO7sJd7W0+17Uz/V1wfXUHPIWiaLs
 wVCizRXGx/BFoAu+SF05Gf4zhELVJsNum3+DAIwblCiWOnQWA2B+u84g5PgRQA4h2IYI
 wAkr7xCfiGGsr85Rrjuqqd8ciDG3Ojs4O9+QfJEN3dMYyzPIIq4Uzja759ZnlKLeTIWO
 80StRB/tINTdjNj4hTMaSvjoh5Xrl4I49ZUEW5UKJLCmLUswGPhYfK0l0Ep9xXKz4jAe
 8iWA==
X-Forwarded-Encrypted: i=1;
 AL+hErHPn03WVEMkLY1v/PlGLO2sfYR17zAomLssWO03e8f9mrMP+jSD+jHkvbFF4TI9XGPKA/yjnE4DFZE=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/Y9u42QiXeOH5Sbp97oBp1EP0PxEsjqoixxaIvHektZ5jSsfRk
 bJhvUYI7CUgiUQmi118pIH5Wj3JVOz4yErjDlmU3yZHMJ1Wc9p+tJNbaRgJVS5KL7eJbBnk90Ha
 E9/1Ly8cdxcEumVyMYhLzj/qKiFops2dUU3gbjbP7/sJcUo+ZF98fwnYgBeJErjoZKSOkpA==
X-Gm-Gg: AZFdTZegBkLcqw3/BzTCWxj07Z9IHUMwgF0Zcpw2Y37wu5g+anPlHif5g+zipjX2TYT
 xCV1pNucAm6t85jfKjnxSm3g2/zbzkGEb9FM6MTiE6hP55jV9g96RBzbQeXYdQdMslxiV3NgaX/
 WD7IZXo0sPQHQYuq1y9PZWcjO8QwPeYa98w7QL4KgvRraKfAiNHeObSqg/DSE8CXJ3kl5ifj6xn
 l9IdzVcNNAwAvDz9RrRAzWbwyY/JFHfb6x4mtUt4SwRTchg1LHZlflT8wIgeAycoI9kdeztwbL0
 6En+7qLxtMCxWL8g3ebW9Pf1ihe6nUktFP/AUYFwDdQGohq/LKgVnIaa6sG17tKfm8WeXkDgsk1
 LIEtMgl9JIcy9BZHNhAaMRNdCDHzc44UkiFiWfmGp5QghMHIejR37azBN20e9e/KMD4g7KhOzkr
 oZwLRtCxzzCtD391Czsf3pvEPts8aEiCLWSs/yWYc=
X-Received: by 2002:a05:600c:540e:b0:4bc:1d27:6912 with SMTP id
 5b1f17b1804b1-4bc34d95d1amr117358765e9.34.1797249263020; 
 Mon, 14 Dec 2026 03:54:23 -0800 (PST)
X-Received: by 2002:a05:600c:540e:b0:4bc:1d27:6912 with SMTP id
 5b1f17b1804b1-4bc34d95d1amr117358175e9.34.1797249262487; 
 Mon, 14 Dec 2026 03:54:22 -0800 (PST)
Received: from localhost (62-151-111-63.jazzfree.ya.com. [62.151.111.63])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64d261266sm10289425f8f.46.2026.12.14.03.54.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 03:54:21 -0800 (PST)
From: Javier Martinez Canillas <javierm@redhat.com>
To: Mikhail Rudenko <xyzzy@yandex-team.ru>
Cc: Ard Biesheuvel <ardb@kernel.org>, Ilias Apalodimas
 <ilias.apalodimas@linaro.org>, Thomas  Zimmermann <tzimmermann@suse.de>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, David Airlie <airlied@gmail.com>, Simona Vetter
 <simona@ffwll.ch>, Peter  Jones <pjones@redhat.com>, Helge Deller
 <deller@gmx.de>, Hans de Goede <hansg@kernel.org>, Jonathan Corbet
 <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, linux-efi@vger.kernel.org,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-fbdev@vger.kernel.org, linux-doc@vger.kernel.org
Subject: Re: [PATCH v3 2/3] video: acquire firmware framebuffer apertures
 before mapping
In-Reply-To: <86pkv484q5.fsf@yandex-team.ru>
References: <20261210-efi-earlycon-v3-0-126a3425417c@yandex-team.ru>
 <20261210-efi-earlycon-v3-2-126a3425417c@yandex-team.ru>
 <xlv1wlpcnn2d.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
 <86pkv484q5.fsf@yandex-team.ru>
Date: Mon, 14 Dec 2026 12:54:21 +0100
Message-ID: <xlv1qzfknklu.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: TW-B5NV5pgRBVzODA1t2xzUpxbOOG4U-Wj6AouXI3gM_1797249263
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Mikhail Rudenko <xyzzy@yandex-team.ru> writes:

> On 2026-12-14 at 12:01 +01, Javier Martinez Canillas <javierm@redhat.com> wrote:
>
>> Mikhail Rudenko <xyzzy@yandex-team.ru> writes:
>>
>>> efifb and simplefb acquire their framebuffer apertures after mapping the
>>> framebuffer. Move acquisition ahead of mapping, so each driver claims
>>> the range before accessing it.
>>>
>>> Also check the framebuffer size against the memory resource before
>>> simpledrm acquires the aperture.
>>>
>>
>> I think is better if you split the simpledrm change as a separate patch.
>> Usually Helge merge the fbdev patches and the simpledrm change will go
>> through drm-misc.
>
> Yes, will do it in v4 soon. Should I keep your Acked-by on both resulting
> patches (that will be simple mechanical split, no functional change)?
>

Sure, fine by me.

-- 
Best regards,

Javier Martinez Canillas
Core Platforms
Red Hat
