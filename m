Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E477606A327
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 13:08:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iYV1R0kp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8F60510F5CF;
	Mon, 14 Dec 2026 13:08:14 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 47F3410F58C
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 13:08:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797253687;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=DjFF/RUDAb1wix4sB0nEfp56ZILScPhDQNYsNt3w7Lw=;
 b=iYV1R0kpRZ8siyQ1cfn4tJxPCJgmm/DSsn629NUZt3sQPx1WBczWxkpFHX4AvDmle/sgBd
 WD4ZcBlkpQfEPDln96UNlnEc200yXjK3pgTq+9o7FFYIiKJt0od0kSUmJpCqzQZij4SJCn
 rcdTm+xA0a7S/RYRoZPyWGvlp0EfIiY=
X-MC-Rep: binary re single
Received: from mail-ed1-f69.google.com (mail-ed1-f69.google.com
 [209.85.208.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-653-c6qbyAVuM7mf5yEo1wVyKg-1; Mon, 14 Dec 2026 13:08:05 +0000
X-MC-Unique: c6qbyAVuM7mf5yEo1wVyKg-1
X-Mimecast-MFC-AGG-ID: c6qbyAVuM7mf5yEo1wVyKg_1797253685
Received: by mail-ed1-f69.google.com with SMTP id
 4fb4d7f45d1cf-6b879130a02so2807715a12.0
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 05:08:05 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797253684; x=1797858484;
 h=content-type:mime-version:message-id:date:references:in-reply-to
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=DjFF/RUDAb1wix4sB0nEfp56ZILScPhDQNYsNt3w7Lw=;
 b=GvWvaq6EqbRniEQYC3i2JkE/ACdLclm9JNyp8qQYy1vsIQUPi5Z1zNN4vvZCB6YGsN
 Oqasq8767QBpErKWUjosUwbmSuzmFdiqTfqnuHelLsVV8AhOyE0XMl735jqvD6yljdat
 BvnMiNZW6sNXa1mUWVOj5MGfWWfoXjq31cwbEn3E+EHOf5eJSI2aM6PwAwDnhBvAcnz2
 4YyoSybleAWlqgKJMHH1VTwBFUCS7/xQH8Tplt9Q51Pl7y/fiCi0i++Gy+gzACWypMhH
 /ajDU2D+t24oTA8QuWeMr5UpN9IVbYBwSZ/ZdB6+heTLYNIftAa0KC846HcSsIbC/ewH
 Xj/g==
X-Forwarded-Encrypted: i=1;
 AL+hErGhCbiHO0Rsru40SYmnlJuXH8dS048Br61RVae5LT/VpNPVkkQCXMJSFwSWBWHq++yTbwbRUQuo1fs=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFzaHVBOHgoj2wIlsPzMIfPiO3hqFtGG/Ld0nxa1S07tg9EbuOM
 CsaeuxUmi62iJKiRceOJ438tGvqXsu/Ln8t3G4s+0tMXtsuDUw8ju86OY2glRTzZdCuo2/e1xG2
 WBQO+8O5v7EpJZZM69lJHnFRlQhj8Idm81x50vL5itnxqceyXsfaMvM7Q5iBDmAykj3iznA==
X-Gm-Gg: AZFdTZeA5xSdB/0MjVTvKsVpdwnSKhdQuFYc1cam8S1OKEf1DCNrMkGY5l7+Vh3CvTI
 H/v1DnWHHLAIQxRzo4g+p0fUx5jKgigRS2oGUy0nkGzVz7yPaut+r8eb2tnqHUW6XDQl04xw1Xn
 6IqutroZXE43GxNtfs+3LCPGErZiANXf6WWT/QPY/lxKmmgLWe6Cs9/djgi/4HhOyU8kqpE/rWf
 uv7dBXB8LO+57Kg7k3gw9COyKFQVuoeV9OtGolB4bccd89b+4bHw0BMkPdQ/7HhR4aHqXtCpHvZ
 vPYIeuPv3C1c2hFKW2Yq4MhM1NAauGpKfWsUwaRDraFNW6WjBEeHM/O/ByYpzq5QEoIT2xC615H
 GBlTmnMCrNoIMpXTW0StohNWkK412PQp7PS0QV4e+zAtkGqzWP1hlllA/odJcHkjZ5KNkMZqCC4
 opzhrvMQ33lPCJNI1HUN2aBMpiz0+ueYVoOwn4Mwk=
X-Received: by 2002:a05:6402:5512:b0:6ba:c8f5:180d with SMTP id
 4fb4d7f45d1cf-6c3c649a372mr3237490a12.19.1797253684318; 
 Mon, 14 Dec 2026 05:08:04 -0800 (PST)
X-Received: by 2002:a05:6402:5512:b0:6ba:c8f5:180d with SMTP id
 4fb4d7f45d1cf-6c3c649a372mr3237454a12.19.1797253683604; 
 Mon, 14 Dec 2026 05:08:03 -0800 (PST)
Received: from localhost (62-151-111-63.jazzfree.ya.com. [62.151.111.63])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64cc9cdf9sm10349741f8f.39.2026.12.14.05.08.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 05:08:02 -0800 (PST)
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
Subject: Re: [PATCH v3 2/4] drm/bridge: ite-it66121: simplify getting the
 chip IDs
In-Reply-To: <20261210-drm-ite-it66121-log-probe-errors-v3-2-aa52866e5416@bootlin.com>
References: <20261210-drm-ite-it66121-log-probe-errors-v3-0-aa52866e5416@bootlin.com>
 <20261210-drm-ite-it66121-log-probe-errors-v3-2-aa52866e5416@bootlin.com>
Date: Mon, 14 Dec 2026 14:08:02 +0100
Message-ID: <xlv1ik0wnh71.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 0qrr_vXrc737N8dcvfBnnbQJQ1L7T5ok-WNRC0nxbH8_1797253685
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

> Simplify how the vendor and device ID are computed by using
> get_unaligned_le16 instead of open-coded bit operations.
>
> While there, also store the IDs into variables to keep code more readable,
> and also to add (in a following commit) a logging line showing them.
>
> Signed-off-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
>

Acked-by: Javier Martinez Canillas <javierm@redhat.com>

-- 
Best regards,

Javier Martinez Canillas
Core Platforms
Red Hat
