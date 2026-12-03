Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F28D0606A32C
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 05:10:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pcBlWoDG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3DEF410E06A;
	Thu,  3 Dec 2026 05:10:26 +0000 (UTC)
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com
 [209.85.210.169])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CC69B10E06A
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 05:10:19 +0000 (UTC)
Received: by mail-pf1-f169.google.com with SMTP id
 d2e1a72fcca58-8b612fd74e1so4952178b3a.0
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 21:10:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796274619; x=1796879419; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=1VVxEBQquIn6p1LzzzlPh6STQuHrHup52pH13VBztf4=;
 b=pcBlWoDGf//WEf0IAjk5y5rC3kEbAjBtLGhkwst4OliXdTn39mh9JygCEhYTf/wuRm
 aS+F0qQcktsY75/hjU0STnxrpg8s1dDuDK3dgn9CD/CgpvcvwVVA2xIwvvd2vAIoQ73+
 V/GCSh7gmuBvthzi3w1Iib2FtPx3EI8AScYVlH++LPjR3EOI8euzBzeihZV2z/iNifAw
 gqRg7gOKfHrZo2Kr1kqLpvD9EvjGqWNmLnHdb4PPHwo1lqu37OIFRx/r0FzoMeqZwa2M
 0paDBUWzoPJW1qpP1vuGtWQ8ib+Jf2lxyJXw3YH9YmCHtCCvXux5mfU3C5ub8Bazc8b9
 p/cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796274619; x=1796879419;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1VVxEBQquIn6p1LzzzlPh6STQuHrHup52pH13VBztf4=;
 b=S76NAryxgJvkNcisekmFNKB7dK6pKzVJnPzp/A0tyqjgPRK6recItO8ur/1h2AlTU7
 /VvhChzLqllged3XwEaPzgh+eXeGAMmN4PfdTh1VYrkk97UC+M59SH1HlL7nqRY8n0mL
 Ye0sSapnzH4+qbtMnnGYt4cHJ3/+ftU9kVlnPEhIijZCh3+zHKPiLWROvM09bFfddmT5
 xKXeEY9G679zqC49pkDIfFBp1/024oRtWkh1ht5XTJaHrmuVyp66+c7CetXy70o7RceU
 1bcFTtKLlFn+s/N2crf6/ycWDKaZmxriItHEmZJtgfmcBqMtTq1Gf3r8EGX0sEVxGz28
 aKkA==
X-Forwarded-Encrypted: i=1;
 AL+hErFWDpoH7mg0hsrcF1DJTnVhy5KD9Pm6cneg6AbSYuesp/S2X9Z7q4NywZpX/Zb1n9b1atPgA7iDKos=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9S5dNUhK6V5BF2gNDRCwwwtykCjoNxV4f8bLSU2TedPOQNanYh
 nO9ljK/XheA5Z2V7bwPr+x+JrveNTjHpydG81EHZIQ0d2DPo8yNHbVqe
X-Gm-Gg: AZFdTZdH5LXjpwP8vtVmjVBqHdxMYKRvUXTRWZUn7IqK/7HMyIG6MMJtGi1EmdN5OLy
 NWfpN5FOM1zWPDbHE+OsC4KPsjbSD2dljL6f88dZcfpIbRVjb5/BBn+x6LOlB2NNBItzYyK4Xjb
 heTkA3XDtAu3V2ecOJ+z4QibGASCOHCVtO1AmbzOxdFKfGuDXkZLBVtyix1t72Cwfs05CD9kRI9
 IjwwmNSxUBg+oUWsqOcP7bp2ituGRtlU8aO8PoivDIKqmkwwztsPIsk+H51Ij9zxMSzWauOWRhi
 4V2m2h95myVGxZ4CMppbTJimZEcfR1qr7akuDz0uE1yV/1eUCuXnzBTsi++xU/8ke8FeMFDFcKB
 zU922TLesIfZdyxmUFGi82IB9mZ4mNSsemk7QjyaiAg8PNI0sg4+gXdCRbN476J0K5tzrs1KTQ9
 ymX0Q1NERWYaSD2b1LZX0Rktv7+DxIFb/7O05SCWUcrbbsXUqAdMs9nyEM9Q2MQjT6NnmBb1VmE
 6acEeFh78VpvQk5FtdgoxsARvFTee+4AfBLpzc5+OKb7vP5iSLeabXKwhZOvcMiCLwQ0oR7zglD
 oiJ0ELpim4NPToUaefPFK17T4UopoE8kTr9pEUmccDzdbhJ69uu1fafqdCvEPPRr9OaPYLUV7wF
 h1EW9wzuANbuerCSthZpgeYL057stNowfam2C5bh8UQ==
X-Received: by 2002:a05:6a00:288c:b0:874:705d:f64e with SMTP id
 d2e1a72fcca58-8c87c6712dcmr40082261b3a.28.1796274619195; 
 Wed, 02 Dec 2026 21:10:19 -0800 (PST)
Received: from NB150512.ADVANTECH.CORP (180-177-145-62.dynamic.kbronet.com.tw.
 [180.177.145.62]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c87077fe3fsm23721870b3a.4.2026.12.02.21.10.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 21:10:18 -0800 (PST)
From: Hsieh Hung-En <hungen3108@gmail.com>
To: neil.armstrong@linaro.org, jesszhan0024@gmail.com, dianders@chromium.org,
 akoskovich@pm.me, luca.weiss@fairphone.com
Cc: dmitry.baryshkov@oss.qualcomm.com, maarten.lankhorst@linux.intel.com,
 mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com,
 simona@ffwll.ch, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Hsieh Hung-En <hungen3108@gmail.com>
Subject: [PATCH 0/3] drm/panel: Convert nt37705 and rm69220 prepare() to
 _multi()
Date: Thu,  3 Dec 2026 13:10:08 +0800
Message-ID: <20261203051011.447841-1-hungen3108@gmail.com>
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Both the Novatek NT37705 and Raydium RM69220 panel drivers already use
the mipi_dsi_*_multi() helpers in their *_on() and *_off() routines,
but still use the non-_multi DSC helpers in prepare(). This series
fixes a prepare() error cleanup bug in NT37705 and finishes converting
the remaining prepare() DSC setup sequence in both drivers:

- Patch 1 fixes nt37705_prepare() so that failures in
  mipi_dsi_picture_parameter_set() or mipi_dsi_compression_mode()
  assert reset_gpio and disable the regulators instead of leaking
  their enable counts.
- Patch 2 converts the DSC setup sequence in nt37705_prepare() to
  mipi_dsi_picture_parameter_set_multi(),
  mipi_dsi_compression_mode_multi(), and mipi_dsi_msleep().
- Patch 3 applies the same conversion to raydium_rm69220_prepare().

The existing *_on() helpers already use their own
mipi_dsi_multi_context and are left untouched to keep the diffs
minimal.

Compile-tested on arm64 with W=1, building each patch individually;
not tested on hardware.

Hsieh Hung-En (3):
  drm/panel: novatek-nt37705: Fix prepare error cleanup
  drm/panel: novatek-nt37705: Use mipi_dsi_*_multi() in prepare()
  drm/panel: raydium-rm69220: Use mipi_dsi_*_multi() in prepare()

 drivers/gpu/drm/panel/panel-novatek-nt37705.c | 29 +++++++++----------
 drivers/gpu/drm/panel/panel-raydium-rm69220.c | 18 ++++--------
 2 files changed, 19 insertions(+), 28 deletions(-)


base-commit: d7248c50b2b09f2680071b0b6d02ce9c2a569f5f
-- 
2.43.0

