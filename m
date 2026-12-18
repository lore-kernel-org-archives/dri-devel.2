Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39DC8606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:16:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=mAm227nT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9D24711359D;
	Fri, 18 Dec 2026 11:16:15 +0000 (UTC)
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com
 [209.85.128.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D33B011359D
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 11:16:09 +0000 (UTC)
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4bd8494ac86so5369385e9.1
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 03:16:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=readmodwrite-com.20260707.gappssmtp.com; s=20260707; t=1797592568;
 x=1798197368; darn=lists.freedesktop.org; 
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=EHNBPjH/8bvoEwO4R11aKdrqfgMBnKq5wQNiTWhZuYQ=;
 b=mAm227nToDH7urcxXiXAEkS8allUt/6g+MWXBdnhi9w6ANpU5ujFwR84eW1FNEK5PV
 G39M3VLXNDRKDEvQ8cf1DhVhD5VliSOol5aibo5HrI5XRW9G49wPanBS+KHcH2u+ceDE
 BGOZALWGzsIvmM++na5pVW2YwBCggh+izAdUX0LRwwm0DIM57fjq+RAnL8ED1VfTmLvl
 KUwfTY/Tj7fRtklG0QMg3qSjtMan/VQzq87U1R2SCV7EBUAQMCP4RinXjH08uyzKqXhQ
 bRgJNQrAvDHOWBDXkB+IZID5BuLmhY3mYxRQN7O4c2GxRLQtXbCTR+qdBCnJr0ZI18Cx
 h2zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797592568; x=1798197368;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=EHNBPjH/8bvoEwO4R11aKdrqfgMBnKq5wQNiTWhZuYQ=;
 b=asyqeE7x0CASfMBXSHvmqLj6hozC+t/JNJbPKm26R6Dec6lkzVnT/fo58N1dATLEU3
 uuDkcXl2MKSwaLmtjlhmGw+E44nt5aW/PKmPxo7w8E5UhT1pHUPBOOmvB4nsLNJxYMKr
 DelG4UyNJdMIusK49rSQr98K6AWB9bzsq7hS5U5sxOUIz64wNo7NGX7V94JnbqK99Uf4
 jAOlHclKylwoNuqb9f+xcJKxMKNfXHw1pm7Rby0P2hl2gyuGrACL45WV+B8n7oVM0TTe
 VAgCI7PR6jpNZJ0o7qgTG+0s+3ZnU+gvlOR4l1byL7OGalxWu9VIGwMutnT7NyeH1Jw3
 gGIw==
X-Forwarded-Encrypted: i=1;
 AL+hErErWeFrwPI+rBg8Y3097u0/ldusptT9rP7ku1E+4uYE2U/z7/IT6Mx/1oamaBjKjt+6jW40Y5sNNJ8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH1BNbrBfffNqupeE0mCiJ0qEzIz/DGfROzuH4l44LneGyQLBum
 BfUjY0ndtDWK/v94oAEz8k/3mKfl7bEHv5eMWRKmZMIt14V4/ryO/tWHg9Bly/H8XB8=
X-Gm-Gg: AZFdTZfBL1AZKz2LMT0IShuD/J3v1KFsO5KhQsk875svKrWFkuCvqGjsUJ4U3lqSj86
 Hm0OcRY3B4U1PDKwM7ZHqe6fhkBCmUav1hfNTcEBRlZEUNAZ5ccEqStvjM8D2wODxYsLoiYO7Ak
 MquZ0PIKsyQnSlWj4am+2h7iUBgHhOoEHg+zVsKW/3vkb995RJ3EsmgsUlvL5vCZru0l9eom6Fm
 gEeuONfGFqHaRzS2M1uLXUmo4YlfU7FMZGe1ycjjLyhHELteR1YqmO2lXnhG56cnHv95Gq15ls6
 p5+SzsmnX3bwBwQ0gdboo+1jCWTwkIksk3uMrR2Et/lX2UVygWlU/s/LpMr/ffK/30AGgkgvFJV
 bEARdk/HDjWlIiNaX9OLL1Z9+SwL5g9suZzO49wFXnQqsV6XOoiucbvlSjP1pLqjqCEvKZYgHGt
 MCFdM3c7HNixH8gC0jm+4afa0xAG7RSkMiZezfZVWIdxkgRKQh1ipY+rPxPJESR25AO6RAZg9/z
 eesJID2IB9o5KPIF+iVU87g9zXr6Ed9ItH6gu3pLEvsSlUahHJCMfd4HlR9QKG9EtSzB8xaeS2u
 pkUm4kidugLXNOD3Bm/gMW+vzZD+4rhfWG9vKIfjIGk/d5SpiXX7laqG
X-Received: by 2002:a05:600c:a301:b0:4bd:8fa0:17f3 with SMTP id
 5b1f17b1804b1-4bd9902323cmr115357495e9.17.1797592567642; 
 Fri, 18 Dec 2026 03:16:07 -0800 (PST)
Received: from localhost ([2a09:bac6:37aa:ebe::178:1e])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ecab643c23sm7763819f8f.12.2026.12.18.03.16.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 03:16:06 -0800 (PST)
Date: Fri, 18 Dec 2026 11:16:05 +0000
From: Matt Fleming <matt@readmodwrite.com>
To: Alexander Potapenko <glider@google.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Marco Elver <elver@google.com>, Andrey Konovalov <andreyknvl@gmail.com>, 
 Dmitry Vyukov <dvyukov@google.com>, Oscar Salvador <osalvador@suse.de>, 
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
 Hao Li <hao.li@linux.dev>, 
 Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>, 
 Roman Gushchin <roman.gushchin@linux.dev>,
 Catalin Marinas <catalin.marinas@arm.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Jani Nikula <jani.nikula@intel.com>, 
 Jan Kiszka <jan.kiszka@siemens.com>, Kieran Bingham <kbingham@kernel.org>, 
 Omar Sandoval <osandov@osandov.com>, Caleb Kan <calebkan1106@gmail.com>,
 linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, kasan-dev@googlegroups.com,
 dri-devel@lists.freedesktop.org, kernel-team@cloudflare.com
Subject: Re: [PATCH v5 08/10] stackdepot: Remove stack_depot_fetch()
Message-ID: <ayUV3AZzXCac6Wzh@mfleming-Dell-Pro-Max-14-Premium-MA14250>
References: <20261207133807.3175503-1-matt@readmodwrite.com>
 <20261207133807.3175503-9-matt@readmodwrite.com>
 <CAG_fn=X_Y1B9Te8AftBi678xYxFphs+R9xoEXQMWOGdOT2Gi0w@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAG_fn=X_Y1B9Te8AftBi678xYxFphs+R9xoEXQMWOGdOT2Gi0w@mail.gmail.com>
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 03:25:06PM +0100, Alexander Potapenko wrote:
> On Mon, Dec 7, 2026 at 2:38 PM Matt Fleming <matt@readmodwrite.com> wrote:
> >
> > From: Matt Fleming <mfleming@cloudflare.com>
> >
> > All callers now use stack_depot_fetch_into(), stack_depot_print() or
> > stack_depot_snprint(). stack_depot_fetch() hands out a pointer into
> > depot storage, which leaks how frames are stored internally by
> > stackdepot. This will be undesirable when compressed frame support
> > lands in a later patch.
> 
> The stackdepot changes look good to me.
 
Thanks for the review!

> >
> > Add a KUnit test that stack_depot_snprint() output and return value
> > match stack_trace_snprint(), including truncation.
> 
> Sashiko's finding below makes sense, please consider fixing it.
> 
> >
> > Signed-off-by: Matt Fleming <mfleming@cloudflare.com>
> 
> 
> With that KUnit fix:
> 
> Reviewed-by: Alexander Potapenko <glider@google.com>

Thanks, will fix the sashiko finding in v6.
