Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E9CC606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 11:01:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=W/zKxHZk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A30C710F4CF;
	Mon, 14 Dec 2026 11:01:29 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BF74010F4EF
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 11:01:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797246081;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=LbjqvYj0w9lx3cCk2MDSd2v9nPwbC1K3DVefjd/Qif0=;
 b=W/zKxHZk+X4v3BRNTkATFCaZc8uJQ4Qu9H9aODTO0Lt+ptYJar0ncCwS02abomCJ2LghSB
 RpjfXxCLic/MHWZdlxGFU/o+qfS/2GDT4oteQ1QSmbpCbyAWjoOv2JppwRhi6Ky9jLMc+z
 +Knf90ukie39X7YV0TEWecOszknPu7k=
X-MC-Rep: binary re single
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-282-bqEieBaAPhezYYFhRgBYwA-1; Mon, 14 Dec 2026 11:01:19 +0000
X-MC-Unique: bqEieBaAPhezYYFhRgBYwA-1
X-Mimecast-MFC-AGG-ID: bqEieBaAPhezYYFhRgBYwA_1797246078
Received: by mail-wm1-f72.google.com with SMTP id
 5b1f17b1804b1-4bc3441999fso16196425e9.0
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 03:01:19 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797246078; x=1797850878;
 h=content-type:mime-version:message-id:date:references:in-reply-to
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=LbjqvYj0w9lx3cCk2MDSd2v9nPwbC1K3DVefjd/Qif0=;
 b=BQS/lXr3ghiMncOcZV7kQ/vThHwcmPmRKjriNP2HWZQXZ0IP7KgMTagHeoFRs0P9s4
 KATtbuXO5mWwJrpV00Pql29+E2mit+bxFKKlmg901aKfUpDBbotjBHFnd+F8IT5GO+jT
 9ripHtXVmYoz5Yb9fnBmfCxoiCdjNSuS+g96GHP0jwkgx/HwdUzDdWZ7U443S5Z6jMfx
 Ckr0zwGgn5DHJjd2TUbTdrqNovFsMSUEdv60OdtNS4hHw6aRA6ODjxO+jb4Wku7OxC6/
 5ilkloCaLPHCel64PAMdvXdmBRGA23uOnDeY0El9Aw6pxKHoiLRNS63t7qoCni89AD4H
 SPtg==
X-Forwarded-Encrypted: i=1;
 AL+hErEaVMLSHRNzpDYggHhH5hhRBzoRiWC/3VeHcMvp+221CCe7TQ4IJ3uCTY0/EmgPD+5oFPVeP6HA304=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/JHUTGTBjiCUSTo2bYniDMrkUJcK0OOwIOU4cg03IeC71Nlydp
 1I8JeRCPkNc/gq/J2ywhX8eKQFBn9wNLRsrpYGuZTkNAVCMq4s9sCSRQK7MuKXYikaamAffpebR
 799cL4CIdh7YWa0vWcMX9ZaILg9vx1q72JG9GwXMIWzCgYhBa8ir6xCKSl25DKE5MSQZLrQ==
X-Gm-Gg: AZFdTZd5NRIbS6md6+X2e0czxN7rHvEtIQ7S56rC+j/BFMCmaNtDGC23UxbZLsrXnGu
 Xtr8SRF9P+MJr0WA72ag8zqXibXTEfF0SMsNt7nBiiw/jeTEQ/c2HkHuXGjDNZxJyIVs8Aiw+Zs
 E8vIlrYxMixelfEcwkVgyo69DhHnn+Pi3iiZG8BOdZ0FXccpaq3EEaIBQ3NsaD5G/64Kn4mXjza
 3D3/kQI1JakG9eCgAuQ10YhsDQSfqkF6JQtJR6xjqUZz62vPEdxmWCleJwd7onEfnmHnKFzDmma
 5p9getRniG6H9NhKtJNkKgiFBGrdiyl4VX3+5/jjyMxRnu2+Zpt/Ib175ksr0KqlYhmuEcXgxmO
 CZ2z+6oDdW7VPHLIxlX/DWgb0a3Xh50GKYj3EV7Et0yGWrS4r2i/AL/Fa7vUXrournzPXXzZBZQ
 VVyM/Lb/W8foF5eYkFudBqHBc+xRbZfub3E+PIcTQ=
X-Received: by 2002:a05:600c:c4a7:b0:4bd:7fd6:e23d with SMTP id
 5b1f17b1804b1-4bd7fd6e387mr64761345e9.4.1797246077788; 
 Mon, 14 Dec 2026 03:01:17 -0800 (PST)
X-Received: by 2002:a05:600c:c4a7:b0:4bd:7fd6:e23d with SMTP id
 5b1f17b1804b1-4bd7fd6e387mr64760755e9.4.1797246077101; 
 Mon, 14 Dec 2026 03:01:17 -0800 (PST)
Received: from localhost (62-151-111-63.jazzfree.ya.com. [62.151.111.63])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc393c6576sm83056045e9.0.2026.12.14.03.01.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 03:01:15 -0800 (PST)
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
Subject: Re: [PATCH v3 2/3] video: acquire firmware framebuffer apertures
 before mapping
In-Reply-To: <20261210-efi-earlycon-v3-2-126a3425417c@yandex-team.ru>
References: <20261210-efi-earlycon-v3-0-126a3425417c@yandex-team.ru>
 <20261210-efi-earlycon-v3-2-126a3425417c@yandex-team.ru>
Date: Mon, 14 Dec 2026 12:01:14 +0100
Message-ID: <xlv1wlpcnn2d.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: bYhC1sNBK3NWyAktDPGgaW0YToQI4QKWNaHot8QCzz0_1797246078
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

> efifb and simplefb acquire their framebuffer apertures after mapping the
> framebuffer. Move acquisition ahead of mapping, so each driver claims
> the range before accessing it.
>
> Also check the framebuffer size against the memory resource before
> simpledrm acquires the aperture.
>

I think is better if you split the simpledrm change as a separate patch.
Usually Helge merge the fbdev patches and the simpledrm change will go
through drm-misc.

> Signed-off-by: Mikhail Rudenko <xyzzy@yandex-team.ru>
> ---

Acked-by: Javier Martinez Canillas <javierm@redhat.com>

-- 
Best regards,

Javier Martinez Canillas
Core Platforms
Red Hat
