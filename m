Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E541606A31A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 14:01:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NghSFG1R
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A281410F91C;
	Tue,  1 Dec 2026 14:01:43 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7F03D10F942
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 14:01:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796133696;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=c83pwKhEWa0ryLMclmg67XhQcJN4biKm23ms9yOmydQ=;
 b=NghSFG1RbTAEqzhHmd69rYaza8Npf8ArOn70LcItOh8D6Z1lIsKMUI+MCcnYTaTAN/NbyP
 OUNizaXStGZZOb47g2uuyhIl33U2Ddarjke/X4Y0Z12KrxSrTrrAuNUlxsLUz93uhXiVHJ
 oO7SrswO6erKC0S00pUPFXNATuERmFg=
X-MC-Rep: binary re single
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-528-jIQ-uZQyMH-4lYB8_g_HBQ-1; Tue, 1 Dec 2026 14:01:34 +0000
X-MC-Unique: jIQ-uZQyMH-4lYB8_g_HBQ-1
X-Mimecast-MFC-AGG-ID: jIQ-uZQyMH-4lYB8_g_HBQ_1796133693
Received: by mail-wm1-f69.google.com with SMTP id
 5b1f17b1804b1-4bb64c99bb8so103264295e9.1
 for <dri-devel@lists.freedesktop.org>; Tue, 01 Dec 2026 06:01:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796133693; x=1796738493;
 h=content-type:mime-version:message-id:date:references:in-reply-to
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=c83pwKhEWa0ryLMclmg67XhQcJN4biKm23ms9yOmydQ=;
 b=0sKP6sgYKj/NzfK/WWflFhI7abl+3zbEx0TwcEPaA79rj4pmMJ2Ap28ZQSUdsQoZWG
 LX3eOwSJF1roBitg9+pSK9iFofkh+ZJ0nc1AXNUMShL3UgZ3klyLwCgseNrbU1+o2xy8
 7/xofjKaHV4zutCIctgmH+s7sQH6VhVaXwl9Qp7GW4OAGmhHbrBrSMEZpxDw9nqh358z
 dY2Foo7CKxc6UFd3rct+DXRLqT52D8+5AF5bDJAO89cUA4ciXGdVICsCNwJ+pEoyUTzA
 CK8y7epq2NkGNIu9VBzlASjAH0xmU0Rv+eU2o7HDpJYUPYbkZPCxlwCZXxhb2tGU+VPp
 GpWA==
X-Forwarded-Encrypted: i=1;
 AL+hErFKqvkgBBLkiZdICqGWA6WvH7BIltRdJX2jzA1/5kKMLjNsxjqBrCiNDRz/fJiOFlZx7JHMEBnOVDo=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9LaYUe1TzU7rvBZvgn7id7VigZDq5FdzA98ZAMlvKAcDjtA+3N
 p+VW4Lux8GhhVjU/ic/kzzrRcrlhjPSPtvLoWxjJqbAysaQVHKw4TkeeZn/YAR/+lDHq1u7TmAz
 jGV6SrbEOkf7oZslT8oyv8W2LGPo8nAPm9aYUZPnCBn01+o4iiV1AEbY2QsyslSIsw2BHzQ==
X-Gm-Gg: AZFdTZcj9eeUWKBVaojyDQPnj2rJ0O/wzDqDkJMcK8Odxr8q50sF/atLxWoRdkDAtms
 TLHrtPPXuN5uGKWDQHwCseVTuWAR5Cj2a/U4ASn3K3TYp6adNlIjAd+XfnbIx6bkG11J0Oy6WK8
 /061htjjAoOmvtjOOWm1w9OKhGMQnkCZHOlBlPh2/YgwktkNbJDU0VCeKyA8ml2WOxnKyyr/03/
 zsAeTBYYd6SlDLAOi7A9J1UfR4kfX4j20jOB0FNwHWUXoWAy3VgRNnSw/1rBsVUwQaEy+AiYrfe
 +l2VsbBBbP9XBoEHoR6KkQjVcEEmyAo20Upas/yw3sAYkFRQz0zbREMLUwaFmlF6Zb32iY5gIQL
 LfrFbUBn646B257haaqzu4mMyfatQHH2g8Lorsjq3p+oRw4i0MKgLpd8vGDEOzbusn2DQNVttWh
 gUjpn/SjwKDZ6K+KFMG3m0wX+An2HTDbENoZnV/8I=
X-Received: by 2002:a05:600c:4753:b0:4a1:cfa7:e968 with SMTP id
 5b1f17b1804b1-4bb8880c73emr763074305e9.21.1796133693052; 
 Tue, 01 Dec 2026 06:01:33 -0800 (PST)
X-Received: by 2002:a05:600c:4753:b0:4a1:cfa7:e968 with SMTP id
 5b1f17b1804b1-4bb8880c73emr763073485e9.21.1796133692132; 
 Tue, 01 Dec 2026 06:01:32 -0800 (PST)
Received: from localhost (62-151-111-63.jazzfree.ya.com. [62.151.111.63])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb884865a2sm1061643635e9.3.2026.12.01.06.01.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 06:01:31 -0800 (PST)
From: Javier Martinez Canillas <javierm@redhat.com>
To: Icenowy Zheng <zhengxingda@iscas.ac.cn>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Simona Vetter <simona@ffwll.ch>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, Joey Lu
 <a0987203069@gmail.com>, Han Gao <gaohan@iscas.ac.cn>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, Icenowy
 Zheng <uwu@icenowy.me>
Cc: David Airlie <airlied@gmail.com>, Icenowy Zheng <zhengxingda@iscas.ac.cn>
Subject: Re: [PATCH v3 5/5] drm/verisilicon: nuke planes' atomic_disable hooks
In-Reply-To: <20261118153448.375639-6-zhengxingda@iscas.ac.cn>
References: <20261118153448.375639-1-zhengxingda@iscas.ac.cn>
 <20261118153448.375639-6-zhengxingda@iscas.ac.cn>
Date: Tue, 01 Dec 2026 15:01:30 +0100
Message-ID: <xlv1qzg1p0at.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 9Y3863l9ScrGxPRsAdNpMw7p7QvxVG9VCT7KFnHjYR0_1796133693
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
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Icenowy Zheng <zhengxingda@iscas.ac.cn> writes:

> As the plane disable routine is called in atomic_update hooks and the
> atomic_enable hooks doesn't exit any longer, having atomic_disable hooks
> seems to be meaningless and misleading.
>
> Nuke the hooks and leave the disabling routines as subroutines of
> atomic_update hooks.
>
> Fixes: dbf21777caa8 ("drm: verisilicon: add a driver for Verisilicon display controllers")
> Fixes: 8c4ae2189125 ("drm: verisilicon: add support for cursor planes")
> Signed-off-by: Icenowy Zheng <zhengxingda@iscas.ac.cn>
> ---

Acked-by: Javier Martinez Canillas <javierm@redhat.com>

-- 
Best regards,

Javier Martinez Canillas
Core Platforms
Red Hat
