Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45318606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 10:40:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SVkDgPOj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B187A10E6B5;
	Mon, 14 Dec 2026 10:40:26 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 80D5510E6B5
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 10:40:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797244819;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=IHE2hf806t/mJeQAgxh56rTVbVNrT5lUFEGOASsM+Ac=;
 b=SVkDgPOjsSDe0nuDUAgf3LupDiU0Xe9+qK5q/QDKO7Ij0CtzoSO3Pgo+dDg0XNDtMScDEV
 +tTTTsT+AoT8w95STmXgdQ6uF4tKF3tAHLm2LwRha5Av1Zj1QCaTsC8GmSXVZJuFIN9pcj
 T+kFs0ve65sn/eJMF02ZIxWV/H7DgOs=
X-MC-Rep: binary re single
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-460-CIfmx59eMYKw4ALm8MUTVA-1; Mon, 14 Dec 2026 10:40:18 +0000
X-MC-Unique: CIfmx59eMYKw4ALm8MUTVA-1
X-Mimecast-MFC-AGG-ID: CIfmx59eMYKw4ALm8MUTVA_1797244817
Received: by mail-wr1-f72.google.com with SMTP id
 ffacd0b85a97d-492b5408dedso1706553f8f.3
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 02:40:17 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797244817; x=1797849617;
 h=content-type:mime-version:message-id:date:references:in-reply-to
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=IHE2hf806t/mJeQAgxh56rTVbVNrT5lUFEGOASsM+Ac=;
 b=RpO4VLD7uWk1DMBddhxOejVWZd/28aR1IulQU4eRJIPaI+O2igPGUF/vSuksG2a0ps
 LrxYr9S8mhu8UhkdDSIeJM7njX2ymV4JJG38tFghnn56buvkQ1VDfAK+UVJ2s0FYgFhO
 RGOol02UUcjqijL7Elonj6e9N222TTzOAQAVjP3xG9LUmVDtW52vRW8L7MH51Qk3B9Cr
 H7ddui/yTZesndBnglt1VnrQzdAip/Vwb1ca9WK4EIvHZQ2V8v9jFy3RajgQVWUh2nqY
 3ollAQjqMsam1uqAB9hvP1RQdNgrQuZJHZf3Sb1aylQsdVeRmOAP7GOA/iHoERD24kda
 0LqA==
X-Forwarded-Encrypted: i=1;
 AL+hErGmNGwesBAmL55Z478t7XtP6YAMEHDIAFOh1iCRoi4LWSQRpnDBvJz4lSjIx1Q65NbefPISjD7NLwU=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9rNpRU0cvUfZPhNKcKKcUyDb/GqU5tG5jYULuc8t4brQWupeWc
 vxuKWcdF8VivrYc6VtEEaGvPmupVtu/NrZgB7PzWVi6dZKz/KnO34/qXIrUFxeQ793KfJCv263G
 GamXMotzN8acKCUUkP2SUZ8LN0GsUFgGHVln1V1lhpfYzZLwQT5m2cVFAdIZQoqTBfbIrNw==
X-Gm-Gg: AZFdTZeS0lUUDz8ltTxk8vAep1jlA79on75cW7XsZIX7mIz4NdLCo+7D047rhXaEi91
 VLAhzMR9pDlyKpPDEz96Av7QomcWyzBWKlcq3vhb0OLkYRMGlu/TcMExT1SAsssGAPw0AmoDBA8
 mBggdZdKWJOQHm3VkW1oTZFAuLiG/aq5SthsVAh7RyoQhbX60KK8ADLVjWhq5DjjRREyNSVQajC
 xAtLS75RC5CX1hq3nPPvHXsGfKOVF8iJvALHCFXK1KJuo5KA/9uNwX/qKfX1/064nz+AvS5pEZd
 tP52YSx7FfoaHH8CU1BzAeCdjA1uUY9LH6xqF9goElsrYPZGpd3iTiJbKx3JgJTfd1lEerOXqr7
 lE+jikjvhq1VsbOhld0mduxyIPg1a7bz3ijureHyM3igt20zGdE+3ZPlQhh/LYo/gHTsKeaAK2g
 GpcuHu6rnVHvad1TdyjzxOCwc1orqrVAhfXyoQKg0=
