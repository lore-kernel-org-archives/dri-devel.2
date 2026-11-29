Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BD94606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:17:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RGUl4r4U
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C322510F1B1;
	Mon, 30 Nov 2026 15:17:21 +0000 (UTC)
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com
 [209.85.128.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 46D4310E245
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 16:40:24 +0000 (UTC)
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4a2000d5fb1so56248605e9.1
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 08:40:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795970422; x=1796575222; darn=lists.freedesktop.org;
 h=to:references:message-id:content-transfer-encoding:cc:date
 :in-reply-to:from:subject:mime-version:content-type:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=FDwglqMz7iJCbpFAIqoDDGQ92oJu7DQwAK5LyXHbs9E=;
 b=RGUl4r4UJG7L2BHxLcmviYRznRX8nYsZV6cnubPkSd+uHY74/SuFQVEsdEFlfVxzI4
 4UpwJnQkrRsrXpi9Y3GmlbieHMtj1ED4kKjm+1nGxnMWynQOzqdG6NdIyVu5Gb5+hXBq
 jtbOPIfcpAP0ujda/97xUPyBn1swiOAY6yZHT5ZDQr0013rcV4SGwaIfM1TgDowcIpiO
 nOiDaaz4bto5+/suv6KhkR0FXVWyO+mdufSPCmFgc7tVmugAamUYIe79/1qqJ5RiOv+m
 a41++nI6eq4TOvqUnrM/ANi9kjXqtA51724iOJfzeV80Zdd97rPmK8nuUkx0FMmeuUp+
 i/Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795970422; x=1796575222;
 h=to:references:message-id:content-transfer-encoding:cc:date
 :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=FDwglqMz7iJCbpFAIqoDDGQ92oJu7DQwAK5LyXHbs9E=;
 b=iKc4ZRTfMhFJ8Qkf0uMkJzK8Hhr+OKS5ibAq8JrNd+t4BheSwHl653UkJOhqbppRUr
 TWiieGg0aDAfVZhoPSw4u/f6CudtAHwaVHPvMzCYtL7g3sqZp6JWwJrIbFhmKHL1znUa
 o7HSq91gPJ9up8k5Df4cDte29q8uqaVFEqMwqkK+crOB1TYz7qYf+6UWoIi4q5fLa/uz
 w5jY1rHO+i7Aj0B7pqnsWqpflXuzf4r3D87pIFyDHaOtpDgFMh/A6Jip5J9FNR/5bJqG
 JJH1m7XMI1elinQBH91DjnjHLWhnHxR/hhV6zc/S4MHEqygXZ5hLqjWNdlcvAGo8TJ6H
 MitA==
X-Forwarded-Encrypted: i=1;
 AL+hErEr3lgMNa4lYyUyF4N2Gh4q8fmXFK6txRWtYJGEoOiIfNZ0f+hhwiIsvFRtybPnIn5VGvc2v57N8og=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/LfIWS8cNKtSGy6+WRCYiTT+o9+Pl1QBvnbetZnvHum42ZvMDI
 1cGcdwHRFyhUOhzwsDpNIWiwNL4lgTEXylXKoUdFnLYC1q2ZSpygTeQ=
X-Gm-Gg: AZFdTZf5J6eYmkeoG3mxKmK5I4Vg4sMSwYNMVW6mkITZXLSawGzeTCujjDe+3u4RXZu
 AB5DV6CytV3Yp5gYtkQfMo/s0x+T7og3LEx35j98KP631o9HNyR3yLNUkFbKN+IUFN9iGn5Kqtb
 BpByft09f++G4nC2msoNzAaQrwBWIQiA6keWkKDANTfbdeT76WmNvTE5CavDVUEnmaCQDaEflB5
 KHn7L/xtRYVy2Wmpb5myuQfZsMz/IfzupQKGqgBvKND3qR7VIhy+yQoaA1QRxk0yHryfwfHLOcs
 f7voXO2NFZJdP1TO6H6uMcmIoZHDWpyhrzm2KQHAnqr+FXzr7d7DgvH0tyVVamvSifYDIx1Iqca
 CKBoK6kxk3q83xJhY4KUVMMV+AhgAG7FcU3GLouyZ85QiLnhZ68qvr52u428OayKfSTSIm81RmS
 drGoL5Gi5jasdZbOSwvO8TkQjio0smqdYQOM0K2gHrM9bC7zCY1f5b4LYDpUZ7DR9CdHokvkxWA
 yy9ZMJJlcN2kS0wu4S3PB7ghn+hPxgbdVowTppCxnCX8ipoeTLvMdyI+4mNVz6NVe6eEcrFjq3+
 +yDJyxsLLZAQdCK2pD3vO8eUpv8CqElPri/UEIUnj5ahbvzKajS85QKAO/LJRZzkBAOgciYY/q2
 LcNCIZcnfng==
X-Received: by 2002:a05:600c:3b8a:b0:4a3:59c9:a754 with SMTP id
 5b1f17b1804b1-4bb8892da25mr610681205e9.22.1795970422394; 
 Sun, 29 Nov 2026 08:40:22 -0800 (PST)
Received: from smtpclient.apple ([151.47.227.74])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb8849247asm883526845e9.7.2026.11.29.08.40.20
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Sun, 29 Nov 2026 08:40:21 -0800 (PST)
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: rk3588: VOP IOMMU faults at boot while the firmware window is on
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
In-Reply-To: <20261129100436.290926-1-gahing@gahingwoo.com>
Date: Sun, 29 Nov 2026 17:40:09 +0100
Cc: Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>,
 Robin Murphy <robin.murphy@arm.com>, Heiko Stuebner <heiko@sntech.de>,
 Sandy Huang <hjc@rock-chips.com>, Andy Yan <andyshrk@163.com>,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>,
 Damon Ding <damon.ding@rock-chips.com>,
 Jagan Teki <jagan@amarulasolutions.com>, Lucas Tanure <tanure@linux.com>,
 Sebastian Reichel <sebastian.reichel@collabora.com>,
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
 iommu@lists.linux.dev, dri-devel@lists.freedesktop.org,
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org
Content-Transfer-Encoding: 7bit
Message-Id: <47C82988-469A-4998-97EE-1D7E770C4EFB@gmail.com>
References: <16FDB47B-9986-417E-B081-89A381BE9411@gmail.com>
 <20261129100436.290926-1-gahing@gahingwoo.com>
To: Jiaxing Hu <gahing@gahingwoo.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Mailman-Approved-At: Mon, 30 Nov 2026 15:17:20 +0000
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
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jiaxing,

Thanks, that fills in a lot.

> A CM5-IO running Fedora (where rockchipdrm is built as a module) showed
> none of these faults across 16 boots in September (7.3.0-rc3-next). I
> suspect clk_disable_unused gates the VOP clocks before the module gets
> a chance to load, though I haven't verified that yet.

With rockchipdrm built in, the VOP here binds at 0.23 s, with the two
stall timeouts, long before the late initcalls that switch off unused
clocks and power domains (around 2.8 s). So I built plain v7.4-rc4 with
DRM_ROCKCHIP=m and booted it three times on the ROCK 5B+, changing only
the command line:

 (nothing added)     no rk_iommu errors
 clk_ignore_unused   no rk_iommu errors
 pd_ignore_unused    two stall timeouts and a page fault at 13 s

In all three the module binds the VOP about 0.5 s after the late
initcalls, and the bind itself is clean. So with a module it looks like
the power domain being switched off, not the clocks, is what stops the
firmware window. One boot each, and all three had
drm_client_lib.active= set; a built-in kernel with that option still
shows the timeouts at bind.

I have not seen POST_BUF_EMPTY or a bus error here, only the timeouts,
plus the page fault line on plain mainline. On mainline the same pair
comes back once about 13 s into the boot, which may be your "on every
DRM enable".

Quiescing at ExitBootServices sounds like the practical fix for now,
and it is probably worth raising with the firmware project for this
board too. The identity mapping would be nicer, since it keeps the
picture, but that is the get_resv_regions work in rockchip-iommu, and I
would rather hear from Robin or Joerg whether they want it done that
way.

Francesco
