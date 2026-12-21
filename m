Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE29B606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 14:05:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KaFVd5ND
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E550D10F691;
	Mon, 21 Dec 2026 14:05:05 +0000 (UTC)
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com
 [209.85.128.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C662F10F68F
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 14:04:47 +0000 (UTC)
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4bdc22dc8efso9425945e9.1
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 06:04:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797861886; x=1798466686; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=GcvpuWZJkzqIAXojuYxLIDpXfNEQAI5TBa0uDu9PJqQ=;
 b=KaFVd5NDEUMXrO9uzpSKQjc7hhup/lA9n95GKdweTX1P7OYu8MxidezacqWCW9DYb7
 L2vhnDtirBhYkTCz0KGowFi4GAsMY/htqnVN+2y6tIX+G7WAQuA4AQxjOAhHWnJJX9j0
 E7+adrejwx34L/enanIHIVCIlKdFIWqMSsZE988StGDAb/4jnHPfZkywqRt3iGJBo4f4
 Ll2HRM1p9/7P06VFUT4KWcDWD7rcIyjnleswZyaQtLgKbPcsMIADJ+CRLuvdn2XEFKMk
 ED3Ezp72Am6yOXYxe4DCZGkz3o/YEftHI/h6IRELtNZKGZY73LwK5zTX2rVa9dUt87VF
 rShg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797861886; x=1798466686;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GcvpuWZJkzqIAXojuYxLIDpXfNEQAI5TBa0uDu9PJqQ=;
 b=whkPAMg8lZh8i0edC/nbtROy/DE214QvclmEx7ZcCZI8NHRjJGW7Wk0cuix0V861SO
 AOgMYBjUnjEGUZjwQAvPcgTCzLcAYJA+giWrmfVN6Ijes1jYHlbhTyVkRfrNxm3BExs4
 nXOTdN4o0BJUalL62pCmQAXjBNY1DFQcNQ7J9rlPfevwr0Y5mUjzXPgAIwmjjaFzQ0Dp
 DnuX945vGruvCZyNKlSD5D8BdA+j5MfBoWpaWrgZju5o6eKufe89d9RZGS4QWrDazY9j
 5CMbL31yNYT5VCU0MF+kcwCIYO4rgNB2fYodoU4t6+CUsm3e1Oliu5NqxqFZs36L/Tfx
 sjCA==
X-Forwarded-Encrypted: i=1;
 AL+hErGvCX+Ece4JOLiYFoOtRXjiCNxi4Wl9zk+t7uZ3qh7PPUcHxVX8kqx3qI+51fxtZpcifrQ+8Obn90w=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uG3pKIgZE85xKpnfaagYr40biKOtFLQbs2cDhpLwOWOBRJl1geB
 4U3+Lzli1jfYkgZ2C3RmqnCUytLRPJRA3zI+VXGBvKUJPXwOrqXxod3p
X-Gm-Gg: AZFdTZe1H7er8oZM5qJ2RFtGLc5n8Es2/T2X0N41EW7VKq8Vxfi3sSMd0fUSTdqvJ2k
 SPjgztUqSe8qpNWZt7euTbQ569i/PCVqLrqS2qh1sNokVlzM0hr65iqKjDwpU9rw9DIMwIctW79
 3QG/CE/7I5JVDMJl6UgZSJyZa7eBydtxI0zpWRh8FqrRug/yOQyf++e7oOXYeUWIDbX+Axq/FIU
 efXpLtVvFIesn3j5sp2l1/4gcfvfmU3jS2z2PHS5aj2294LLO5SPDo54gGfnK74Px4iUTEAhODK
 YoaNDlK/PAMj6r9dQsslZcnl6DwwDUlulkjVdCnlDKoMCRCi/IkgDqRan8nZhh9D843usBHgUER
 wD7CvoANp/1Miu/8fXww7DxpPGKlwJkBr18ut5erH4rNA3+Opd0xtCsXRtunYuVrW0S6RxQvPgu
 f/92lkY/SYghWrELMSBzQ9uc5CG0AnRbyjN+gVB/VEGs3GNinPpYzDOvkHyxlbLqgnAY7AYCue/
 47yNjpO96ynEfMZvxL2ZdF/QytH3K/vrvhhbMwaozD/3thi1nQCVh98O/PLVqNT8zCyBf2mm1Zp
 9/Jub94G+RjbuWJExGs2jfiUJSliussQF/aqL7ILRDPe1PkYYC9IuuI4RakzfsRpCtDLMluKFNt
 UmXykiDL8ww==
X-Received: by 2002:a05:600c:4f45:b0:4bc:290e:3f46 with SMTP id
 5b1f17b1804b1-4bdb257a0edmr122486975e9.33.1797861885994; 
 Mon, 21 Dec 2026 06:04:45 -0800 (PST)
Received: from michalis-linux (adsl-75.176.58.251.tellas.gr. [176.58.251.75])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2f8c51sm217970035e9.6.2026.12.21.06.04.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 06:04:45 -0800 (PST)
From: Michail Tatas <michail.tatas@gmail.com>
To: Icenowy Zheng <icenowy@aosc.io>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>
Cc: Michail Tatas <michail.tatas@gmail.com>,
 Douglas Anderson <dianders@chromium.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] drm/panel: feixin-k101-im2ba02: Convert to _multi
Date: Mon, 21 Dec 2026 16:04:35 +0200
Message-ID: <20261221140439.916486-1-michail.tatas@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes an error path in panel-feixin-k101-im2ba02 and then
converts the driver to the mipi_dsi_*_multi helpers.

Patch 1 makes prepare return the error when the init sequence fails.
Patch 2 converts the DSI calls to the _multi variants.
Patch 3 replaces the init command table with an init function.

The changes are compile tested only. I ran checkpatch.pl --strict,
sparse, smatch, gcc W=1, clang W=1 and coccinelle.

Michail Tatas (3):
  drm/panel: feixin-k101-im2ba02: Return init error
  drm/panel: feixin-k101-im2ba02: Use _multi variants
  drm/panel: feixin-k101-im2ba02: Inline init sequence

 .../gpu/drm/panel/panel-feixin-k101-im2ba02.c | 521 +++++++++---------
 1 file changed, 253 insertions(+), 268 deletions(-)


base-commit: c4b75eeff93cf05527ce68286612324f7ba2e084
-- 
2.43.0

