Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A8B8606A32D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:44:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ibARIPBs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CA13910FBCE;
	Tue,  8 Dec 2026 15:43:42 +0000 (UTC)
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com
 [209.85.128.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CFFF610F34E
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 12:51:20 +0000 (UTC)
Received: by mail-wm1-f45.google.com with SMTP id
 5b1f17b1804b1-4bb6057b333so16210105e9.3
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 04:51:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796647879; x=1797252679; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=+rs6oCwVlrIdzchi4q23YtIiHFTAvNDktchlsJmi7Z4=;
 b=ibARIPBsaQ75VnFTquREkAEwgR/2LO0d+E0ecbKvWiSH6s2eGpCOxxHwtZ8Hr9LEU2
 2K2+WetHLiPjNwqKO+kTVPtiL4VWV4DI0lzFnAi6HEHyM+ixeYVdqM1kvR2mInNXdS6V
 7Dfx2EWYsLTWZMyHJqAS8u/PFrqSgPZKVQ0PTiHHKlhbPoCW1UOj5monFh+loS78mgSR
 dXC8IGFAFjWgtVzZB9a2AtANhDRHjkEfoi565/NdSxwd7WCTCmVtCReJG0tGG4jVQpO6
 J6fDLiaEVimA9qmAK+NLY+hx2bt4Okj+DtF61kFMTjNI9pRu1JHhE60qQJG0o9M47X7N
 nIlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796647879; x=1797252679;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+rs6oCwVlrIdzchi4q23YtIiHFTAvNDktchlsJmi7Z4=;
 b=YenKKDpHXWd3RBy+wlyi6LBvFVYAEgFgsitqdFINRM+DYxEkS8X2+gSfenyHHb5Zwi
 uKXLNXzCMqLMqabl0wgzdrMxwEWgRrr5ebYq+c5KqkdGtBquJMeARDhI6hOt91y6ExQz
 sGB/v8Pf82zZy1QnbGah+B1D2uAvCYdnfJIYR08kR8PFYgevgzzZ1rxa62QCzJjtDEiD
 B8TOxHPwLfzygSKebxO9ZNzIngVPHzhVVeQjhxFBbf/36UNLX/TLYzF+OhKKq/vMSnmo
 Tzi2ihjEfKJ5EyoO/PYQRl0253IIl+ld0xTRAu+tSSqpkdM9/ykz3zDU0gLK08MCnljM
 SqPg==
X-Forwarded-Encrypted: i=1;
 AL+hErGhzYXSucevtDNN2rFk1WTPwbonOiUQ9Fjtct6tYkCEbzXzfmtJMnoOpiDAb+v5PIop58uDIzeEUfU=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+dXLJL7CNE0p+bZB73X+/zZcEP4Es0l4jE37o6cLQ/dXeKPxXx
 9tMhqWx6vUIHOdxN0zvg+w4jzO5aMQht15HLh8Ag/+6pr2QPq91zAZ0x
X-Gm-Gg: AZFdTZfLTPnV2pzYDMpKGmdPmDV7bQt0kwWyc25ZNnyM0UmFiqSGgJ1EXj+MbYwqGZu
 KQRTvHzUUZDOcxJ3IAk9SYg7R9ZhVmXKkQ8sOsrUqnLYZocFLg9F2v4CLxHAZqz4VYfI3bDgoRe
 3gNqwCb5fsEshz9ZYDUYFPhj6W6R6NS/foEpBg3+dkjnheflOy8kZKEd/dgZNsxVzCMGCfXYt+C
 7PlteUg5q82k1DqjJYWigVkdd38wErb3nR5Oe3IwTLv6Z5I+aQUGKZ1bANs32qXCSRGYiA0vORl
 CJnz0U9KU8ko1+ks9JCi4fwUdqpykWzAbf6K6u2HhS+Q15RhSu2o+YfcZw1QRLC/fqCh8cw9lIa
 J9mA1TirrflrdeFcKpOGzwU0tRWFjtNL4+tqyG19qE5g3qznOOWWhII3GDUdEvFJTMps/z8Cxoz
 Ktl16R7haZIn/2q2YpeZGz7mlMJz8Vz4Thmo8v0TErA700yIoHK7HgB730LkiKl3uhBEP3JXGVL
 DwJkmhhqlfW2STnDj7k49y+vhnf2Bj9DDUX18nMcEXcbKoX1bN8JvzwocwlKPLKooTUXIO+6VkW
 mtd1cn/wyVXuTBMhuSc5ykUde7yjkZBrkuXIfOaSO+hT+dli
X-Received: by 2002:a05:600c:354b:b0:4bb:5345:606b with SMTP id
 5b1f17b1804b1-4bbeb8d43eemr206726885e9.31.1796647878933; 
 Mon, 07 Dec 2026 04:51:18 -0800 (PST)
Received: from salem.tailf58dcc.ts.net ([86.125.23.23])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4dce37dc3aesm530297f8f.42.2026.12.07.04.51.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 04:51:17 -0800 (PST)
From: Lorena Tanase <tanaselorena3@gmail.com>
To: bjorn.andersson@oss.qualcomm.com
Cc: dmitry.baryshkov@oss.qualcomm.com, konrad.dybcio@oss.qualcomm.com,
 linusw@kernel.org, arnd@arndb.de, luca.weiss@fairphone.com,
 ebiggers@kernel.org, michal.simek@amd.com, sven@kernel.org,
 linux-kernel@vger.kernel.org, imx@lists.linux.dev, tomeu@tomeuvizoso.net,
 frank.li@nxp.com, daniel.baluta@nxp.com,
 linux-arm-kernel@lists.infradead.org, robh@kernel.org,
 dri-devel@lists.freedesktop.org, s.hauer@pengutronix.de,
 kernel@pengutronix.de, festevam@gmail.com,
 Lorena Tanase <tanaselorena3@gmail.com>
Subject: [PATCH v2] arm64: defconfig: Enable Arm Ethos-U NPU driver
Date: Mon,  7 Dec 2026 14:51:06 +0200
Message-ID: <20261207125106.11928-1-tanaselorena3@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:15 +0000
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable the DRM accel framework and the Arm Ethos-U65/U85 NPU driver
as a module, used on the NXP FRDM i.MX93 board.

Acked-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Signed-off-by: Lorena Tanase <tanaselorena3@gmail.com>
---
Changes since v1:
* addressed Tomeu feedback, modified commit message to specify FRDM
* dropped RFC tag
* picked-up Tomeu Ack by
 arch/arm64/configs/defconfig | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 331ff5827dd6..0565af5624e4 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -1089,6 +1089,8 @@ CONFIG_BACKLIGHT_GPIO=m
 CONFIG_LOGO=y
 # CONFIG_LOGO_LINUX_MONO is not set
 # CONFIG_LOGO_LINUX_VGA16 is not set
+CONFIG_DRM_ACCEL=y
+CONFIG_DRM_ACCEL_ARM_ETHOSU=m
 CONFIG_SOUND=m
 CONFIG_SND=m
 CONFIG_SND_ALOOP=m
-- 
2.43.0

