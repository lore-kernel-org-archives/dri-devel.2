Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1A38606A69C
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 12:39:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=BFBwAFpv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C0D8D10F8D4;
	Wed, 23 Dec 2026 12:39:03 +0000 (UTC)
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A07D410F5A7
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 12:38:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1798029525;
 bh=n4QLFKRLXBSlAPdgZyNZvHbEBSC8bJSgTkHaue7LiJ0=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=BFBwAFpv9IZ+2ZTxf4brv1k3tGHChcr68/G7+70bSOkUszj23DEhiSFtRAdu68RoP
 GvlO1wCpwPHVWhp2QoI35/Q+b7+1YCrxVDTOzD353+yrzFTZiVJVqXk4znxA84LxDv
 vBkClaQTdR9WUOWHBm0ytKHTRl1hoKnK1zxHfBNUKX6E6xqUmDmtFz2q7plG81kIvC
 xRuybwEe6fyaPlsE8VcotMj9TzFi1Mv6IxHdMu5E0hu7uzQxudmyJkPsRxgPbLLBDw
 1Le7u7jWGIux+dJHDkvdU/ic8Oe+vQ5EyuWz9ExnAfRA+T3Q/9rUEy+1wDQj2U0I8W
 lQKPasanFFc8A==
Received: from localhost (unknown [100.64.0.241])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 (Authenticated sender: cristicc)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id 0C42217E10BC;
 Wed, 23 Dec 2026 13:38:45 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 23 Dec 2026 14:38:32 +0200
Subject: [PATCH 04/27] drm/display: scdc: Add missing HDMI 2.1 FRL register
 definitions
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-hdmi21-frl-v1-4-ec4c74878c2e@collabora.com>
References: <20261223-hdmi21-frl-v1-0-ec4c74878c2e@collabora.com>
In-Reply-To: <20261223-hdmi21-frl-v1-0-ec4c74878c2e@collabora.com>
To: Helge Deller <deller@gmx.de>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Sandy Huang <hjc@rock-chips.com>, 
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>
Cc: kernel@collabora.com, linux-fbdev@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org
X-Mailer: b4 0.15.2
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the SCDC register and bit-field definitions required to implement
the FRL link training (FLT) handshake between source and sink.

Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 include/drm/display/drm_scdc.h | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/include/drm/display/drm_scdc.h b/include/drm/display/drm_scdc.h
index 3532f2ee771d..175715daafcc 100644
--- a/include/drm/display/drm_scdc.h
+++ b/include/drm/display/drm_scdc.h
@@ -33,6 +33,8 @@
 #define SCDC_UPDATE_0				0x10
 #define  SCDC_RSED_UPDATE			BIT(6)
 #define  SCDC_FLT_UPDATE			BIT(5)
+#define  SCDC_FRL_START				BIT(4)
+#define  SCDC_SOURCE_TEST_UPDATE		BIT(3)
 #define  SCDC_READ_REQUEST_TEST			BIT(2)
 #define  SCDC_CED_UPDATE			BIT(1)
 #define  SCDC_STATUS_UPDATE			BIT(0)
@@ -53,6 +55,9 @@
 #define  SCDC_FRL_RATE				GENMASK(3, 0)
 #define  SCDC_FFE_LEVELS			GENMASK(7, 4)
 
+#define SCDC_SOURCE_TEST_CONFIG			0x35
+#define  SCDC_FLT_NO_TIMEOUT			BIT(5)
+
 #define SCDC_STATUS_FLAGS_0			0x40
 #define  SCDC_DSC_FAIL				BIT(7)
 #define  SCDC_FLT_READY				BIT(6)

-- 
2.56.0

