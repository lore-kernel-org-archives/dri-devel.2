Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C7BD606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 10:55:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LdV2glEn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0281310E55A;
	Mon, 14 Dec 2026 10:55:31 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EAAA510E52E
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 10:55:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797245724;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=E7U6umjpvvTkig2nbLlc7WeSgf2yRdVxWkGuAnmhURw=;
 b=LdV2glEnKIaHfTkR+CKXpvka/+CQCKy7u/rIsvT1r4quRHXvyMYq6hlBZMfcRu87Ns2Lnz
 tPe/NgQpXeBF57URKIHGeDzDSjD9Af1/AHldnuwq7ptQvGIqeVm2VvPPZhte9jxsW+0puJ
 9Ye8BmSbQQIu+YetJaDwCFi9Dr9CToI=
X-MC-Rep: binary re single
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-612-I-mrzoXnNUGeBzPA6gH_Fg-1; Mon, 14 Dec 2026 10:55:22 +0000
X-MC-Unique: I-mrzoXnNUGeBzPA6gH_Fg-1
X-Mimecast-MFC-AGG-ID: I-mrzoXnNUGeBzPA6gH_Fg_1797245721
Received: by mail-wm1-f69.google.com with SMTP id
 5b1f17b1804b1-4b764ffc014so24772835e9.0
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 02:55:21 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797245721; x=1797850521;
 h=content-type:mime-version:message-id:date:references:in-reply-to
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=E7U6umjpvvTkig2nbLlc7WeSgf2yRdVxWkGuAnmhURw=;
 b=dvNghWqBi4Omu2+nCq6U5e62/TNiiGHQAw3Cw4c7w+0AxdVFgvLajAky23Blk2X1UG
 g9GUPIBVg8TzdXWGPbbsNxqX8pV7D3HRUNWljBKjgoGteUfXvBSMvZWu9nl5uetimkx2
 p1gQVQZfeSXbtfX0E8wg514l+L2QmQ43crv+USrMQMS4nYUp/YNpKDQGZKtpjzetEAs0
 QF+sfMTH7V7Pc+p+Sf8GwqvnNhDzQHxNM8YV8W4+lkDot3B28iKfUNYKkt/oEFRE6gd1
 NtosVN3HvE5HkqcPPlMdjReZXroHsIFOa25vkO+JLpyYOTGlIwThN6RODGN/Wh8PYYPb
 aT6g==
X-Forwarded-Encrypted: i=1;
 AL+hErHIWY2k9r6/+tIE6DbXXavFlH7rIk9Ja3sahB01bnohq8oHWvxJhUya8U8RKIfg94XbT5uje1Eo9Uk=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8Qq679yw3P6KfcOTMlY1uljCoOW8VE96bUPHoBmpCTUGd3F4eo
 03tu2TveNpJRRA7NO2HanlIT4NAsZ7o6L94UgQFoCcKC/fYdwXhB72Sb2vxbWFgKMCYbclFFvjQ
 k1AL27mM2neiEgMYaqLp8IjdF/Wb4DJsZqGho3K8yb3Kt64hwIqP464EGXTfbpkQ+u1Zxqg==
X-Gm-Gg: AZFdTZc887spZN8Cd/OprV3HKURF3K4Rnt0c7QiDg3bp63iFqTBAiCCjcjQZ4Xr4mSY
 7hDnELVvKw5ZHfBMcG3ZSLYJPeFcBJfjeKCqSdnrufdDpKIdDOrnVMuzld36HvAv+0+i6GYgtUA
 8id1Lr53PbY4BaeP6HwX5IEmgbIPAAnYjQOm7i90Hc9feF7phwELNUNo2b6fMpAt2mL8+X8W3vL
 66hmZHh7I8+/2L6tSRmZcfpJJ/xA+00iUS+T6ZHJnO2+zcy6NKIwOYdrLqS7voJVKauFMduqpp5
 oJHAqwGLhqgolXRgMHmtCHcPz3ATBa6R4oYS/gqV5UUZ9n9hwj28tpZdgcvzKWZrvFdGvyusuOO
 g+173MVE0XTB5bXDw6DRK3I/TnewpbSB2+Kp9fzEm5Zg8nTo5mMgQ6XTE05he9uv0umHl4gEvR3
 Ze+a8VxZWqiEIfX9pgmExG5MtzZuQ9N+PHPHKDEGg=
X-Received: by 2002:a05:600c:b8d:b0:4a1:6992:f861 with SMTP id
 5b1f17b1804b1-4bc368171bdmr114331705e9.1.1797245720711; 
 Mon, 14 Dec 2026 02:55:20 -0800 (PST)
X-Received: by 2002:a05:600c:b8d:b0:4a1:6992:f861 with SMTP id
 5b1f17b1804b1-4bc368171bdmr114331285e9.1.1797245720258; 
 Mon, 14 Dec 2026 02:55:20 -0800 (PST)
Received: from localhost (62-151-111-63.jazzfree.ya.com. [62.151.111.63])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64cc9cab3sm9417193f8f.36.2026.12.14.02.55.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 02:55:19 -0800 (PST)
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
Subject: Re: [PATCH v3 1/3] efi: earlycon: unmap framebuffer when the
 console is unregistered
In-Reply-To: <20261210-efi-earlycon-v3-1-126a3425417c@yandex-team.ru>
References: <20261210-efi-earlycon-v3-0-126a3425417c@yandex-team.ru>
 <20261210-efi-earlycon-v3-1-126a3425417c@yandex-team.ru>
Date: Mon, 14 Dec 2026 11:55:18 +0100
Message-ID: <xlv1zeu8nnc9.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 97ebe1zPM8foxdYGJx78__VW8g8U79hdQTz14y_e44k_1797245721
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Mikhail Rudenko <xyzzy@yandex-team.ru> writes:

Hello Mikhail,

> EFI earlycon currently unmaps its framebuffer at a late initcall only if
> the boot console has already been unregistered. With keep_bootcon, the
> console is still registered at that point, so the mapping is retained.
>
> Move the unmap to the console exit callback. This ties the mapping's
> lifetime to the console's lifetime and releases it after console writers
> have stopped.
>
> Signed-off-by: Mikhail Rudenko <xyzzy@yandex-team.ru>
> ---

Acked-by: Javier Martinez Canillas <javierm@redhat.com>

-- 
Best regards,

Javier Martinez Canillas
Core Platforms
Red Hat
