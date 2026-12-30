Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4962B606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 10:52:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=ZXUGB1SN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8289E10ECBD;
	Sat,  2 Jan 2027 10:51:55 +0000 (UTC)
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com
 [209.85.221.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BC2FE10E227
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 12:49:56 +0000 (UTC)
Received: by mail-wr1-f53.google.com with SMTP id
 ffacd0b85a97d-4efc9afdbe8so4300950f8f.1
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 04:49:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=pereq.eu; s=google; t=1798634995; x=1799239795; darn=lists.freedesktop.org; 
 h=content-disposition:content-type:mime-version:message-id:subject:cc
 :to:from:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Q8nd5Ql9EQkm4Z/JPpfJx/UAgdvOi83ZgOzuH77uK7M=;
 b=ZXUGB1SNr8c2uf0pXMJcy52G/oYh4Kp+0ITRFS6hPv6636PwYNT3pOrDd0YQHhJzvd
 OWhTZcltuQZH2aDyzW2iKduY2zwQ2bDjIxL6Fn46/hHF3DbPkNTJCcf3GjPMEK2q8cNQ
 SZLV+wFP7QTJ6iGwjRkxyvkZNhOvhcjxHARc7/mrwKFVG5Fms1WO3XQvsXg0jL7EoRWh
 umeHFcQHb6KtUFvmQyRMk22nD7gCdmz3XPhkvy5XzKpzOfWAol2iQoUJWokpYHfwufrj
 obOOM7F/B1J25FazbupjJD3Q1YMU8ujYslYAlQa/bq/icaI0m0ReUuT43PWJE4NqZ21B
 ETqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798634995; x=1799239795;
 h=content-disposition:content-type:mime-version:message-id:subject:cc
 :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Q8nd5Ql9EQkm4Z/JPpfJx/UAgdvOi83ZgOzuH77uK7M=;
 b=jwQSz9ak8UYgibcAlgevMvCTVjqCKHr3rKgzKnLBMYtedB3ZVEuPfzYD3S52qkK8Pu
 vbYcJcW+Lgav/MKpYccOv+W+eRKmth5KCWemP5QsNO8UNAFTmiJ7tbncr4BK3qfVRAXX
 aXC/RkmYWF1zt0QPM2/71ZcZlmLrBZ6ZpvbzcXizoGFCFtJ13icu162Yr8HxJd9KHVhF
 edpC/QiYsXbHV2DPHXQy4CcEnLcPxMGsmidBVRniVbGbe5yb/MmGHdZ1CtFD0yPcH+eo
 478F1hPVQs+LKrMN+bleUXLxzm6bmm0lTs2tCCdzbtDeqvvObkvbSYczYZQ+8x2BHqLh
 DxSA==
X-Forwarded-Encrypted: i=1;
 AL+hErHTId7aJ2dMx4E+5e1kOWTlYCcPFx/8COgKfV650UCjfzQ9pmZQaj2Le7v0ns9QSxa2m5mROfkcQtI=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF1JAtnXGeH1x/sEiJNM8RTa6EQrvvqBIWAe/GtpIExryewHjsd
 kLU1rsaDmNZXqU/uOlfIX5F+9rfpRDXTIeR2Z8PU307X9VFglBfmL2ej0pbqfdt+DA0=
X-Gm-Gg: AZFdTZeyjMnd8ru5bozy9pQ3cColmljzx/fiS2nUqI/RKO5EB2grlKIOGOEHfTZBR0y
 e9I8uuFsf3eaUERxUoMuMxdL3tpfz9tA2CprdRH8Y1ew5yCs7j6NJhanSMpEux/3cX6nxLGMZjQ
 9+P9xwePAxaIdGlIHSxzD9xz5p4g1bY6Qq8yMlWf4L0djlOXcFYbJ6sD0caiMvV1XAYITu+6mrW
 Z8FggtAa/7tnDgRc3wG8WfmqggVUIxlmzwjE0mWVjpoQgeImp+/bJTMkdrT0KBsjEUJ1Ea5b6qX
 qITRmu838YDqoX9KBRjXNgvY/c/mANe2z0Da9iCBrNL7sVdTRwMWPb+KnUCOeL02aM2tDa8NO7o
 46ViyRdCuLKS37um2wlVT23yee5g/NzoQHcjzM85A/JLV9Sz61IR6kw6CVo7KcKFUxB6LkdB9KP
 +vCNjb+hixyh/bxspvh3ZS0ojXIifZ0HlSjmhPIuNbLEpZTKJnj+qa+AyypiGs4Xs5w8tjtcoYB
 rsNkF+5UFgoz2vTwu5oJYBpT6HgeebVyJYeEE8yw2pLbfXQzM5ATSv90dTTqepMMemFv/AUese/
 zcInSWlW0YWbsL3RKw5DZVUq2XJakb+W9qEHHiEYkkDY1PfAx9MmL7XeKy4kgA==
X-Received: by 2002:a05:600c:1d29:b0:4bd:cc48:2506 with SMTP id
 5b1f17b1804b1-4bdcf8cc1f5mr381126665e9.15.1798634994997; 
 Wed, 30 Dec 2026 04:49:54 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb5598671sm866114405e9.9.2026.12.30.04.49.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 04:49:54 -0800 (PST)
Date: Wed, 30 Dec 2026 15:49:51 +0300
From: Dan Carpenter <dan@pereq.eu>
To: Harry Wentland <harry.wentland@amd.com>
Cc: Leo Li <sunpeng.li@amd.com>, Rodrigo Siqueira <siqueira@igalia.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Timur =?iso-8859-1?Q?Krist=F3f?= <timur.kristof@gmail.com>,
 Tony Cheng <tony.cheng@amd.com>,
 Tom Chung <chiahsuan.chung@amd.com>, Jun Lei <jun.lei@amd.com>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
Subject: [PATCH] drm/amd/display: remove redundant kfree() in gpio_service.c
Message-ID: <azT972OGZcXg2aJk@stanley.mountain>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-Mailman-Approved-At: Sat, 02 Jan 2027 10:47:58 +0000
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Smatch complains that "*mux" is already freed at this point.  The
dal_gpio_destroy() function does free *mux and *gpio but then it
sets them to NULL.  So this code here is just dead code and can be
removed.

Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 drivers/gpu/drm/amd/display/dc/gpio/gpio_service.c | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/dc/gpio/gpio_service.c b/drivers/gpu/drm/amd/display/dc/gpio/gpio_service.c
index 66010841dcf8a..3816b86b8ca84 100644
--- a/drivers/gpu/drm/amd/display/dc/gpio/gpio_service.c
+++ b/drivers/gpu/drm/amd/display/dc/gpio/gpio_service.c
@@ -168,9 +168,6 @@ void dal_gpio_destroy_generic_mux(
 	}
 
 	dal_gpio_destroy(mux);
-	kfree(*mux);
-
-	*mux = NULL;
 }
 
 struct gpio_pin_info dal_gpio_get_generic_pin_info(
@@ -480,9 +477,6 @@ void dal_gpio_destroy_irq(
 	}
 
 	dal_gpio_destroy(irq);
-	kfree(*irq);
-
-	*irq = NULL;
 }
 
 struct ddc *dal_gpio_create_ddc(
-- 
2.55.0

