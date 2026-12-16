Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D732606A320
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 13:26:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=msaq2YZS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F214510E9B2;
	Wed, 16 Dec 2026 13:26:23 +0000 (UTC)
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com
 [74.125.82.175])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 73ECA10EB3A
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 13:26:18 +0000 (UTC)
Received: by mail-dy1-f175.google.com with SMTP id
 5a478bee46e88-386ab9ab619so3186038eec.1
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 05:26:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797427578; cv=none;
 d=google.com; s=arc-20260327;
 b=FpX/4p07mKpUQgAMwEO4CYQ17Qef/WOJELHX2XBE5vA21+Zk47YcYFZSaMwoFom2/W
 oLKuJS6F0+VWZWa8/oDcogIY7NVlbBqmaOeOhzpgqTZdd6Vimpf6ycKcBX6r69pgsXiH
 8sFdIZ2Vzan6ktqwfvSdoWtN2v48KgOB9Jlc8alRde7WeSkp98N8XgO3AQ0mXiVukRcJ
 TK3+tnY/DMB/Bhcsj8pGCguASaYjVx9fo+VHX0Qh6DWXhZTyoDzBMNKdfEXrFyx2LGLZ
 YlDN5E5XCNsGbsZcEDFE8HzzWSZm8o1safPnk0YNMFo9RrAJxWJVxGtP/GGpp4tJx4/a
 Rktg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=BmTQK7sTo/Rf0LmWdNo2BCbHsWR6Di68Q2OurbHxBzI=;
 fh=kYte2yWTiiF+RLGsGfHIi6wqqpHXerRBM7kTz71CbJI=;
 b=gZNyyM+O9XmOz+GGLD5iPEcDNOGdr5mYi3bXcROuE67j2xG0+/Ud5uX9gB7mIRggTc
 Jr/4sjv8+jGlFxtba9BXBlErcJxETIqi4QFLobMqnaIeJcIERmXOL/rl8p4z0yp+FX/N
 mfuRYOiavnqJaWK817MpD8NTvDg50ITnYB3/mzKZiEf+aVjliLXPSla/6wlwT3MURvZk
 e81BWuzaRnzstej/kGWkgIxQy37h7Gd89h22viDkp056hOEts86pr1pDPXOuAgb6zQjR
 6HAnOuLLJmcvs/PQCqZTye78GSVYXZ+VzjNwYNt9KBwH89e9l6GNO0Pn6mzUxkbVi7kx
 NrbQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797427578; x=1798032378; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=BmTQK7sTo/Rf0LmWdNo2BCbHsWR6Di68Q2OurbHxBzI=;
 b=msaq2YZSqiRv8Jt+Cid4cadGpQgWRsJuQEpk1z0pqVs2RwbO+Ty8k2c/OV04DJe1el
 dbtOBCJ42fLdA9IeBqfJDCGjrcxSHx6skdRZ9JKk6dEr5E4pdDc/Li1BdpA/dqogguQp
 Zcgqbk/2oCfxP+yplVkLEWpXH9ToEBrpWMnO71dZXGXl70UtmU3Otw7j8LgFZFCMeN5t
 bCfQV3zzkwnlRU4kzvyHwZ5r6ohM071qOEY0Xp7f+SMD/zUnbhekvSP93wMrrQVx/Gzj
 YcE9GOkMxoqLync0SJgdpPVOTO7i4drmChm/A/Z9tftrml7UmzvrftSSL0semGlFwUnZ
 XHJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797427578; x=1798032378;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=BmTQK7sTo/Rf0LmWdNo2BCbHsWR6Di68Q2OurbHxBzI=;
 b=1pBpCviOzqkmxM4FwCUIyX7kUH33G7USTZQQrdlGnOWiry5JLWEpRFdydeYjo74U3i
 HAmH3OGaxwgt//ykjErLlxEM/2eGoOr3iUUSjuj99jEkcS9hY3hYvhIC9tGoRAYpJsz5
 HhVHgfFDhoxxFZ439L7SiNbP4jLNLw7UeS4PdMKGrJEBjlxZMuw0Vi9tuODGo5yqTl5D
 NcPVTCABm7F8hSOcbnQX9Mcq9Zu7QiYRmWnrkvAoqsYKtSeiAD+Tm3jeK/NFFK+Gml1z
 stu0ksIv0/iZ5MS2DBg/U4MgcI/SpO0CENKL31moRGI4Pbcz9NhEEdv3cDFa/zPZshH2
 KwgA==
