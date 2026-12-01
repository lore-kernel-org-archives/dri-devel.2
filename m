Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8ECA606A31A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 09:32:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KKndpWTK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5382510F6D3;
	Tue,  1 Dec 2026 09:32:37 +0000 (UTC)
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com
 [209.85.128.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 068A610F6CE
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 09:32:31 +0000 (UTC)
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-49d05d51553so79005195e9.2
 for <dri-devel@lists.freedesktop.org>; Tue, 01 Dec 2026 01:32:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796117549; x=1796722349; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=/O+lq593H0PXmK301BWVlv0TbSKoz31DBtbofbQ4oQs=;
 b=KKndpWTK2kyfPNUK99M76+y1VrCGtUOzhRazp6NHaW7HFsCTa56HEpoLr0V7RL37TJ
 KUV04z6UPHktZGwYz4lOmU4dvuaesicSregW7I5liIERjHIAQj1VI4pgaQjKc4LyZ/HY
 8TlPjEuD000nKpxAIam8t6oTX5n52t/wQRU0aguxXbEUIiqKHiwFGM5YuCZ2PXXDwFdK
 eIakDmUbVB4dnou0claqT6zWL8z+0toVhMwsGJ525V3F+nHxEfM5df/3GBO1dSMlqM/c
 k4uxwcIbPRBmiHWzCFfxWe9mJrXVKKNvR7+vg8bkTVZyzRdqvcPtViRFXBG4N3c+dAo9
 mUMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796117549; x=1796722349;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=/O+lq593H0PXmK301BWVlv0TbSKoz31DBtbofbQ4oQs=;
 b=NYz/3p0S/xqJytXa1IYGR6USltdvRd6VNMZyHPNh8Aa0wxo0/MRQdUXtmYK3fNfGkI
 j2DHslaLYKjoFSLhimmq0AvEHkWryfOvqTZzFs6/gwcbgy0qsuFDLJM70/QOeA2zQX/P
 wxviTFlxKUfZUvhjNQYADro+ghqj0Mh4dgkO/1dBx7DO6E318UoSFmroht/yGsrFXavF
 zdoPEx93kEcNpLsYsZ/XJ6BoFEG7KB6VrEiW6ikn3p3O2XYd6rhMUP0F9tjQjaAhJRFa
 geyfOp5mV/U3MYMBExnFK90hcUbGNCFIst5nrbiShM5k/tm2ItS4/Sl8ALFPKOPp8VOp
 IiKw==
X-Forwarded-Encrypted: i=1;
 AL+hErHHEmdLyplo2Mnz0b+jbRylu8sH4ZnnyzEbsBWmpdiivNRwwhVFk+WxZrHn/Ucfe8yzdMjvp4yyp14=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+8Of+BRMEwwzYDngwyOQjuB75zR358BarNwAMhayIM47N3lm0g
 +qgHTjUZzoXIGtSnXVKkDBci0/tOkAjqFjUDX6f5WlPrdE3c9IZF6YVb
X-Gm-Gg: AZFdTZciSwxoOLNxZ/73JStsNLR5dc5ae3tnDZ6GrQWfHPIT+nlLPsbWhS5HEs3OUl/
 TVRl7eJ35/WADvfqaFN5sdkLLLz6+RQsrJ6sMjvVW74mkqCRl9B8ZEymH4D39xQLSLbYqHj2WEP
 RQoyOHn123LDqyN55Z39Ic0Muj3pPnn5dPGBACogZiXJvH/ikSLOgqFc8You1FTJwX93vixid0O
 mBb+afeDVIIhLftDit76/8mG09uB0mCG+0uesR77Kjgdva6IEWarEp2FW2Fp29TADD0VvfdeUpS
 b12PIQVJLeqDaZrymMmjTf1jwInQ8hxHlvp96GcWpw3iadgxgRTRPXX9is43KikbAtzg/xVhJzi
 ZRBOyjJHng8CuMnVgxUBK1SLxtB1eNMDS6LxggQZtw8AUHdUV+A7hmrBj48+lej28dNRQTZ7dTP
 V8tuaYZYKpV5+g+GljlMYEUZRj9k3dFtwlEmVbwwr1j1tja6dlNcAflcx/bcFGMNlrdYZXMZsc1
 JZKTs4DFiBk/oCROVrehObgmy8Y3cIr9g76jCDtzCoB8AjA1MhSfrCHhj3K9Qe8yKGomzpsQsrm
 PnPiEusZsxSvoi7o9ahDVLNGJj6Npsg+zoozL+7rV12Y/L+cgtbu5LM=
X-Received: by 2002:a05:600d:1c:b0:4a4:fc8c:cfd9 with SMTP id
 5b1f17b1804b1-4bb9de0d5ffmr446398255e9.25.1796117549333; 
 Tue, 01 Dec 2026 01:32:29 -0800 (PST)
Received: from ingenieria31.oficinasStQ.local ([79.116.4.158])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb884b8429sm1574579045e9.14.2026.12.01.01.32.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 01:32:28 -0800 (PST)
From: =?UTF-8?q?M=C3=A0xim=20Pedraza=20Padilla?= <maximpedraza@gmail.com>
To: Kory Maincent <kory.maincent@bootlin.com>
Cc: Jyri Sarha <jyri.sarha@iki.fi>,
 Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Luca Ceresoli <luca.ceresoli@bootlin.com>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH] drm/tilcdc: Fix the driver data used in suspend and resume
Date: Tue,  1 Dec 2026 10:32:27 +0100
Message-Id: <20261201093227.242432-1-maximpedraza@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <5f25071e-8c8d-4b05-8359-fd63757a3c1e@bootlin.com>
References: <20261201091036.230021-1-maximpedraza@gmail.com>
 <5f25071e-8c8d-4b05-8359-fd63757a3c1e@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Kory,

On Tue, Dec 01, 2026 at 10:29:04AM +0100, Kory Maincent wrote:
> This has already been fixed.
> https://lore.kernel.org/lkml/20261103-v7-4-topic-am335lpm-tilcdc-v1-1-b7f91f9c9a05@baylibre.com/

Thanks, I missed it as I only checked drm-misc-next. Please disregard
mine.

Màxim
