Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FF39606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 16:22:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=DQiWGZxD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 86D6C112AA3;
	Wed, 16 Dec 2026 16:22:42 +0000 (UTC)
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com
 [74.125.224.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 63353112ACA
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 16:22:31 +0000 (UTC)
Received: by mail-yx1-f51.google.com with SMTP id
 956f58d0204a3-677d35fd1d2so2194035d50.1
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 08:22:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797438150; cv=none;
 d=google.com; s=arc-20260327;
 b=YsbINlvR9Gbj6rru6D+jA4mTz9h1IdVVpOCPXuzMbmQDFx9YZcSKdHk2aPBec8/vvP
 zyXGlHErKskjgphCaCqadj2Hp99VWGjK2xtVrEIs+gFHSPax/H83Hz3Z8X0zpi5z2fJ/
 CWKFhVIAqCu0AxSDbTc4y6yP4R96hK643R2NLsQZapBjbnR2pe6KkZhzFz4j1N/uS/R9
 eBVj/ZtS6NYwXL5/jFOaeY93mmUVGzuv5miiJ3I522Wzc2xf4jWS11Kpi33wZhGtnhqx
 RUmyIbnCIzEZiUhdl5Hrl088nUvBsrHRvAQcBUX3QgYFOlNDAnuKeFEjSNX66kCRn0j+
 ipGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=unsku7qOk9jywNhd6gzYZVw7Z8D9Gl9VaWHDbqy9zjI=;
 fh=5TNcFszZpx/YK+n3sHr+Fii/UUj8z1Zzt/LzjBR+fZ0=;
 b=S3U3tCTcYWAaN3yKHqnfQpmxYSYARBpGk6uqKTtf52WaE+serkpbC4zEFJHhd/shpe
 Ept95srB+CjN6vs1D5ulFihx9vJFiBPfO7E3mlaI3dS/nj8KJieqRCqyU0RLWdaEpJnA
 izM2LPFWl75rJtMJ5U0a3gvUXxtS1NMzqvf2EqPqvhT8/xg8IaVLniFjTY0PzwCqBX3h
 plV7VWy5/skprb1BHGeT1WhTfB1oEepQENMChNhJPh4iqPBPoAPFaQ7MEw27FW5ICstZ
 NS0cw37sxp2acvrCTD1jV/w2uuFvTIv8aknPngZbggx711YmYiNRia/g+z/yI+tpiRgL
 zsfg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797438150; x=1798042950;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=unsku7qOk9jywNhd6gzYZVw7Z8D9Gl9VaWHDbqy9zjI=;
 b=DQiWGZxDzVFBq8KeqLymuVuX76QRJLzn693IvcEZmUSm+XytBoUHzO6ZtaD3KEfFwl
 pBCTin2Vlv5za9OmI1S6lhwH66OXVDOuSCNHzqq1/etdddsHyz5R8OkDcfcnFBDP5TsU
 Xb/laZI/qFwnrI9L04MAJFMnFOnOnVIjfSf0D8iA46P35DaRyWqkApJgZEosLLOOWtHr
 U44H22kVHySzr4dk2/pwQjiLD0XtOxuz2xxFzvIqk8SjPhTGTeiQIFST0ByxtQLTjNvY
 DezzdIZ6yqvBEd1w+K2S0OQLUe1tZuhMvaiQvuVGUapwHRyf4GeEgl2swoNaOzJaR/0K
 M9Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797438150; x=1798042950;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=unsku7qOk9jywNhd6gzYZVw7Z8D9Gl9VaWHDbqy9zjI=;
 b=pSqCZg4E2gCmxuKftEYzF7XW6lFXfYLM801fBk4lozH8JZCCZRxHtV3xRaEdIKX4/d
 lb+cYruGk/XI/bcfaQEngoieSi4BHuPMjTwv4AoKM2vu8YOxL1HCnzbHy7JwVjuQDKKR
 /ySkzCYmNhFeNYUsQ9VOlB9d6PjEvMSdS+uZk0iSdSdNbYiY5iw1b8kaD6Yj0JfN8pXY
 tGaGWBRsvcqKeA4PqHGHjBbrJYGz7wbZqVORyky9iqhGL25Cdut4LRHWNt3F5QNOtqw9
 cUYsO9YQwHTQ0sR9f1SumkyqpIODm12BafF43XucV1G/qsCFdEoRpVW6VUsCXAI+DXQo
 GXjA==
X-Forwarded-Encrypted: i=1;
 AL+hErFwHUZY4UNnmXthfg0oHsQjSB9sUZZbaAmawwS0hBvo/LSthxhkFjYsVXJ6tgfZIbKz8GWYMx0cS2k=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEAVB/IOwOKddqays9T57nRUb7GJGBNk5PDqX9hecTgr4POJuLs
 L6RrhR+iBF9zgsVPHyYJgo2Fp61VrYlvbPpViL4h3ffSiuGRp+ekVmUDkCsgoNYOISdsbfjwOZn
 +kxbvp2i16fNhYanJ7v7EOck0lFXgYlp/8gV3H4c3dg==
X-Gm-Gg: AZFdTZd8tOQGJGQWiLgDURVixkUeLiCqhr8/xEzcm69H2PXkAtPHy1jpOybcjN/RKtK
 SH3iSD1te3HV2vq2RZJ+daVuOLaOArKYQAxpVDGjJjXfgG4iXFp8mFARG9rsfdI8SXjQKrN32YN
 WDjgADAPTjHvNT+JyW+9Beff04ZGug5jdUsDH2RGpnZ+15nGk7+lcuY/CRD0bd2+K7twuShXhqw
 56q/RpxKBcLyPFBRtwDmVWnD4JsAJx2n8nmL7YOCL/nCWfhk5M6vusMMsCZpXMxfQLxKzD0u+3O
 QUesNUgu2Qrhe+KCFWD7DSDMHi0C/fwVMFbuCUv3v/WIEbH3XVp8o7GBZK+/Nk92eKDkWozlV1V
 2ywiBVCxBQd7DjhrqUVhs4ND3jUz+fPUa8aD6WENxSNVx3pXeWekE/BBpcqM3L1JwJhplWUofeN
 ff89VwqQz1Td3Lw80=
X-Received: by 2002:a05:690e:138f:b0:67c:bd6:73ce with SMTP id
 956f58d0204a3-680a5ad50bbmr916370d50.89.1797438149893; Wed, 16 Dec 2026
 08:22:29 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201-etnaviv-stall-fe-prefetch-v1-1-baead7d1f432@igalia.com>
 <CAPGwodpPRejDMKjk4ecF9CXUvjj63WVq-vHAc+mgfWO+kNDdyw@mail.gmail.com>
 <CAH9NwWehFFC+w0FfDbox497qMd3Xw7aAAJR8gHE_9s6Sx4=zAQ@mail.gmail.com>
In-Reply-To: <CAH9NwWehFFC+w0FfDbox497qMd3Xw7aAAJR8gHE_9s6Sx4=zAQ@mail.gmail.com>
From: Daniel Drake <ddrake@baylibre.com>
Date: Wed, 16 Dec 2026 12:21:54 -0400
X-Gm-Features: Aa3M54oNpPxfIrTtecavUmgp2jYj-BtIqHVLXusAsuddY20u00hCAI0AK8LEV6Q
Message-ID: <CAPGwodpwsSy99m0FaWSV5T0Cidk3f8Ko+BSbv2p3DTWqNL8LbA@mail.gmail.com>
Subject: Re: [PATCH] drm/etnaviv: Stall the FE prefetch on MMUv2 flush
To: Christian Gmeiner <christian.gmeiner@gmail.com>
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 16 Dec 2026 at 09:26, Christian Gmeiner
<christian.gmeiner@gmail.com> wrote:
> > > The FE prefetch engine can run ahead of an MMUv2 flush and use stale
> > > translations. This shows up as a spurious MMU fault. Stall the prefetch
> > > with the flush, like gckHARDWARE_FlushMMU(..) in galcore.
> > >
> > > Fixes: 2e145a224866 ("drm/etnaviv: add flushing logic for MMUv2")
> > > Signed-off-by: Christian Gmeiner <cgmeiner@igalia.com>
> >
> > Thanks! This survived an hour of my testing which would have
> > previously exposed 10+ failures.
> >
> > Tested-by: Daniel Drake <ddrake@baylibre.com>
>
> In order to land this, I am looking for a Rb or an Ack.

Reviewed-by: Daniel Drake <ddrake@baylibre.com>