X-Forwarded-Encrypted: i=1;
 AL+hErF+U5Kpsyit46r3ZspxNC0kX6eprS585szZtlOHtSwMMH2+pSxyFgyJssh3ugM7aE6unkiSTcAb/6w=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEMp/Qa/gr0tTIO1yI7Y0wtf0QhFloYPa8Mf/5Roh4B/U1J5oB0
 YT0CrfqMTXB2TLYAJKB7giMZBbOJqWR3dtLU8R7C4VYYYBY47TlJT1uTf+Ye/vCjIzQ5l3Jw0nd
 yZMaLov5ginLhh39GdW0sasB3LuPVVhM=
X-Gm-Gg: AZFdTZeAjbAmYD6Y+K9sGzvU7oufNMoGf91pbvWffwzdy3bNtWaEheL0FX50nc3JZYj
 mtQ0o4JtsQ+rTPfuvEP8kPQTBtMDu2s/kwxxcFQJ+8yALjNgkkAnoJhkdKeURrTKHdn2lphQw6/
 zhoplaJ6GVQjDzBP057nROaLA8YWSrlsgz27F9RhRYKol+AWxYF4MEw83QePlJfXH18fxejTaKr
 kqYqQyQ+2dCTZUqVs2RsXxI1ELMUA39VwHcJV/8nMtSMpQECgOvUW8No/46+TAU5Dkigcb0Ko4p
 ZbssyaQRPrQu12eMc3hRlKtXd7RUZu+xxKcZziRpQtJsc+4h7vweeRbHN7LwFTNYfOYjDHyIs4j
 86iXFWWVJ3tzpMBwbo8HcA3PuEZb9KyQP7EPQzPwoJpaQpb2CNJQ8ROaJyd57pyD3eKpbR81c+1
 Yav17LMz36lY7988o=
X-Received: by 2002:a05:7300:542:b0:386:b070:6f1c with SMTP id
 5a478bee46e88-38a543d5fafmr3782918eec.21.1797427577481; Wed, 16 Dec 2026
 05:26:17 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201-etnaviv-stall-fe-prefetch-v1-1-baead7d1f432@igalia.com>
 <CAPGwodpPRejDMKjk4ecF9CXUvjj63WVq-vHAc+mgfWO+kNDdyw@mail.gmail.com>
In-Reply-To: <CAPGwodpPRejDMKjk4ecF9CXUvjj63WVq-vHAc+mgfWO+kNDdyw@mail.gmail.com>
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Date: Wed, 16 Dec 2026 14:26:04 +0100
X-Gm-Features: Aa3M54rAT44q0oEMw6Z0JPjSbWR0exnsKsI1TsJWa7GmOReOZfpHNI-ND8CDPJM
Message-ID: <CAH9NwWehFFC+w0FfDbox497qMd3Xw7aAAJR8gHE_9s6Sx4=zAQ@mail.gmail.com>
Subject: Re: [PATCH] drm/etnaviv: Stall the FE prefetch on MMUv2 flush
To: Daniel Drake <ddrake@baylibre.com>
Cc: Lucas Stach <l.stach@pengutronix.de>,
 Russell King <linux+etnaviv@armlinux.org.uk>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 etnaviv@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, Christian Gmeiner <cgmeiner@igalia.com>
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> > The FE prefetch engine can run ahead of an MMUv2 flush and use stale
> > translations. This shows up as a spurious MMU fault. Stall the prefetch
> > with the flush, like gckHARDWARE_FlushMMU(..) in galcore.
> >
> > Fixes: 2e145a224866 ("drm/etnaviv: add flushing logic for MMUv2")
> > Signed-off-by: Christian Gmeiner <cgmeiner@igalia.com>
>
> Thanks! This survived an hour of my testing which would have
> previously exposed 10+ failures.
>
> Tested-by: Daniel Drake <ddrake@baylibre.com>

In order to land this, I am looking for a Rb or an Ack.

-- 
greets
--
Christian Gmeiner, MSc

https://christian-gmeiner.info/privacypolicy