X-Received: by 2002:a05:600c:310f:b0:4bc:450:d973 with SMTP id
 5b1f17b1804b1-4bc3689add8mr101708705e9.13.1797244816491; 
 Mon, 14 Dec 2026 02:40:16 -0800 (PST)
X-Received: by 2002:a05:600c:310f:b0:4bc:450:d973 with SMTP id
 5b1f17b1804b1-4bc3689add8mr101708055e9.13.1797244815893; 
 Mon, 14 Dec 2026 02:40:15 -0800 (PST)
Received: from localhost (62-151-111-63.jazzfree.ya.com. [62.151.111.63])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64cc9ca77sm9169244f8f.34.2026.12.14.02.40.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 02:40:15 -0800 (PST)
From: Javier Martinez Canillas <javierm@redhat.com>
To: Maxime Ripard <mripard@kernel.org>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Thomas Zimmermann
 <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter
 <simona@ffwll.ch>, Louis Chauvet <louis.chauvet@bootlin.com>, Haneen
 Mohammed <hamohammed.sa@gmail.com>, Melissa Wen <melissa.srw@gmail.com>
Cc: Daniel Stone <daniels@collabora.com>, Harry Wentland
 <harry.wentland@amd.com>, Jocelyn Falempe <jfalempe@redhat.com>, Jonas
 =?utf-8?Q?=C3=85dahl?= <jadahl@redhat.com>, Michel =?utf-8?Q?D=C3=A4nzer?=
 <mdaenzer@redhat.com>, Pekka
 Paalanen <pekka.paalanen@collabora.com>, Sebastian Wick
 <sebastian.wick@redhat.com>, Simon Ser <contact@emersion.fr>, Victoria
 Brekenfeld <victoria@system76.com>, Xaver Hugl <xaver.hugl@kde.org>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, Maxime
 Ripard <mripard@kernel.org>
Subject: Re: [PATCH v13 3/9] drm/atomic: Allow filling a commit with
 pristine object states
In-Reply-To: <20261203-drm-reset-state-flag-v13-3-b09f19f64e64@kernel.org>
References: <20261203-drm-reset-state-flag-v13-0-b09f19f64e64@kernel.org>
 <20261203-drm-reset-state-flag-v13-3-b09f19f64e64@kernel.org>
Date: Mon, 14 Dec 2026 11:40:14 +0100
Message-ID: <xlv133s0p2lt.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 8SMw8v-Rd4ICsree_ZwBuBU9I58_RO_rNjhmuFawzYw_1797244817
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

Maxime Ripard <mripard@kernel.org> writes:

> The upcoming DRM_MODE_ATOMIC_RESET flag will need to create an atomic
> commit that brings the entire device back to a pristine state, as if
> no configuration had ever been applied.
>
> Create drm_atomic_commit_fill_with_defaults() which iterates over all
> CRTCs, planes, connectors, and color operations in the device and
> inserts a fresh default state for each one into the commit. This uses
> the atomic_create_state() hooks rather than atomic_duplicate_state(),
> since atomic_create_state() provides exactly this pristine state on a
> per-object basis.
>
> A lessee only gets the objects of its lease reset, the other ones
> keeping their current state. Partial pipelines aren't supported
> though: detaching a plane or a connector from its CRTC, and disabling
> a CRTC driving them, both need the two sides in the commit, so a lease
> that splits a pipeline is rejected with -ENOENT. validate_lease() is
> expected to keep that from happening, since it requires a lease to
> hold at least a CRTC, a connector and a plane, but it only looks at
> the object types, not at what they are bound to.
>
> Part of the state the atomic helpers maintain is only recomputed when
> something changed, which a reset re-applying the same configuration
> doesn't trigger. The CRTC adjusted_mode and the connector best_encoder
> are therefore carried over like a duplicated state would, and the
> CRTCs ask for a zpos normalization.
>
> The color management changes are reported through color_mgmt_changed
> for the same reason: the userspace property handlers only set it when
> a property write changes the value stored in the new state, so neither
> restoring a default nor leaving a property untouched would, even
> though the reset clears whatever is currently programmed.
>
> Signed-off-by: Maxime Ripard <mripard@kernel.org>
> ---

Acked-by: Javier Martinez Canillas <javierm@redhat.com>

-- 
Best regards,

Javier Martinez Canillas
Core Platforms
Red Hat
