Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EAE5606A685
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 12:54:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QFkPlRZa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B28E110F23A;
	Tue, 29 Dec 2026 12:54:44 +0000 (UTC)
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com
 [209.85.128.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 166AA10F23A
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 12:54:38 +0000 (UTC)
Received: by mail-wm1-f53.google.com with SMTP id
 5b1f17b1804b1-4bba60271d7so56717055e9.2
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 04:54:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798548876; cv=none;
 d=google.com; s=arc-20260327;
 b=NwYl9c409jNQPDgJV+5jyoiHCYAX6i2PVrsMFyc50vv9HDuEmxR8Zz+6PFl5eyAPT0
 HE0sOsFQOJW1H2TRbTHSePeSOXxhwDEOtWM7z3JmOMa8ZPA4QWftsBSsqLwIrF+5rf3x
 EatrwW8PC0OE0Nv3hAL9jFPBw8RzdJP4ZzIod7LoCDdv3TuzDMRDGtV3ZQeTEceLnVTc
 oXfBD6xE91pX0fSVWA+nz4l567NWzjnhtzJ3ZNc/iGBujeh04G/v5Y/Pdm6jWnMnxjrG
 k1RUSSnaxDOrXZ8InmO9/OSZ6L+e3ywvxUdcsWSV/P3mbHeeGcXLckfNKoLvV6S29eaz
 fPCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=KFT8t0y/8cAFn73DYlYpZwowLvjugUOqCFtJsWfVnlo=;
 fh=7ZtFh7+MyEf8fK3khqZe38ubeV3q8paB4Ex/Khrt5jg=;
 b=p3ozj2yONqoNaXThyhQLybbPV6uSHqEVRhShJu4wWtysURldQh9xK2YDGdiOz/2v/Z
 coQva0b1hTj6/Jekq1Ynxi5EvZabaOpq+rpI3hjMpxlmjj2Aom+T2eNIg/ZcOHdO9b/q
 8rtgM2bk0A+dfZ0rBs2Y/xvsyFW6Lc6Pmcv/Hm53DwcUMnD5m6M+ueN44XZy0bFieqr5
 P8MrAEtryeJcEno3RXo4vOOKegmpaJ37AkjbR1lSB0JiUqIKwzuKx+Xq/xf3t5F2DHJV
 HtS8PBWGzbin2GVHbEpNq1YpXG2pllfevPf/jjbcFCi/zxWI2B9yVV8vsTH75JF+DOox
 bjKQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798548876; x=1799153676; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=KFT8t0y/8cAFn73DYlYpZwowLvjugUOqCFtJsWfVnlo=;
 b=QFkPlRZayD+phMI1FH4ua59gA2b9uFbrpkCgZhyi786LmcePgzUTop6Ui1/oHR1cyW
 unwsKXlj3+FbNR5mJgqJDMYAosit74nsbF6AozvP4+71puvbDejYxg4RuSGTrJP3abh5
 htyJu2eyJYm1k+TnIWzT8Ha6aHNT7sttQhT8Tbwh6OepZvKTmNL3cJ0bZxNq5CbolDiQ
 q8uJeuQpOBGMd4McphwCSG6dt9xUggCdguSeNUBNkN/uuKzkhV+UEei5e5gDOgBWRtw2
 OtUnVZHbwSg4P6c9zO4HOkujlX7oZGYqVO/u8a7pFiCVkVTwnucvr7CGWbM9FjRqR0tS
 3+VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798548876; x=1799153676;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=KFT8t0y/8cAFn73DYlYpZwowLvjugUOqCFtJsWfVnlo=;
 b=TB9IRPDwtPD5h7itWG/UbaONGlS1EVsX5hTjUwPFi7IJ/Wb2vzkDwJSliF+QxXkIHG
 vhF4oxaBOvtwKVV6DbVq/MZncta9d06vqk5zHJLXte0tT+Ls5VIi0wTXO6VLH5hBZDQx
 SWEX6xNIYHZhJBYNz5KwZHt2O1M/BGBHq79Cj7arXPusPh6bXtWke33y8dLofNCaEkbM
 L4tZPDOGEmPAfBGb7wo2CuUfAhdfssVANvTMzZJP0xlKy/y+ib7izWsdCCThVA1G8c0k
 VOOgC7YKDfW8GEFrWcV/sx/AhywkAmcs1Fg8MkmhgFKtIiU2f1y2h388nyxrJWIz616s
 LR6Q==
X-Forwarded-Encrypted: i=1;
 AL+hErHUZJiuweRMLqtYdJ/R494IeGPDv2aAe2jNhXzcHF/NF6NiEsUouqJXZlmvQuvWdc+Wwk75C32dt/w=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF2qgu69JE2OQBtclrWdT+MtAzd3vPo5lUiQ7sqG1fGg391yd6X
 Ql7ESvw92owFCcXkDVNA6Yu8qECLpyjw6Vu/w8rymtmYV7DJi1r99jQW/VcXkY4yPMRBEcEodb4
 vgITwJmym0R3Rttd5clPSTHY5He7Vv90=
X-Gm-Gg: AZFdTZeiZH/avmnvyArBQpuj3ILnr2qNCMDz6BI2476jTGLvNAZvg5e+nEAlzfUT7Fh
 yrRT6xju4IyQAflcEm9P+eTE4Ronw2tuvu1TTqMR9vkJLrQREToCaBVJbr2F9VgBo4hbyYh5k47
 77GkT6URV41hxt8os+IfC6G0J9iewYWhExxlnlGnT8nSc+ok0u+LlpG5uvpxEBWaaapwyQjN0uW
 mnFg/uwn4lTgt9P95aTEJGfJ1KQMKsDBn2sen3Kg3nKarV2C9iMvRgh61mETcIHRTn4vGxvrhbd
 jW5PXpgoJVrv6T1Z6EvZObF4PWdavVtz3Npb07E7SSxD2QcYzN8Tie/HwcrU/O5qsMpWBa+wr20
 +/Szx0Ps1OdcYuscXda+hIlwaT8qYHcPXIAKvlAq0NCg5BixMM00SExibF8P8vCAlmXTtgyeM3b
 LoxK7U53YRJRA//D4=
X-Received: by 2002:a05:600c:e554:b0:4bd:b2e4:9896 with SMTP id
 5b1f17b1804b1-4bdcf85eba8mr315328465e9.3.1798548876426; Tue, 29 Dec 2026
 04:54:36 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261227190710.877490-1-gyula.sbk@gmail.com>
 <20261227190710.877490-3-gyula.sbk@gmail.com>
 <sashiko-outbox-289771@kernel.org>
 <CADpv5=0UUbrhQKH7Y=ckc_4PTDe4gV4UoqHB4YCW8HtP94mScw@mail.gmail.com>
 <a6315c6f3d306731f64393526805851cb92be0f1.camel@gmail.com>
In-Reply-To: <a6315c6f3d306731f64393526805851cb92be0f1.camel@gmail.com>
From: =?UTF-8?B?R3l1bGEgU2VixZFr?= <gyula.sbk@gmail.com>
Date: Tue, 29 Dec 2026 13:54:25 +0100
X-Gm-Features: Aa3M54rxLeJmdawuyfHkvtyZ1L8-J5Ky8lNefrzM43-r7uvkTMqxiwJChC1Htcc
Message-ID: <CADpv5=26Hx=XU20n79o2ABtzLQ6SfC-T9OQ--EibFV52MH_qOg@mail.gmail.com>
Subject: Re: [PATCH 2/2] drm/amdgpu: don't set the valid bit for doorbell PTEs
To: =?UTF-8?Q?Timur_Krist=C3=B3f?= <timur.kristof@gmail.com>
Cc: sashiko-reviews@lists.linux.dev, amd-gfx@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, Alex Deucher <alexander.deucher@amd.com>, 
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Can you give more details why? As far as I remember, retry faults used
> to be enabled by default on GFX12.1 a while ago. They seem to be
> working fine on GFX12.0 at least, so I'm very surprised to hear they
> are broken on 12.1.

You're right, it used to be on, so "always" was wrong. What I had in
mind is f16f5f0ca1d5 ("drm/amdgpu: Disable XNACK retry on GFX12.1") from
7.4-rc5, which forces noretry=1 on GC 12.1.0. Its commit message just
says it "cannot be properly supported", nothing more.

> Unfortunately the bot can't reply to your response.

Right, so I went ahead with the v2 I offered there. It drops the system
bit for doorbells too, so the entry looks like a cleared one:
https://lore.kernel.org/all/20261229124042.63203-1-gyula.sbk@gmail.com/
