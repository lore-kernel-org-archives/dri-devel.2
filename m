Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72D33606A32F
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:16:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Kvb+BtvW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D4960113A03;
	Fri, 18 Dec 2026 19:16:29 +0000 (UTC)
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com
 [209.85.160.182])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AC80D1139FA
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 19:16:09 +0000 (UTC)
Received: by mail-qt1-f182.google.com with SMTP id
 d75a77b69052e-55fd54d5d91so20675111cf.2
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 11:16:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621369; cv=none;
 d=google.com; s=arc-20260327;
 b=jNXFeF1riGNRLr1DuV5hW78uPsm6Th3RmLvrLBfggc6chiLHt8xaU7hOjvDx97wVLR
 L0p4Wc1oHQ5V2yXEeyvqJ8MXZKFwgZncEgCLK4blREExUy5uB/1Ze5vIAAssGD6bMW1r
 HXtv1B7sRaY7r3uEQH4aGmVo2EYNFcDBOP4EHBLuYBhA097b9b1LTNrM3s3mXX6DetOx
 WQV/56ZxN3x8DEA7iFX0MTq98P4dWJFbYGGRb4AyEDWzUSok6UjYI8CjFSBtRXoA1XV0
 ggqmRWeKLBC94jlBJLHEfFi2UfqGcmE2AD0CVSPk/iMo0pLZV0JW4CRY90fwN3Ac6arc
 0lig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=DZCPE1c6uVQzjAUzcB9QEwOvfAgNIWEWCHzTXukEGj8=;
 fh=IIZLGLvqJHOZ/Y6yjnfLg28uZERTfnwkBTOsXrM/dao=;
 b=Y5QTjE+uFsYsCVHbgX+jW07vgfOu0MvfseT+5arN/Y13+5gPnY2ACF/eKErBuheXrw
 fonimSLYVwYrKGPDy50txMFs4lHaFsEuaKzT/RBdAOs0+2+biHWJ9DiK7UCf7G7/EZ3S
 vse1ed1x7EMuO/pNqsJUzyQdpBZaPd0VHTFdGQjM4aEfgVtlH+4ny9WnFRBHmKdBhOgm
 0gifVO5ytoru1YS/y52WX+CxCu/rgJUkzoFK3nwijKGIPipLReCWCptNtsjynuEkplOe
 iZKQs6vcWUGgViEkbQpdeEo7LZ7cmRRV63ZOMCgzGXC2o87DCuRUoVEaqI3RkSw3yHgK
 vs1g==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797621369; x=1798226169;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=DZCPE1c6uVQzjAUzcB9QEwOvfAgNIWEWCHzTXukEGj8=;
 b=Kvb+BtvW+EixYr7JFVp0keGfO+C1uX/zb35w80b9EoNPgvoaAr+WGAtOvMcKr0Yt4C
 whIGShLSA6WsaB+RCSCDt1wV3Uvc2vXgeyuDH3Sn+qrZzOw9gEUXLxVLVN60CFipc+qr
 jMauBK+7wY7YOtSvrXBS0cedVmudQZ8VJZu1jRumubuALNbE7J9nxvbct+GGnVr+eyZ+
 l/1KyZ8WBJlhyRpE47wedk6w//J60i4ZVXYZ+35K+pkbx2hdDbx5UzeRfKXuU5dnJFeQ
 V0jgM4aOMoUbgmuMc+0RBwPtbOBgGVDPuUkjTIJ0hQBgN6ZNs7BdsU3A6t9LLFUmwK0j
 WlUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797621369; x=1798226169;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=DZCPE1c6uVQzjAUzcB9QEwOvfAgNIWEWCHzTXukEGj8=;
 b=iAck4yeGMS22giApwsGKzSxE677PZOYOl77U1qGR9TLu/rAIvOPJdSHwu53opY3gdx
 4HToBIS6WvjTT5uqTPqpE1SAO49x6ynC7YYs5GDGvesbd3fkOLGFM330suieLcEF4MkW
 4hj+w5XRpgMxyJubWUlN2XToFQVdm67xLGELf8ffCANLRdGpyMdU1sWFoqHNEL5hI2R2
 dVhE6IFnz1CJBWo91QBBHsMuJmJX66tY8Wkyz9zpr3GkJBE8d17ol790x6GH6h/dsbf3
 GDfqamUm+Ldm0vqxFySelg0MNyzTsOLhH14GkLe2h6PxhP5gPubziRz9bNnfCEu5zmmM
 sBRw==
