Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E72C8606A322
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 16:42:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V0vlvnO5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 409B210EE0F;
	Sun,  6 Dec 2026 16:42:26 +0000 (UTC)
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com
 [74.125.82.178])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5660710EE0F
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 16:42:20 +0000 (UTC)
Received: by mail-dy1-f178.google.com with SMTP id
 5a478bee46e88-3866a784546so3550258eec.0
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 08:42:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796575340; x=1797180140; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jyScFJJ6B7hmENjphWDbhcDvooz1GD5CcA6dQ0iDWlQ=;
 b=V0vlvnO5pSpVZPhEJgqB55L6U/Db3+3pKJiuRTva7Ct9kGB/xCN8i741n3Lf+u5Dzw
 rFH92cmhl4kHWgMJ3HwUMH2Za5xKlHZgdPA+/v3FHq9Mr4Hsmvq7/+FTx/Un4e8ZBMGq
 ZmoeWfYfE2Yan2dxgTiq9vFRqHCA+5yCm3TIjXe3vI0GCnVBQbR1VpHnzAWor6Jjy+hT
 mfPb5fOlUs/UgtrUFzA/EzhLqtEi4t8rvdfcHh3ZVN8GnlvojSH4s1RwmSszoi+sZ5Or
 xfIcvubanFyO2FtOJ2mdo/BcVszkgBET8xw+ihIiAbaAo9kzR1rKQvayrSUe/zKjz08+
 jyFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796575340; x=1797180140;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=jyScFJJ6B7hmENjphWDbhcDvooz1GD5CcA6dQ0iDWlQ=;
 b=KYHHmw7y6pIClo4hzGed7oatBoF07DbdNw7Vf8hsUJLEgqtR0COOtlPLYc2CNon/J+
 FHnSd5HRyqyRxk4DZMEg4M11MMCMmBmeHLl7JtLcjO/ckThdl0m0SETsTAMRgItrfL5+
 rNA1MpsX4ndWtVTG6bx65fE2OOlHSpgtbips011Ggte9hC9OI31veJD7bKxvD4xMY4HS
 GWizzeQc9e4HL0NpWmYDLgaj3qdDFyqMq+E4XYVejKfuBCqeD7CfIICh5Ia7attJ+6eq
 pvLykQMpv1YwUCKj5wBEPyIzeIV9S0puJwxfSsWDjzGTt80kw01D9HnD2peCcXWGcqhm
 nekw==
X-Forwarded-Encrypted: i=1;
 AL+hErFft1jQd8jv/0ckXTMQjiAJ/KD1aHwEbbYOfTGJKpQNXuVXQvQBr5+6vfykGBfEUgbSUYzwiNf9MJk=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFez9ib+PjR2JD9DOzMRs7zZkEbViJua0kA5lpgV9QBEOFYMTO/
 TQ6InhjDCHXHKUEqm4t/jVAPdcndiF2iOapeCAy/QYcG9s78gI4juW/H
X-Gm-Gg: AZFdTZcGMTEWfbZ2g4lC/agrgxVYvvNmvHEILzt0l+nA8F+5my5cRAzqbaSF7YVwFsI
 9gO1XHXQF2xQhy2PwvQdfxQBaXvSZrBSUwpNEaRQ/DvEzEHFCb8mzM7KwGyIXNbPbBYop2I7Tn8
 CoRbykeyzCy+Ab+3I4de9njM4Ami0RWGdpYmSnguhqcpqGP+nKPOUerafHVIQf2cl5+wWQxe7Wb
 EBQDsioW6Q1nerO0AfC0qYFq3iTDkcgNiQy/n7ZLOZYD5l26AT6gbXX/8eeEE77825oLcTw5iy8
 6pueTddzMxORf+t8prmoYDUlMD/lmnIgdfZCAR4YgasEJzYWJyrkFYLDbn/0/wyLWh2e1wwk4AM
 YMIECLkIrtf8EuIDjRmLkt+bi6utxH5pyWGN5INgs9tkXdWsHOR1tenHQCn77IgNkX9CahWLNGx
 tRrqYAy96RQe8s+yDpw30QKbmiNbUpsrLdU3dqKQGscaCRbaUI02dGiG1uZ4S1pg43/cg5X2fgq
 XEZZA+K5Ir53r8E4wiFpE+/NzNga9cEY7a9KulcQFHDgNwINKeU/mj+xQMac8xtUX2Z4Q7nkmIh
 /I1BxB5kqYCZQzgl2eNXOSHRowTP87winNHuKw==
X-Received: by 2002:a05:693c:83da:20b0:385:cbc5:7eeb with SMTP id
 5a478bee46e88-387520dc6a0mr7719806eec.15.1796575339429; 
 Sun, 06 Dec 2026 08:42:19 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-387522491dasm34069654eec.28.2026.12.06.08.42.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 08:42:19 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: Lyude Paul <lyude.paul@maintainer.cc>, Danilo Krummrich <dakr@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, nouveau@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, kunit-dev@googlegroups.com,
 linux-kernel@vger.kernel.org, Munique Feitoza <muniquefeitoz4@gmail.com>
Subject: [PATCH v4 0/2] drm/nouveau: add initial KUnit test suite
Date: Sun,  6 Dec 2026 13:42:03 -0300
Message-ID: <20261206164205.172896-1-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206162110.136454-1-muniquefeitoz4@gmail.com>
References: <20261206162110.136454-1-muniquefeitoz4@gmail.com>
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

Changes in v4:
- Prefix test modules as nouveau_*_kunit and use underscores in KUnit suite names per Documentation/dev-tools/kunit/style.rst.

Munique Feitoza (2):
  drm/nouveau: add KUnit tests for dispnv50 head helpers
  drm/nouveau: add KUnit tests for gt215_pll_calc()

 drivers/gpu/drm/nouveau/Kbuild                |   1 +
 drivers/gpu/drm/nouveau/Kconfig               |  11 +
 drivers/gpu/drm/nouveau/dispnv50/head.c       |   7 +-
 drivers/gpu/drm/nouveau/dispnv50/head.h       |  10 +
 .../drm/nouveau/nvkm/subdev/clk/pllgt215.c    |   2 +
 drivers/gpu/drm/nouveau/tests/Makefile        |  12 +
 .../gpu/drm/nouveau/tests/nv50_head_test.c    | 260 ++++++++++++++++++
 drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c | 124 +++++++++
 8 files changed, 425 insertions(+), 2 deletions(-)
 create mode 100644 drivers/gpu/drm/nouveau/tests/Makefile
 create mode 100644 drivers/gpu/drm/nouveau/tests/nv50_head_test.c
 create mode 100644 drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c

-- 
2.56.1

