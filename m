Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA8A8606A32F
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 10:32:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TqALMN1n
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4061910E5F7;
	Thu,  3 Dec 2026 10:32:48 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B47B511273B
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 10:32:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796293961;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=RZIWEZihQfZc4fUB/WmMR7gCu7NtXidUhPGr+LoSemk=;
 b=TqALMN1nd//ReV4yjmxU9jGNlhtz8VhGklFBquSDmNjJUZeeStUt8qa+8X/jW2BSUwHpO/
 H5yJVKN4zyhBnXQpTR7awfFFv7k7i9ygXb+8IOt5wq4g5d/CKjdLoo61HG93bmJLo4pm5H
 QuCGKRdx5ZQtvic6ojLqI74L95P+2SE=
X-MC-Rep: binary re single
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-647-N5Axlc-INvqRu9rNlCi2nw-1; Thu, 3 Dec 2026 10:32:39 +0000
X-MC-Unique: N5Axlc-INvqRu9rNlCi2nw-1
X-Mimecast-MFC-AGG-ID: N5Axlc-INvqRu9rNlCi2nw_1796293958
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-383ec96a7deso17065115eec.1
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 02:32:38 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796293958; x=1796898758;
 h=content-type:mime-version:message-id:date:references:in-reply-to
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=RZIWEZihQfZc4fUB/WmMR7gCu7NtXidUhPGr+LoSemk=;
 b=RmJe2/PNhux6Leh7V5LyO3nV7X5FhqFFy1wJRwK5B33tsoL4tE+WFstO6GCIxjZYC4
 CO+v+akuOPt5P+0w6nb8He1IrOkQUfxU0SJ92J5I/7KQU5Nzp7KnDb6p/XPXWg65mUf8
 u6jbKPB+e4wViPXxVUxBRu3wQ3v9mfaOA8F6NiZbwxrbvRededKXEI3S1tmz90UWRMJ4
 E2DN580uvVEgEOpmzMOa9qoNexht9NDiuYjGLNaHqQUlVUOMspMj/0IwAqG/rpMWmem9
 TH1lVj94mUF6wTFBTK7daONmvH4OMt92IaTHLBsa5D4IpzTH7ZvboXV7LL9kFV1giFDe
 FPIg==
X-Forwarded-Encrypted: i=1;
 AL+hErFfeinjUzPZp11OiJW7hfBLLOGS1qmvbj8Jb7PQqOsa9QCZg7pSny+J24n8FvqjjN1avkOjNQsZnMI=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9Q1IVZzMfh2NboL0xmpD2UUCAon6ep5CGT+8hTC7eXr1sfIGBq
 KhEjqqNMYD0K3TOiuG0cT64f6ACnBjlSYuQ0/lE6jIvE1B1SyYVN6zS3YBcw45kzKOxCaoPM+2E
 iwHKy09dB2D5fNQDywD6vd4PV2qQS2C+g6D2g+h25MCrpz9TcfnjUwT4ec6ccc7Er62e3UA==
X-Gm-Gg: AZFdTZeHZojCkZZfwdZAlj6Gj5cUZgIaOOa+LyX/QRJryYY0QpK1fFXZzK/OBIZMTeE
 YKftgZloJxZQn9LUvvp/7ddOtSMndDp5rS1TAleTOu/txo6AdCVdsGxq2oArnCLsoz+BqB25DUL
 IOc22NpmI/I+pa1GUdExklUwcvGTn7mhdmk0Bs0r3UUABEJXLLh1asNCIkrMB4eEeVg47eV+1uF
 5cuZoOs6zsi+BoIhUbGXY+YAKO7gEdbR884Dy+8rEXNulv4WS/hLKqAdeINGL9kHW76WYRM8Ypt
 oxBUp8nxy9XkeT9QSFxbU9tB+ecR7up3cuYf5LQQ2A7hfealfyx496HAPdwNufr9BYsKgsaPePd
 FxaX++jeS5AzIqbiCZ8LAYrg88CFblgUt03xZWAOOFAVl6iGzZ9lExvKFJ9VMzo8UC31hwLo02z
 RfFBNwqa0=
X-Received: by 2002:a05:7300:c011:20b0:386:b100:467f with SMTP id
 5a478bee46e88-386b1004ac7mr37869808eec.11.1796293957680; 
 Thu, 03 Dec 2026 02:32:37 -0800 (PST)
X-Received: by 2002:a05:7300:c011:20b0:386:b100:467f with SMTP id
 5a478bee46e88-386b1004ac7mr37869786eec.11.1796293956996; 
 Thu, 03 Dec 2026 02:32:36 -0800 (PST)
Received: from localhost ([77.67.24.218]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38566cd40c5sm158019731eec.10.2026.12.03.02.32.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 02:32:36 -0800 (PST)
From: Javier Martinez Canillas <javierm@redhat.com>
To: Maxime Ripard <mripard@kernel.org>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Thomas Zimmermann
 <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter
 <simona@ffwll.ch>, Andrzej Hajda <andrzej.hajda@intel.com>, Neil Armstrong
 <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, Laurent
 Pinchart <Laurent.pinchart@ideasonboard.com>, Jonas Karlman
 <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, Jyri Sarha
 <jyri.sarha@iki.fi>, Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Cc: Devarsh Thakkar <devarsht@ti.com>, dri-devel@lists.freedesktop.org,
 Maxime Ripard <mripard@kernel.org>
Subject: Re: [PATCH v10 02/36] drm/tests: hdmi-state-helper: Handle EDEADLK
 in the 420-only test
In-Reply-To: <20261127-drm-state-readout-v10-2-0259582d45a8@kernel.org>
References: <20261127-drm-state-readout-v10-0-0259582d45a8@kernel.org>
 <20261127-drm-state-readout-v10-2-0259582d45a8@kernel.org>
Date: Thu, 03 Dec 2026 11:32:31 +0100
Message-ID: <xlv1ik1apscg.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: AyekD5v_1i30-ibEHwa4nPZrQXYsw2IGlsaPWjew2x4_1796293958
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Maxime Ripard <mripard@kernel.org> writes:

> The atomic state API is allowed to return -EDEADLK whenever the
> wound/wait mutex code detects a deadlock, and the caller is then
> expected to back off and restart the whole sequence.
>
> drm_test_check_hdmi_color_format_420_only() wasn't doing any of that,
> and reported a spurious failure when drm_atomic_set_crtc_for_connector()
> returned -EDEADLK. Since the ticket ordering depends on the execution,
> this could only be observed occasionally: the structurally identical
> drm_test_check_hdmi_color_format() test hasn't been observed to fail so
> far.
>
> Add the usual backoff and restart pattern.
>
> Fixes: f7235a4805a4 ("drm/tests: hdmi: Add tests for the color_format property")
> Signed-off-by: Maxime Ripard <mripard@kernel.org>
> ---

Acked-by: Javier Martinez Canillas <javierm@redhat.com>

-- 
Best regards,

Javier Martinez Canillas
Core Platforms
Red Hat
