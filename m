Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC954606A322
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 05:56:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xT2LDl7L
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 91C341120EC;
	Thu, 17 Dec 2026 05:56:47 +0000 (UTC)
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com
 [209.85.214.180])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7D2B41121FC
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 05:56:41 +0000 (UTC)
Received: by mail-pl1-f180.google.com with SMTP id
 d9443c01a7336-2f402a8ae66so620855ad.2
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 21:56:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797487001; x=1798091801; darn=lists.freedesktop.org;
 h=references:in-reply-to:message-id:date:subject:cc:to:from
 :mime-version:content-transfer-encoding:content-type:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=cDfC3kWBkc5M5OKf6XvDaMUgBNBe5N/brUymHqteL4o=;
 b=xT2LDl7L3UwdZ+rEC53Vg1zKx3olqfzGiQPYOohupsVdAixU83adwh32ffHR+VcsLt
 ZIjN611SjySjBCcx+ljC5uEohHNnsUWsjeIAeZIxjhgpgAyV2kYzvCw+/H4S9rv5OFAF
 lm8+GAgrv+aybfuQ741EEH2i8HQUE8YR0RZDEVQke2FPTpzLhdka/im5FAcONCU6/kG9
 pmzbwSgkDwbAzbznYR5TO+owrrDn5Z6QjusdaVIgkJDeGPJQ5ydy04DSQ0wgfW1exqHf
 7EP6unrcGsbow8JdU/j3b6oWOsV55yCgeuMT5Y2hSsniu8BkZQSwnWcvrBsy5zQHQKoR
 cY7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797487001; x=1798091801;
 h=references:in-reply-to:message-id:date:subject:cc:to:from
 :mime-version:content-transfer-encoding:content-type:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=cDfC3kWBkc5M5OKf6XvDaMUgBNBe5N/brUymHqteL4o=;
 b=pEIQTGddt/xqADBXwS3Zhj4DekUtxnNQBzsFV0SbqSVeRsh5Gh/Pkdjae1LtlVA/s7
 Xse9gLHjySKd5gEKnp2Cc69sXdTxaMumirqST1mLxF9W7sv27ZKUgrGYqQobx8jazFpj
 eDpOmNlrWDiddstUQkfsI6EfH4uvCMVlPWjsojRAfOBSH5UmNmHMvA28ZCzcDFoptqqq
 muuP7pzKEt2scs8PfIoddMLytHk6smsLEZAh9zbUl5qFu04X8HBbfh+W6hpGzJvZhM6F
 xosP4hHUuzUu6JgoVSdcvFnhXB5CYTCTObnOFpa73paUfgqaM6n+Id+VWhf4N6qYk74t
 k5FQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEcvIAQQsARbGvyQkVxP3n2wnCN7ct6z9l4zCVjrVhJHeGtsMuXg9lLDZRyim26JPJ8aUYwAP9rQs8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHPM8qfzbhdcIkfUTdQw8nOhY+sKKVVVx/PZcVpBFnqvCk4HvCQ
 QMxb/HwtomW1WR3S4fWkUvs83Nok/MUq0BAR43ZQkrLCOgL2v1dm3Fxs
X-Gm-Gg: AZFdTZdjak0n1J3AYpMMytE80/1RL/eywKha+N8/RhXxqYUsyTqFQcj7dLLGx4ZT/6B
 k11ld4aSf84aUOsMhHs1crxiA8wH0s/JGT08mUxCgOpNd+tD4/45hfCyLVXZbSZP35RZzqxTgAA
 RK6aM4zWmyD/schA/q0v8r1iIMxfpP3m2Scsarz9BfWv0neZ1aeU6FXgsmAt6pSty4uLTvshHMr
 xhzCk/fwhsSo4GvVL2OcxVitfhkA4xOBHKu2xkVC3Lb6Y8G9TwOfRxeIuGZA/s4A201VIP61Naz
 Q7siyPkiWfRYJYOBsSx66YkUi8TcAcQRXEUxBz9GIPeS5UVRPxHMJUV5ECyiMic7dBQ8uI7uPnT
 rXqWJDB4+XqxMfv0CGX8oPRLeRlOAs5ixglWEtOr5CWDVBTdciksGvIp2qf2rSx3ykcD09ec38H
 nwM9zD9Q4Zov4gHbCV6hFueCq1cW1WUfSFrF4aHaTtoXTVcPTTbFQai3Q+gNmVhjBZOXkUNBOlh
 7jAzeXUnmhnr+S2chi8uZox3PwVr5HKIXYWJPPSSSxgIr8PQf21T9zDUuyp2zBA1AcRCXVjPLmi
 uJuLMqKUJ5tjLDR5OA2Olum1zcs3HGPRXWTg0+U+wbZ8bJFiKg==
X-Received: by 2002:a17:902:e551:b0:2ef:ee1a:1383 with SMTP id
 d9443c01a7336-2f548b711dcmr13579595ad.3.1797487000836; 
 Wed, 16 Dec 2026 21:56:40 -0800 (PST)
Received: from [169.254.0.1] ([159.226.94.124])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f509a56c2fsm69896715ad.31.2026.12.16.21.56.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 21:56:40 -0800 (PST)
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Li Sheng <wirsbf@gmail.com>
To: Qiang Yu <yuq825@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, lima@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] drm/lima: fix crashes and overflow in error task
 dump
Date: Thu, 17 Dec 2026 13:56:38 +0800
Message-ID: <179748699816.117346.71334272489562196@gmail.com>
In-Reply-To: <20261208095633.2973963-1-wirsbf@gmail.com>
References: <20261208085104.2881023-1-wirsbf@gmail.com>
 <20261208095633.2973963-1-wirsbf@gmail.com>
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Qiang,

Gentle ping on this v2 series. Please let me know if any changes or
further testing are needed.

Thanks,
Li Sheng
