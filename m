Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A967B606A336
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 11:06:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=c7j5m+LX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1EE5F10F18F;
	Wed, 23 Dec 2026 11:06:43 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 545C510F18F
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 11:06:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798023996;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=eL5MipO9NmxajILmqn5NyGoL8BV4cNv5/09pPUBRswU=;
 b=c7j5m+LX6mSamGuxV8dnTiDKsmmV84TODPgzGdxNyDtMQsIAuM3o+RKWlIL0hKMUe0E3JG
 QdlPlLIOvDI86sH6b9d1whH6OkP9kNvbjh+hLN2Cv7BSLYw/GjyL1guV17jmes8sWig6ZA
 yt09DTg1rrNujtTuHy59cPgRzd+5Q9I=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-211-Ox1SB3mAPOG4JgULSRVcIw-1; Wed, 23 Dec 2026 11:06:35 +0000
X-MC-Unique: Ox1SB3mAPOG4JgULSRVcIw-1
X-Mimecast-MFC-AGG-ID: Ox1SB3mAPOG4JgULSRVcIw_1798023994
Received: by mail-wm1-f72.google.com with SMTP id
 5b1f17b1804b1-4a204f135ffso11638885e9.1
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 03:06:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798023994; x=1798628794;
 h=content-type:mime-version:message-id:date:references:in-reply-to
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=eL5MipO9NmxajILmqn5NyGoL8BV4cNv5/09pPUBRswU=;
 b=sBRkZ+TnbKmjoLbWenZvsYfj7nz62dGhUpOjZ1aRYkZtzaA7BHpU7zW/w5OR+TMJXz
 Owz7QBlvYaxapwmRhrDwD6YnQy80zKscT2objcE5wfu2TiO/yGJtbsAyU5IJQy3YEPwP
 +OQ7DbstbfrqcThA7bA1I9eiT9MqpeOzQXjY8ew3MgnikxhkcpE9P3ircxKw7aWtIaHC
 0YXZBMZKAX/rx8qZegOpFmxezjGKXbtw5PLokPIKWJ/YIT4+uoQ/P5hRW2GyKeGdpUsW
 5LczbWP+in7XdG/4wmgiw+IryV7hrtJiPLtOrjPrASjaLmFcI307ghEH/z3HEnPNU8bA
 h1Ng==
X-Forwarded-Encrypted: i=1;
 AL+hErGlyLNzPOX22LHNr49+CM+7c0cphXyoM+OcJKkgnD7kbCqxFKxluvNyPxix53p44K9coSsYHv3e+e0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF4jlQmiAVwZh27DiygSLMX1+4OwunINWprDvROxpUXua/pXO2r
 ykD0VZ+uuVmcThN/y3XRZqHRKSC2/Pu7/pMVf5Gw2uZYzJbMMzkc1KpAzEkbkK9SRVfB+5/ndI+
 KaMFOIOW47idg+Fr1XRV22xnXzFDR+LFKTjIcne06HmBKLi56VmMvFd1w/RPdoOClR1WxRA==
X-Gm-Gg: AZFdTZdQFRvTrM1KA1TWHJDeCdvx+zxbYniMgM0x7QElOI6q1tSorONIBqz4Nty30VB
 gbqZ5kr1qRRRRoFO2YHMPUMM5AVkK/X6CshHPgu11ku1VHUNuL0d2328Atzci8VfLaT0uXAdZQO
 I5BfSsiicFEpPmLxBum/oddTKPrH3e6k2ln3HMslH3qY4fcR/0IFyk3BtQDFb/r3ljiW0unvJdR
 Cr7yrinNrcNf4TD0AgW9nJRLgZigdT6DZAgb9Hz2I9ed/pV5croY8quarGNxG+ugVEZzlENljA/
 Ej2bKXAvQwN56/jPxUjhGjlU8goAj1J4TofojyUZWF5tuCmxl3q2+GeV4aaqXQR8WBa/IMu6rME
 JgyY01ZmvSjK++nJpVOSzVLyiW8uJtVNRMoHwwCVnAOL1spuwZaELHRitBd2E1JEp9V84ThwVt2
 OwVkV1M6gW4tOEWfCwoHgUSHn/bBzpgQXeCAEmcuIAySCrxLCrUw==
X-Received: by 2002:a05:600c:6287:b0:4bc:19d3:778a with SMTP id
 5b1f17b1804b1-4bdcf80af8bmr98146835e9.0.1798023993809; 
 Wed, 23 Dec 2026 03:06:33 -0800 (PST)
X-Received: by 2002:a05:600c:6287:b0:4bc:19d3:778a with SMTP id
 5b1f17b1804b1-4bdcf80af8bmr98146165e9.0.1798023993302; 
 Wed, 23 Dec 2026 03:06:33 -0800 (PST)
Received: from localhost (62-151-111-63.jazzfree.ya.com. [62.151.111.63])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda37132a1sm309578385e9.2.2026.12.23.03.06.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 03:06:32 -0800 (PST)
From: Javier Martinez Canillas <javierm@redhat.com>
To: Fabio Piparo <holofermes@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David
 Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Amit Barzilai
 <amit.barzilai22@gmail.com>, Mario Limonciello
 <mario.limonciello@amd.com>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Fabio Piparo <holofermes@gmail.com>
Subject: Re: [PATCH v2 0/2] drm/ssd130x: Make the SSD1322 work
In-Reply-To: <20261222145500.513462-1-holofermes@gmail.com>
References: <20261222145500.513462-1-holofermes@gmail.com>
Date: Wed, 23 Dec 2026 12:06:31 +0100
Message-ID: <xlv1tsk4mf2g.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: kQ1pCOl6AJ1NdXaaJnN9AEXqYnljAabxWjkRR3_gyNA_1798023994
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fabio Piparo <holofermes@gmail.com> writes:

Hello Fabio,

[...]

>
> Fabio Piparo (2):
>   drm/ssd130x: Move init and set_contrast callbacks to
>     ssd130x_deviceinfo
>   drm/ssd130x: Parameterize ssd132x family and fix SSD1322 support
>
>  drivers/gpu/drm/solomon/ssd130x.c | 484 +++++++++++++++---------------
>  drivers/gpu/drm/solomon/ssd130x.h |  14 +
>  2 files changed, 261 insertions(+), 237 deletions(-)
>
>

Pushed to drm-misc (drm-misc-next). Thanks!

-- 
Best regards,

Javier Martinez Canillas
Core Platforms
Red Hat
