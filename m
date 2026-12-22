Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FFE0606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 21:54:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hFQzK2eN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A298310E276;
	Tue, 22 Dec 2026 21:53:58 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B40EA10E276
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 21:53:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797976431;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=/cA523nRqQhvclArcdTHDqMcaPXHkCFu4NbMnqrjUuU=;
 b=hFQzK2eNfWeWXK0aItqTngS7RaLZSbBeM8zMbTQZksYZ/9ejuRx54hkTqdkiQvVoejX7II
 K27SEk0DiPWnRday2VTRzeau6YWjt19Iki10Q+DVBthx8L0PJPsYKDxPJkhJFprnKmbq8+
 eYs/tWYINxJWsn9S02cw7WkBBqcHS5M=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-62-KxjSwCddOAGFPEhgiRMhPg-1; Tue, 22 Dec 2026 21:53:50 +0000
X-MC-Unique: KxjSwCddOAGFPEhgiRMhPg-1
X-Mimecast-MFC-AGG-ID: KxjSwCddOAGFPEhgiRMhPg_1797976429
Received: by mail-wr1-f72.google.com with SMTP id
 ffacd0b85a97d-4ec95d04eb6so706885f8f.3
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 13:53:49 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797976429; x=1798581229;
 h=content-type:mime-version:message-id:date:references:in-reply-to
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=/cA523nRqQhvclArcdTHDqMcaPXHkCFu4NbMnqrjUuU=;
 b=Ff6bOrxWG4/a5/xxfLeu2LL/rgvqpDTEgZGvoUYbReWl+CaFNsnLuVaCnwzV449Eq1
 2NPj1Q1zlsNNtwThBGuxkGP1BstkJTp5gqoMuB119BCnuCSEbV0jkkrGIHer4j/wSM1S
 dQavvunOUqQXuUQ429XfZVLfthAHvtMJgTQOAW9Lm6GQXQ7BBz5X+/0nppnLruKylhXI
 I4PIkO7eT3PMs9/ChfFcOXkUGJcrNcG0FxBUHZXGg8natpQjwd8s4ar1hzDGFuXpRMM6
 1wYwO942N1JKFAcdk2ykwudCriY1SnCERz9K0VDclmTRicaPBgUQxy9WcJgsUzFvOrWt
 v3Kw==
X-Forwarded-Encrypted: i=1;
 AL+hErG/wEGyMdIZJCUBhsztTLWypv4Y9gAu1aWH4xnbCOfm4OLEj9tRGq59bGMkjOczIoq3y93dR+pMgYA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEE8slwbOjxRDv42DxqdcPH9YCAZvG+35pSRyUVHKFFxrPiJzpb
 I7RTnrMYd1/Z1er5jF4TgABAqd/DfzVuCTchBKJXtuFVgSl3ykUaImqGHsBlv8ag7kka2hXUnhw
 vKtgxWKCIqUrLZkpU7bkHJ3D2nwiC5JkJXDxNBr3FRYP3CtBWJ2JdjYBM4cvTuxwMO8w65g==
X-Gm-Gg: AZFdTZfg/mUNCjrJQ03fIwmOG8iJs6t2t60barslll3/p4EUbHxJ9k1ETZKLwmYvn6H
 +gnD4EM5xoNRvVcChocKf9V/cZS7Bd7tNqQg47AlRXFfftgAFKjQvxmKWOp+xT3mdgDYutd1VBu
 IbQTbaeIoasRJZ5x0QUPZZPZODngubv9ViqzqOwFQO/gRfQmv/GoVs4Ug7HEDH9Y6yQGJqZHEg+
 GdsQHP3BjIrWfKhk+5xiul6+0OWbaUV8/hQkD04DBCmV02fK0q2eNwUcKNdt0YHsFrUICVMa/zz
 zBPuW1W+saGVONH8059zhQ4JeAJKEwAx9c15GD/F03axyKptWuRKXrFkisWxvbCtjxeDoefdRa4
 t0mUSQfIK9XKVan7hbrnbY7cym6VMmDjHMbac9SvJhVRP9S8SJCXv7kEXmZtWHOkm88hwrhj5SV
 ex8aMXc14iYC73r1UqOUc+N4+7kaD6vP/SkzeoorcG/FqU5jw3pw==
X-Received: by 2002:a05:600c:470d:b0:4bd:96bb:ce59 with SMTP id
 5b1f17b1804b1-4bdcf8e3af8mr63796235e9.26.1797976428688; 
 Tue, 22 Dec 2026 13:53:48 -0800 (PST)
X-Received: by 2002:a05:600c:470d:b0:4bd:96bb:ce59 with SMTP id
 5b1f17b1804b1-4bdcf8e3af8mr63795985e9.26.1797976428155; 
 Tue, 22 Dec 2026 13:53:48 -0800 (PST)
Received: from localhost (62-151-111-63.jazzfree.ya.com. [62.151.111.63])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eff9fd21dasm8738275f8f.47.2026.12.22.13.53.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 13:53:47 -0800 (PST)
From: Javier Martinez Canillas <javierm@redhat.com>
To: Fabio Piparo <holofermes@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David
 Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Amit Barzilai
 <amit.barzilai22@gmail.com>, Mario Limonciello
 <mario.limonciello@amd.com>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Fabio Piparo <holofermes@gmail.com>
Subject: Re: [PATCH v2 1/2] drm/ssd130x: Move init and set_contrast
 callbacks to ssd130x_deviceinfo
In-Reply-To: <20261222145500.513462-2-holofermes@gmail.com>
References: <20261222145500.513462-1-holofermes@gmail.com>
 <20261222145500.513462-2-holofermes@gmail.com>
Date: Tue, 22 Dec 2026 22:53:46 +0100
Message-ID: <xlv133rpnfrp.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: _ZxpQ9yIGX_NQ2XBZyojJHxJJH7QqH0SccpuDVuJmtM_1797976429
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fabio Piparo <holofermes@gmail.com> writes:

Hello Fabio,

> Add .init and .set_contrast function pointers to struct ssd130x_deviceinfo
> and wire every existing variant to its init and contrast helpers.
>
> This removes the per-family encoder enable and backlight update wrappers
> and allows controllers in the same family to provide their own init
> sequence and contrast command.
>
> Signed-off-by: Fabio Piparo <holofermes@gmail.com>
> ---

Regardless of your SSD1322 patch, this is a nice cleanup and has merits
on its own.

Thanks a lot for following my suggestion.

Reviewed-by: Javier Martinez Canillas <javierm@redhat.com>

-- 
Best regards,

Javier Martinez Canillas
Core Platforms
Red Hat