X-Forwarded-Encrypted: i=1;
 AL+hErGm2P+W4vHEghnCVX4+AhvZ3wKMjXv8pho/jGJdErRLKykVEpvXjdINbNggOnHVCEB2/RKD1cdWhoo=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHb60ymFqpfom78/RRORYLYrDRVptK/ZObuSnQWNDrBqBxck+pX
 5Id5PW5GEIc8xIjlhk9gI1nS1OuxFwLugExcwGx4o0zA7iFw5B37175I3VhYJkvR3uBiQnA5kDA
 gUVnB/2MRzaomgTKjwUQDp4AbL7nAvR0O7Mt9befZ
X-Gm-Gg: AZFdTZfRd/LCNkidCSxgD2kmsynqvXTbl4JRkV0xTnVVJFy8umsO6Vl3Z30lQmOdh5J
 LWBwsUVFjmrcl4XqWCiz4TKkz1HqjvnF94/c1nS9tNY/WNQZ+I9H+l6HJxzRFOraFpmmurLr0U3
 Rmi6PueEfYSTerRw0iAS5iA6upcyYs3uC6ATeI1BHt8DzD+NLfxd42MMSTRNyJEprG8wqYiLidb
 L75jZaHbAswQTzjOohZaPgBwbh9z64mMlST76tqe2SqVonY6DmmXqUcgixmrk9RVTsvjnuyXDWu
 ISCeoeWgUO2cswIEKv9/aWykCLGzv5oHuR9IXVmytQ9ke2CH7yfzY7VnO80Db35v2IBJd7WXg6L
 C2lQClhLfrjkxMqSO4srEahHWcMr8v/98eMgj1AbW1Pu2rvfuycN5q38e0pFDTexIeQoLXJCzJI
 IGCVE3H1FH6w==
X-Received: by 2002:a05:622a:2b43:b0:560:50a5:eaaf with SMTP id
 d75a77b69052e-5605d08a563mr57492871cf.66.1797621367711; Fri, 18 Dec 2026
 11:16:07 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:16:07 -0800
In-Reply-To: <20261218-vkms-all-config-v8-8-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <20261218-vkms-all-config-v8-8-009c1c59b71a@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Mark Yacoub <markyacoub@google.com>
Date: Fri, 18 Dec 2026 11:16:06 -0800
X-Gm-Features: Aa3M54pD5ngL0I_ot2nzj1WRoYRv1-DYbL8TKXgNa9MmgfPuBEeBP2YIw9BYKow
Message-ID: <CAC0gqY7m5hYruz7PW=z_rcQKCxy+k8A2OUiXimvZP-c35OPWDQ@mail.gmail.com>
Subject: Re: [PATCH v8 08/42] drm/connector: Export drm_get_colorspace_name
To: Louis Chauvet <louis.chauvet@bootlin.com>
Cc: Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Melissa Wen <melissa.srw@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 jose.exposito89@gmail.com, 
 Jonathan Corbet <corbet@lwn.net>, Oarora Etimis <oaroraetimis@gmail.com>, 
 Harry Wentland <harry.wentland@amd.com>, Lucas De Marchi <demarchi@kernel.org>,
 =?UTF-8?B?VmlsbGUgU3lyasOkbMOk?= <ville.syrjala@linux.intel.com>, 
 Randy Dunlap <rdunlap@infradead.org>,
 Nick Desaulniers <ndesaulniers@google.com>, 
 Shuah Khan <skhan@linuxfoundation.org>, Miguel Ojeda <ojeda@kernel.org>, 
 Nathan Chancellor <nathan@kernel.org>,
 Nick Desaulniers <nick.desaulniers+lkml@gmail.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Kory Maincent <kory.maincent@bootlin.com>, 
 sebastian.wick@redhat.com, victoria@system76.com, 
 thomas.petazzoni@bootlin.com, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, llvm@lists.linux.dev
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Louis,

On Fri, Dec 18, 2026 at 19:27:57 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> Export drm_get_colorspace_name so it could be used by VKMS

The declaration is already in include/drm/drm_connector.h, so adding
EXPORT_SYMBOL here is all that is needed.

Reviewed-by: Mark Yacoub <markyacoub@google.com>

Thanks,
Mark
