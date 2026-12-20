Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48FC5606A32F
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 11:04:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ilyasm.dev header.i=@ilyasm.dev header.a=rsa-sha256 header.s=spacemail header.b=OjJ+qnfS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4E24010E665;
	Sun, 20 Dec 2026 11:04:23 +0000 (UTC)
Received: from out-zbxj-a73.jellyfish.systems (out-zbxj-a73.jellyfish.systems
 [198.54.127.73])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1BEDB10E226
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 10:47:28 +0000 (UTC)
Received: from localhost.localdomain (unknown [178.226.34.52])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mail.spacemail.com (Postfix) with ESMTPSA id 4jsdHq5Vw4z8sWN;
 Sun, 20 Dec 2026 10:42:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ilyasm.dev;
 s=spacemail; t=1797763336;
 bh=qC3ElP73Rvgns7HaYexYVZ0kEj8tRWJhzud51dRWzEE=;
 h=From:To:Cc:Subject:Date:From;
 b=OjJ+qnfScGfoQWjtVyQ/lSy+eiYSRgoHhsImP+uyYlTUMiVKr8OFV9q2F/sNwMGrA
 E/3OVZD6j2NDWUCzYhhyG5TuaDVHB3rRIyf+quHM3JoAR/dFQmZboVWQzygLW1R+qv
 CxDYRo1+OtXEcsNoYCCpcHThSatAMdh6sH6o/1/KtunnEW7fBZ8YLT8oGcN2PHYSlw
 /v/QpTGCaA72eydMOkWhRgwJLqJS3zC3zpbiC0ln60RBMFbYGQLlGCUpc5U+y6lTrj
 be3G/7kNVvnBXDuk8qTC3dGTgK3j+DtnQgJhogXTu9f4h8HS0h/7tLPTBpJhlIPzmH
 eeMpyS60EYc8g==
From: Ilyas Mallah <github@ilyasm.dev>
To: deller@gmx.de,
	linux-fbdev@vger.kernel.org
Cc: Antonino Daplas <adaplas@gmail.com>, dri-devel@lists.freedesktop.org,
 linux-omap@vger.kernel.org
Subject: [PATCH 0/4] fbdev: Replace strcpy() in OMAP, PVR2 and I2C setup
Date: Sun, 20 Dec 2026 11:41:10 +0100
Message-ID: <20261220104115.7415-1-github@ilyasm.dev>
X-Mailer: git-send-email 2.46.0.windows.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Envelope-From: github@ilyasm.dev
X-Mailman-Approved-At: Sun, 20 Dec 2026 11:04:04 +0000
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Remove six strcpy() calls from four framebuffer drivers. OMAP copies
measured byte ranges when prefixing device-tree compatible strings. PVR2
reads its boot option values from the tokenized input. The i810 and
Savage drivers bound their I2C adapter name copies by the destination
arrays.

Built the touched objects with W=1 on x86-64 and i386 allmodconfig with
the needed drivers enabled, and on ARM omap2plus_defconfig with fbdev
OMAP enabled. Checked OMAP's property output and PVR2's option parsing
against the original code in a local harness.

OpenAI Codex assisted with call-site analysis, code, the comparison
harness and drafting.

Ilyas Mallah (4):
  fbdev: omapfb: Copy compatible strings with measured lengths
  fbdev: pvr2fb: Parse boot options without copying them
  fbdev: i810: Bound the I2C adapter name copy
  fbdev: savage: Bound the I2C adapter name copy

 drivers/video/fbdev/i810/i810-i2c.c           |   2 +-
 .../omap2/omapfb/dss/omapdss-boot-init.c      | 105 +++++++-----------
 drivers/video/fbdev/pvr2fb.c                  |  10 +-
 drivers/video/fbdev/savage/savagefb-i2c.c     |   2 +-
 4 files changed, 49 insertions(+), 70 deletions(-)


base-commit: 49a3e21d494c7a13ace9a20c29ea732fdef72593
-- 
2.53.0

