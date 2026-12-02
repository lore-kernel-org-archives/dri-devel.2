Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17D5F606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:58:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rhYMMNc9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 71573112065;
	Wed,  2 Dec 2026 09:58:22 +0000 (UTC)
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com
 [209.85.214.169])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 35108112067
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 09:58:16 +0000 (UTC)
Received: by mail-pl1-f169.google.com with SMTP id
 d9443c01a7336-2f0621eec70so92628175ad.2
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 01:58:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796205496; cv=none;
 d=google.com; s=arc-20260327;
 b=lDiJYT9cyYTNdjWZuteyvNvmi0HV8JYagk5uu/a4QDJC91hFtBtQCUc7dRCI4bJv5u
 BGKhyKmdVPxWylbWrNkzRwQKjRX2vUh/WErW/Qjb/sbnVRToKyRF4oC8oHV83zEVtqvr
 zfaaH4MVjna6ox1/ZJi1UA53qI9NSHpJOkCqUB4cH6tmbTNXDO21zgEIsRC+17mUVyNV
 CHK19D9UDggFBbb7brOVYiFjTloKrn/KqJSmjJQWrXJbFnZaNCnZCUDJBi6t/70Ccqp5
 wXNhpLjJa6UfO4GEL3SNFn+Ta0kpywMXxW5ELc+36ukepagvDd+PJG1DjspNQhNV9CkE
 xdJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=s32fiL/SwPzWyLddv1JbLbAHuY1lme6B+hZgVMUIhVA=;
 fh=gPKw8ypDb9scqE7fG/L3qxPcvysqTyRHPbD261P3mFQ=;
 b=BJey5hqbL7fxmJj4r463+s2e2OWjno+nd4fx191GU1MpS/AyIaueYHETUQswTU0Z9+
 Fft0LiqdkBk0IdjvjKVS4qR5gRZtcX/lLXNx7+r/6YuhmeuiUgdpoEshu33EAOFycAuW
 phEoqBsBqdyjAjrOgIHEeCe5ZryMg+Iw1wfYfTL84Um8FiNS+ynIbDjAIRgZByrOeDr4
 oSsHd+dw2/UUD4ROfdtLMzLEJiIk+0qlKND4pmJeHL09Dpz7v6/5/t2HUF2VAfjjuCdJ
 9+ZstcgX+7U/Hu8VUTQP8SkM0RgBrw/2Fvwn0kGhcU6kB+IHz4mO5a1t6iphZCQF4gTM
 tSLQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796205496; x=1796810296; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=s32fiL/SwPzWyLddv1JbLbAHuY1lme6B+hZgVMUIhVA=;
 b=rhYMMNc9rBBuiBzmuUM+/7ZNmhAx011Edf4ULF6+7h/HQCKNks4Jx1lm4liNTbnVNR
 0HIjqOACfU5lDMOk+Ymq9U2u05ML7yP3otPomlRVu5HpL2wPFfbHayKm4kGawtzUa0X+
 /sLQhL7pu3dq4BeBotcN4Z+5rYy2zJnBxtQ/qZMC0NJLk93Mhp2IlEugfS+1/qbMm3vX
 jU8tRd/HCWsGDyOJW8t3JLyfpHv24f1CSJ3csa16ARMrptEQpt1cGtqjrYNvw6SHzrgj
 rNtijU2xJ5kGvAQtcEIIl1/iIqUYvc0nTTX3BCilAd5pgXaR6IORFEileanbQaJl5WfO
 ljSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796205496; x=1796810296;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=s32fiL/SwPzWyLddv1JbLbAHuY1lme6B+hZgVMUIhVA=;
 b=CKRbUcWnKT6ASysxF6yZ7MVdQRCOiJwiv7MQTOcOGOS3PvBYaVjBfVezhOG4aMmfm3
 fivalyr67G9eBXO8JTpkLwXPooymdfsiRJd1aED0aYmR45JwPnov8GiszblF/5Wddile
 GHn+brgmNpVAK8Ton4xVpQcG8GxHd0JH0yy/zmHkwOlIOyZQ9EmDkQr7+fPSeaat0ZPO
 oFBtLwVcpiYxnjOpwHAJdDmgyNyNhaBlxzrPezds0vrUoMPTpkIMnurVw4cDn57VE+7A
 gk7U61Vs9Hwwytn0XVAAM3GhV4Aiix9q8Y/McQBx/xVuAsH39RFf1A4Lxikf8wgRDXsn
 geDg==
X-Forwarded-Encrypted: i=1;
 AL+hErEMk0OwnMB5zQcVPlSI5PwNTWXiqQJOWm5vy6hBFjuQTrYy2TshqDj4TPf4OtWAn2XyEut2fONId00=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+TTbGzxteASo39XoVEtDNolNdf0zsqbB7MzIc/ih8TugM79o4g
 lOzSGtAbixUCv37WLGcVPN6L3k+MWKC5MTlgp7URWRDGUU0OFcKw7r+LwaEa6IBx7RKWj6tnOsT
 kK+PscFVK6FbEyAFP2rbIOzzz32f8Z+4=
X-Gm-Gg: AZFdTZebHaT5YqAGnskZr3T+lBNAEC12jBxuTO/75Sp6c9xKTOy5sGouZMdmlLTuXQc
 wIgU0T1d9kLHikHeh7QGmOvw9gWCGd4ldw1Apc4a7nN5IbfuG17hcEazM9pqrxfqkc3UsHKD/QL
 nTVs15yJz8HFlFmQEZysBVonYlDJeDhysshKO2FK4FhgD/ZkfoPAsyBE369UQuTu8Ez1NxRG29C
 c0Au9Oy5TrtKr9hKYcoEsIoyWoVAeH1T45V/b8w9Cz9BxMrJCIs6xk81eGj+2TgZVDMPe3a60+4
 rYbP8lVaoKPPHRWC2sYSs/3gFwaPKJz9RTr/g7yxZjzoNQ+WIEfLUtgwgTia+31kW1Ggk6Jn0Fy
 2ot0B4Sc4Gky4zqLqiQVTLw1WxgJkt8MQjdIK
X-Received: by 2002:a17:902:e5c5:b0:2ed:a96:8a03 with SMTP id
 d9443c01a7336-2f03f27e77amr381917095ad.55.1796205495615; Wed, 02 Dec 2026
 01:58:15 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261125222513.1446099-1-elkin@google.com>
In-Reply-To: <20261125222513.1446099-1-elkin@google.com>
From: Iker Pedrosa <ikerpedrosam@gmail.com>
Date: Wed, 2 Dec 2026 10:58:03 +0100
X-Gm-Features: Aa3M54qstH1U86bNjSZOvrW-mBfnbHDpN1OfwC5dvturBIQ8TL9PM22hkv7-_20
Message-ID: <CABdCQ=O8dim1zLQOjpubjUWw_c_gtr60mKejtc9KpiSEHbdz6g@mail.gmail.com>
Subject: Re: [PATCH 0/3] drm/sitronix: st7920: fix SPI DMA buffer, unplug
 guard, and row address
To: Elkin Cruz <elkin@google.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 llvm@lists.linux.dev, irogers@google.com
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
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Series looks good.

Reviewed-by: Iker Pedrosa <ikerpedrosam@gmail.com>
