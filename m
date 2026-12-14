Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C437606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 13:07:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=KFb4EZ9Y
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 07E0010E57B;
	Mon, 14 Dec 2026 13:07:36 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D9C7210F458
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 13:07:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797253648;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=9mEsdsgHYZpIKNvlscYjYknRZ7WLhb/qwo/8IYDY5K8=;
 b=KFb4EZ9YGse8rTnFW09r//2kWezbBJHQoSpzf2VB6r1NQtVUY0gT1biAWMQeZ7ucuRnGro
 5cLheaEnaPHAbqh3/etKmDOARNJQA4OtQQtZ7l/uBzPQKCSUQOz1riC4xf61LhY2RLl0EL
 vZ63MJv0/ulF8eel7xRPrr0Wsf6nKQk=
X-MC-Rep: binary re single
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-73-_uzGflMzPt-FeR418q5RUw-1; Mon, 14 Dec 2026 13:07:26 +0000
X-MC-Unique: _uzGflMzPt-FeR418q5RUw-1
X-Mimecast-MFC-AGG-ID: _uzGflMzPt-FeR418q5RUw_1797253645
Received: by mail-wm1-f69.google.com with SMTP id
 5b1f17b1804b1-4bd857721e3so4552745e9.2
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 05:07:25 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797253645; x=1797858445;
 h=content-type:mime-version:message-id:date:references:in-reply-to
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=9mEsdsgHYZpIKNvlscYjYknRZ7WLhb/qwo/8IYDY5K8=;
 b=aOXylqZL3d3UFr9vsozR/x5uiIJ4us12ZFylMnG9KWQ/G3UkZHRzQf1eQva0Skna/x
 2H7bEzpOXcqoKKVKCoWQKdS/dGz63m2vNoHf7UFmNQyWa6e6HQY6U44zTN4isejULm9Q
 XoiKusB41KIJpOLLvVLQC47rqxDmjj0qOmfvpzs/4AEJW/VAEZ+11zUgXmzNfzsZn2H3
 sTmkHhauiWDchFwgaqMgjDoKpvwFULANrH4W10s8iNYOF52GvpGXTG4ExvJ5Z2s+jTSU
 yvAck4Kpq/cAKp/uYJ6Ks41E93KYvobdAmli2tuV7oAxIOBlC0D6GGVjapTJ+4t2gSw6
 Ay1Q==
X-Forwarded-Encrypted: i=1;
 AL+hErHxXH1hWTEvBtG4NtH/s8VETU/HyuG7bhMAqq8xJma5K/FWTjE9qmp5qHjKbFHDwvLKfuDxmK9wj7M=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8NenBxXJ8mKiZRrE15KULKybiVedcJpqIa277tVFzmGKFPRxpz
 H+qnLUVmsSb8Ca0hXxf42rM5xmyZRF9+HBwH4dEbxSQq59O1EAl6pCGXsjjEMF32H3G/T+Rr30M
 c1C5hTFh3RVQg6RLH+fg1GwGsEo6tFrRQv+E63pjdoR8A9SZt35tunoV+cGK+0H7sUv3fBg==
X-Gm-Gg: AZFdTZfTUi4v5d7kxRKrgNJn8VnJ7MzKXer0DEAb9jXoNd3BoX4HATyk1rMgP9XJi7N
 xWx3dQnXQDoFIg794PGA+IWfE1nWhNw03CZWROChAZFlWTTN7cnGspUsIPkI2n/dHXR3a9DRB0R
 XB4fj93OGy+PfgGR7cWbcmT1W/vE/rhEpK73WMhT6rozQEB+KUO+y0OUO7AS9sRixqc3jFK+sik
 5KWoHaVM+o6ZvNe296ru6OLsdGdYd995rMEo3KwK7ItXX5568/nHFI8YXuL9hG3Ys8vZH8wUv6/
 6D+Z8kSIRzkehpdESxhrIXxkVtbB1poiQmF4M8gH9/arcZotlJ/tOzEplxjuRA/mnQnWgrGywvN
 vjOZrkJ26uPZtIH6F5LH0RjNTstCaWwuclhOXVsCAdHQ2ZEMeJ/uu8/rA6uzzYDe9V9XoS/LOz/
 ZkBbLVaZecFPPz1aN5FL2DaXf2hs7g04EUrcYSTF0=
X-Received: by 2002:a05:600c:83c5:b0:4bc:8888:bf00 with SMTP id
 5b1f17b1804b1-4bc88d50b1dmr85819925e9.24.1797253644801; 
 Mon, 14 Dec 2026 05:07:24 -0800 (PST)
X-Received: by 2002:a05:600c:83c5:b0:4bc:8888:bf00 with SMTP id
 5b1f17b1804b1-4bc88d50b1dmr85819135e9.24.1797253644196; 
 Mon, 14 Dec 2026 05:07:24 -0800 (PST)
Received: from localhost (62-151-111-63.jazzfree.ya.com. [62.151.111.63])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a70e0a7sm277720305e9.1.2026.12.14.05.07.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 05:07:23 -0800 (PST)
From: Javier Martinez Canillas <javierm@redhat.com>
To: Luca Ceresoli <luca.ceresoli@bootlin.com>, Phong LE <ple@baylibre.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Andrzej Hajda
 <andrzej.hajda@intel.com>, Robert Foss <rfoss@kernel.org>, Laurent
 Pinchart <Laurent.pinchart@ideasonboard.com>, Jonas Karlman
 <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, Maarten
 Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David
 Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Julien
 Chauveau <chauveau.julien@gmail.com>
Cc: Paul Cercueil <paul.cercueil@bootlin.com>, Nishanth Menon <nm@ti.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, Luca
 Ceresoli <luca.ceresoli@bootlin.com>
Subject: Re: [PATCH v3 1/4] drm/bridge: ite-it66121: check for read errors
 reading IDs
In-Reply-To: <20261210-drm-ite-it66121-log-probe-errors-v3-1-aa52866e5416@bootlin.com>
References: <20261210-drm-ite-it66121-log-probe-errors-v3-0-aa52866e5416@bootlin.com>
 <20261210-drm-ite-it66121-log-probe-errors-v3-1-aa52866e5416@bootlin.com>
Date: Mon, 14 Dec 2026 14:07:22 +0100
Message-ID: <xlv1ld5snh85.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 4Uo-AGlXFESLb0NJMICNpwO_cv6UoN-XStadFuIicF8_1797253645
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

Luca Ceresoli <luca.ceresoli@bootlin.com> writes:

Hello Luca,

> it66121_probe() calls regmap_read() four times to read the vendor and
> device ID registers, without error checking. This leads to silently
> continuing using invalid ID values when any of the reads fail (which has
> happened and is being fixed [0]).
>
> Adding error checking on all 4 regmap_read()s would be annoying, so switch
> to regmap_bulk_read().
>
> [0] https://lore.kernel.org/lkml/20261105-drm-ite-it66121-fix-reset-v2-1-02039d66af29@bootlin.com/
>
> Signed-off-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
>

Looks good to me now.

Acked-by: Javier Martinez Canillas <javierm@redhat.com>

-- 
Best regards,

Javier Martinez Canillas
Core Platforms
Red Hat
