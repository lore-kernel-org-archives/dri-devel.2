Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E46FA606A322
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 05:24:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sHMCLsVM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 34D8B10E159;
	Sun,  6 Dec 2026 05:24:08 +0000 (UTC)
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com
 [209.85.214.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B9B0E10E159
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 05:24:01 +0000 (UTC)
Received: by mail-pl1-f179.google.com with SMTP id
 d9443c01a7336-2f04b676219so14928745ad.0
 for <dri-devel@lists.freedesktop.org>; Sat, 05 Dec 2026 21:24:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796534641; x=1797139441; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=UHcHahtHt9O8JFr6eTpHlvNxIAKq8l5++1X9PcYBN9I=;
 b=sHMCLsVMKFxVrch2cdpgi6TN0snZKB//Vi482F1hWFQA5Wfuyq3EaJs7Kz74drb55q
 qvXxDtEa7llfxMPxjjzh/1KNCujgfibXg7R6XD5ixzx4UizxlTqDoSJPDs2Z52HtiVa2
 xy25IKz2vJlWJ4IOELJyGVL3B3hQA1+JMWcTFRW1U84MqYd845jVwWhDDXzSDewRcekI
 LRjm5z1dNxobUyL7DrQuHLnX1rnEOc3JFf7bYcB2k9g6S0HSU7klRMtUZSVU/cjZbs9z
 2p3Tejb+0ctfGO4SfUFJ1kOelVo4+eebG6rEovocfQES4eLobnRw5ndvpAA8zKfiHbDq
 i09g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796534641; x=1797139441;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UHcHahtHt9O8JFr6eTpHlvNxIAKq8l5++1X9PcYBN9I=;
 b=BQYZIDrw2LtxqimDUPWBS5z9jCviVFd4h9WOaEWZczIZUSKa9LEOKvqgsdj2fd8B8W
 lHHcquYIdhUlk0hxzqkXK1bEAXwz7Ph9tgdoT/4YGObcP5d/x9uM3d/O2bwMtzy8jKNA
 p1EorTMiUwvjng3ph4+NAvKY7uutUN4kwU5zQobBG1wbArWgral3THOT1m1Nl9s4dTl7
 qAL7yP9aq0gbuYXtc7PvKvZRTiuZbVRoMre+so3ABp99wdIebISqPuq8YdWQvLBcBoGH
 Yi/MGh6HahUiFKPFUL1QU5qgpf90E9b//4utvUteBnmRohB9iRlmJCCVhqPbm2XOs3n0
 1ENQ==
X-Forwarded-Encrypted: i=1;
 AL+hErE7WcZ/zVTsZ2OOdonGKfCbUVU9tD70UbWpBcfZSz99wVmOHXPHRckUf0jSeLspjkurbPYtQj34UeU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEgAbzVoB0NlfYlcGgKhxcseB/Q0TYj1y09q8uNJ7N3g5Qkai/D
 yZo4fXMXRPIyM9xLFmq56KEuThdjtNhLzQwwwOqoJxKGXHkWomc7FNrT
X-Gm-Gg: AZFdTZfzrHRB6YY46WDvNE2y4NrLTTadMHC4mqJxJIzq9yiOXp+ZBEhcoIsUh4TVYrF
 iEl1Ek7OLHws5NBiX9NkjLFMrpeM4+Vwl+qYpnw63ej2ZCaaOnpYexoLY4SaHLBBuZaqrp1JN8Z
 G4tZ4D69svDWM8zKQJ4fGqx5PGe8JNk3z8PA3LnjUBAbiMrmijUtVrnnR4FI07NWvBS3/YHBX+g
 +zi7eFQRzrOf8ZmvDHAsnioD65A4fqZustujGAgIfHGoLjbCVkun9XJaajWKI48CB5mSjRVYRgS
 QV4cVyxU22QCxCKekPbIjeOP1XjDCq6dG35zi5lClGr7z5X8yAQmgBk9avmgR4QloMvXk4ZuFYF
 ahax2cuZ+7G7bOn+BgoV+jcYThTrEOrYGsum40Sb8Jub5ECpkYNC9i7geedcEM5hrBmtsIj0V3I
 n36oqNUPI1U8idIdzUnSOVq/a/ogybU29OvOKGk0AiJJZEEJWTvxCd6kcamwuCt5FaUz4guKR3d
 VV0PjVHn0BIpgRa3Vk30QGjOxd79epMa90Raj7jQXj7asph5I+xe42UuDbVHu23GuML1f2oDq7C
 /7fulkI4E3YB6Ucd/bh63yqcw6Xc55tx6y5+nrGhOUtB9xRMFQ2q1WhQf77DCJe6CvxV/gktx9c
 rQz/Q8IoDfLgcDeq/Wu+HGn8nxx1x1c7QLIgJ9T9gtHLWxktfu8byItyupnc/INxlfb/169qmDK
 oi
X-Received: by 2002:a17:902:e891:b0:2e8:6ae2:75db with SMTP id
 d9443c01a7336-2f1ba196706mr62029625ad.41.1796534641175; 
 Sat, 05 Dec 2026 21:24:01 -0800 (PST)
Received: from NB150512.ADVANTECH.CORP
 (2001-b011-6c00-3d99-5949-ff2c-3381-93b7.dynamic-ip6.hinet.net.
 [2001:b011:6c00:3d99:5949:ff2c:3381:93b7])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f1b7941759sm33497645ad.51.2026.12.05.21.23.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 21:24:00 -0800 (PST)
From: Hsieh Hung-En <hungen3108@gmail.com>
To: neil.armstrong@linaro.org, jesszhan0024@gmail.com, dianders@chromium.org,
 akoskovich@pm.me, luca.weiss@fairphone.com
Cc: dmitry.baryshkov@oss.qualcomm.com, maarten.lankhorst@linux.intel.com,
 mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com,
 simona@ffwll.ch, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Hsieh Hung-En <hungen3108@gmail.com>
Subject: [PATCH v2 0/3] drm/panel: Convert nt37705 and rm69220 prepare() to
 _multi()
Date: Sun,  6 Dec 2026 13:23:52 +0800
Message-ID: <20261206052355.259501-1-hungen3108@gmail.com>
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

Changes in v2:
- Patch 1: Collect Reviewed-by from Neil Armstrong.
- Patches 2-3: Return early when dsi_ctx.accum_err is clear and fall
  through to the err label on failure, as suggested by Neil Armstrong.
- Link to v1: https://lore.kernel.org/r/20261203051011.447841-1-hungen3108@gmail.com

Hsieh Hung-En (3):
  drm/panel: novatek-nt37705: Fix prepare error cleanup
  drm/panel: novatek-nt37705: Use mipi_dsi_*_multi() in prepare()
  drm/panel: raydium-rm69220: Use mipi_dsi_*_multi() in prepare()

 drivers/gpu/drm/panel/panel-novatek-nt37705.c | 28 ++++++++-----------
 drivers/gpu/drm/panel/panel-raydium-rm69220.c | 21 +++++---------
 2 files changed, 19 insertions(+), 30 deletions(-)


base-commit: d7248c50b2b09f2680071b0b6d02ce9c2a569f5f
-- 
2.43.0

