Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AA31606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 22:44:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bg6ul7hC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B227C10ECB5;
	Mon, 14 Dec 2026 22:43:55 +0000 (UTC)
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com
 [209.85.160.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1FA4310ECD0
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 22:43:49 +0000 (UTC)
Received: by mail-qt1-f174.google.com with SMTP id
 d75a77b69052e-55fc7e8596fso665301cf.0
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 14:43:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797288228; cv=none;
 d=google.com; s=arc-20260327;
 b=IUZIQb1NbF383v0IzNyuDuQpLo1zRk1JAsj2/DKGtSxCNl4QKM4CkxDZcSQ6fz2HXi
 S70zA1fkWx9G9NLZUu55mVRqIXDQwsOB2+lG3I/x1EUKS5pbTzfFWscrrU4M6swr6Dz9
 YyjLGdu/HxZKBvBY0sz7Op8tqUTISeuZNuy3u05rgY3AQo02IUG6jj1z8PwUyzQMqdvD
 1nhk1c9s3hpf4KhRlWgWZ0BDDxINxdGV3ALDqHtLpyfq6gAzev1bdf6PMDQ8i625PCV9
 OPKB04yHpGbGvWw8fXdj6kcYscn7u4tsR4tQbDRMyCWFlvjfhKWJVEGErbzP1aNS2Obm
 H3PA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=6yi89f+cQbTWwmf31Vq6cbrscXSAjF5iuMhGganhxHA=;
 fh=NVB0JDF8nMZx6RUqmsHwe5WywYAZgZ8CoPpuy82tME0=;
 b=hleZJOZnJ+B54znlQQGJ4QixVyqUv0WgcNmA7kSCpDUW3IGXC1U/MPfSyqYegS1FcT
 VGypb+FJvEyyEGw+3Jr80lrwVWQCKJ/N6Ymwg2nzcqP48Xzc929LjW+UoIIb6PAJwNhq
 TYJ+a/jtvL1LhK9ZhgmGWmbeQP0T7l6BaC6KnPs3ri1KlwrMnpzODeeBXRlQsn3jcWCG
 zaT4rd6AoaKhmklZHZ1vYNzbSWP2u6V44Yn8y5FdH1Hgxne0c8y6j9lAtH4Hb4FxHfKa
 JfRQV/WuCkm+xif6zx7MF4yg1UoiXDwyhuywYq4+0OfK/0IrU+HW+CM0BUR8jMYTXbZN
 PXAA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797288228; x=1797893028; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=6yi89f+cQbTWwmf31Vq6cbrscXSAjF5iuMhGganhxHA=;
 b=bg6ul7hCYRO9DOw4lP9zv02KpMZaDIQnmXrOIlgcejhDLcdvXHSAI0Fpfr9G5qJY47
 6ijJxnLeoZ9+vHXh/yZPzP2SliwBNqmEv1aEixUiDT4tmSSD+e4AwWDwirViy63qXVqo
 iXjYTbWAkmf3q/L8ElIVKPrjtwtuwicBdyWjgL9BrU/rTKHvWnjejVVWvoRKVbV/3tAq
 mtbUJCkw+7QjrFKgT1J208oTdZz7b4vMR9hre/LwrYLdhimRvZg7UH1MQfPaz4fKqEuD
 1UBCTkozc6BviiRYv/x6YurKVqwbV5cO46xXEyTAkQITeelzs83+1TyrAqU24BI161Xb
 QXsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797288228; x=1797893028;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=6yi89f+cQbTWwmf31Vq6cbrscXSAjF5iuMhGganhxHA=;
 b=L99/w7+OzkOHgNzS9/Fzt3Ro4dtAvZibo4xhtbcU5adMPb0fiHVUOfMzzfDL74yOAk
 yyRVEPz7mnnN2lFGhpN0jZUM4PSxn1fVpAI3B0Q6R5zgEvdp9UtQkDLTIqZphvsXzpxh
 mzmz29fgjfdn8Bbm8QWLw+tmXOb2o3ENEeZxU6kV147dpzrtyXS6VtStA+5VuTINYV5w
 sbmFUcsrJ+LV9G4mgvMDm8ci8hSUoL/So+29zcodbdFY1IU1kIJUvwaBfAqAhpo5NGN5
 J9jcPhaMZBkBFObgWZ/NI5UeQa+mmuGX/QgL1xUEPErUiMOgIP/JPqFcgZPfGNfBJ6+E
 nXtQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGYV1vckb4uLhVm2DQEy+RHaol2oJMmlunbp3ZXQa2MRAFmz4K+xJXPL2iLe4Xev0EUm1O7LuBK2kI=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9FEr96VeFe7J5nQvUjS5jQlW9KlCICCA9y26WfaaQGhCXrheyy
 cl3PjSfKL6q1Bmrl2ODr0PrbFzxabeKFs2LWNaIf/5kojUKmG54UKtPKtmsIUHOoUuerSYTnoI8
 t90K3yueDtgi7v/nZaWcLyvfBkpU3w0s=
X-Gm-Gg: AZFdTZfBozz+Ect/5SE4YWc+LXJn0UfkAFmkosIUWicpsD0ZP0m2bKvJ3Y0r2ptHIe9
 Zk58UcS+yoChxNUwm5T6Qissv5XBe6PTQELgckO45hspVn+uEXVjfGFeevVr7uz56Slu774ebmX
 U25EJu8LHm95UBsMkfbN/FrFan90abql/mdPxWraZlG8N/6DbICwgrvUT2nrAJxFPX2y1Vq5fVK
 pnQktTAPGch/pOwKghll+tcX0tOqDIQv7eAsZbFn90Ysn65SbGdQWt4mby73ZnN3Ytzvm+p+SZD
 pkL9kBHaDJe7Ha1zcYB94JG/Vy1dml37K78R9zUxlBQcK33NnLwOIN2p6vv42bDP3jt2Cp1PLP5
 6B0/NO8QOnrCT48DYxqr7ElkeLQEiGjTI2K4D6pek3CDIrTo+hq8sWRAWduS1OpFFsCLnnszVbj
 gAXH8AvRstxFgmxKpcw3ExtVM=
X-Received: by 2002:a05:620a:f04:b0:94c:9c60:bf42 with SMTP id
 af79cd13be357-94c9c60d207mr576542985a.16.1797288227576; Mon, 14 Dec 2026
 14:43:47 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214222318.17420-1-mohamedahmedegypt2001@gmail.com>
 <20261214222318.17420-3-mohamedahmedegypt2001@gmail.com>
In-Reply-To: <20261214222318.17420-3-mohamedahmedegypt2001@gmail.com>
From: Dave Airlie <airlied@gmail.com>
Date: Tue, 15 Dec 2026 08:43:35 +1000
X-Gm-Features: Aa3M54p89lpWgTDSPnU0T8La53nb3-s6YzHodx2f4qvyWxU5Xxkb0CVEjOz1zl4
Message-ID: <CAPM=9tyPtsXnmhHW9VqEaZJVHpSc0OqhXO+qqMOXRWEJMu+jOw@mail.gmail.com>
Subject: Re: [PATCH 2/2] drm/nouveau/bar: implement XAL_EP UFLUSH for Hopper
 and Blackwell
To: Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>
Cc: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, Simona Vetter <simona@ffwll.ch>,
 Mary Guillemard <mary@mary.zone>, 
 nouveau@lists.freedesktop.org, stable@vger.kernel.org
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> --- /dev/null
> +++ b/drivers/gpu/drm/nouveau/nvkm/subdev/bar/gh100.c
> @@ -0,0 +1,45 @@
> +// SPDX-License-Identifier: MIT
> +#include "gf100.h"
> +
> +#include <nvhw/ref/gh100/pri_nv_xal_ep.h>
> +#include <subdev/gsp.h>
> +#include <subdev/timer.h>
> +
> +static void
> +gh100_bar_flush(struct nvkm_bar *bar)
> +{
> +       struct nvkm_device *device = bar->subdev.device;
> +       unsigned long flags;
> +       u32 token;
> +
> +       spin_lock_irqsave(&bar->lock, flags);
> +       token = nvkm_rd32(device, NV_XAL_EP_UFLUSH_FB_FLUSH) & 0x7fffffff;
> +       nvkm_msec(device, 2000,
> +               u32 done = nvkm_rd32(device, NV_XAL_EP_UFLUSH_FB_FLUSH_COMPLETED);
> +
> +               if (!(done & BIT(31)) ||
> +                   ((token - (done & 0x7fffffff)) & 0x7fffffff) >
> +                   NV_XAL_EP_MEMOP_MAX_OUTSTANDING)
> +                       break;
> +       );
> +       spin_unlock_irqrestore(&bar->lock, flags);
> +}

I think I'd like this split out like

https://gitlab.freedesktop.org/nouvelles/kernel/-/blob/nouveau-bar-ltc-changes/drivers/gpu/drm/nouveau/nvkm/subdev/bar/gh100.c#L44

I also don't think we need the spin lock here, the hw design is suck
that each thread can get it's own token and wait for it independently.

Dave.
