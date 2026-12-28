Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E4AA606A682
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 11:12:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=SwhfrGJC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 04D3610EDD5;
	Mon, 28 Dec 2026 11:12:18 +0000 (UTC)
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3B8BE10EDD8
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 11:11:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=kemnade.info; s=20220719; h=Cc:To:In-Reply-To:References:Subject:From:
 Reply-To:Content-ID:Content-Description;
 bh=6r2VyUCNmWEsS3jt58ZI737c5Tz/oKlb0VbJP9iNC4s=; t=1798456312; x=1799665912; 
 b=SwhfrGJC4poJb54du+w/TkdsDTqJbYdEzJhoO/Efb/34m/LbmBzkORCB/qQRGaGYidaTBnNF7F8
 pZcIBhkJ5z+rYwHfTBl09Lk6xlUZ+OU5SM5A6kldoXxgCXfbMC5U19urNnFp2JbYiLMdhUvn0u+uM
 +GIMNWT0/Klo0pOawzN9CGDEwlin+qjxN9nLpfZSrXrUoveLvr0oi+iEApNvPP0b7Fq2r58Ser6os
 pqd9RWSIydvbG6a8aGeZLQUSf9A+dgS6xgW0/GJROEXQx9Bp9DBuFSyiQly1dxoDrH5fFJkCinHJD
 adfgKJBzjORS9mallt81U/pvX5DlSHxtBPfA==;
From: Andreas Kemnade <andreas@kemnade.info>
Date: Mon, 28 Dec 2026 12:10:02 +0100
Subject: [PATCH v2 09/11] ARM: OMAP2+: enable shared gpios
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-b2-panel-via-bridge-v2-9-d33db8c0c0b5@kemnade.info>
References: <20261228-b2-panel-via-bridge-v2-0-d33db8c0c0b5@kemnade.info>
In-Reply-To: <20261228-b2-panel-via-bridge-v2-0-d33db8c0c0b5@kemnade.info>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andrzej Hajda <andrzej.hajda@intel.com>, 
 Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Marek Vasut <marex@denx.de>, 
 Aaro Koskinen <aaro.koskinen@iki.fi>, Kevin Hilman <khilman@baylibre.com>, 
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, 
 hns@goldelico.com
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-omap@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, 
 Andreas Kemnade <andreas@kemnade.info>
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=757; i=andreas@kemnade.info;
 h=from:subject:message-id; bh=B+HNWGxoSQI7ehKxFRPKXbGvEJ7gRA/r6xyjrXu3hVc=;
 b=owEBbQKS/ZANAwAKAYRhRfpAKNzxAcsmYgBrMkOtc+Zw2rab04NPQA0Yf3mqlGiyuVQvREa2E
 Li1Q2pTObKJAjMEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCazJDrQAKCRCEYUX6QCjc
 8Yc0D/9T3tGBBVeh6TcUQsx+FfTtj2RdUuahaU4SRMQYDwxcrf3FEb5WSriVOYeHAiUuLyEJaBV
 DAqewa9Hs7P43F9gXrJ2EyAGcKmlQYOdbqpW43qzmCNSPYJXabAQxZN9Ecr+JMcLI5aYtK8WI8I
 9+/aZkYB1nnz5Ke5aTuF21tK/PENhj0bm0vD5WORFxK8sla8aSfnu1wfiZv0yxPtd8x/A7gXUnI
 gg6rtDlkayvRGZfkH7XSBCwsVJNWOegxNAuUluO2rxltkraTzh2Q2r3X/gr474y+//6y7yijxWa
 UVYHXZsz4L7gC0cqNijmRavpaoiP56onx4Vb5MoyH/mPlTpgkkxwy/0SK9JbYqQ/XAM7oUTTE93
 kE88qr1jErWyVMf4Y3GXSquhWcWJzzJjzKxcdi0EtvtLBoEsG87wcjB/WrpJm91I15bD0QGnBmb
 8a4KgjrYE/EsHSad3Tj+gM+gyRhW79D6686tMj+GcUpCFaFdIRFpyux7oqganXgB8T5mU9AQi6l
 9LaurYU70Bdh16PxlFuhofGN0flyjgUKOgcpdGCT8y5UQ8HfuYdu9R0RyE1m9eY8nEGf1Qnyclz
 6sC3kL/gKY/kWJa2C4pAVPCNJi+KjVmsYlJ/Ucq7WJld9elO/0vVZo9O5LnTJ4BZ3YKv4tvBEig
 rh0NlZIGr/q5PWQ==
X-Developer-Key: i=andreas@kemnade.info; a=openpgp;
 fpr=EEC0DB858E66C0DA70620AC07DBD6AC74DE29324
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

There is a shared reset pin on the Epson, CONFIG_RESET_GPIO in combination
with reset controller does not help due to not parsing of gpio quirks, so
enable shared gpios.

Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
---
 arch/arm/mach-omap2/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm/mach-omap2/Kconfig b/arch/arm/mach-omap2/Kconfig
index 79f8afe3a6bfa..c137e5e8f9caf 100644
--- a/arch/arm/mach-omap2/Kconfig
+++ b/arch/arm/mach-omap2/Kconfig
@@ -35,6 +35,7 @@ config ARCH_OMAP4
 	select ARM_GIC
 	select HAVE_ARM_SCU if SMP
 	select HAVE_ARM_TWD if SMP
+	select HAVE_SHARED_GPIOS
 	select OMAP_INTERCONNECT
 	select OMAP_INTERCONNECT_BARRIER
 	select PL310_ERRATA_588369 if CACHE_L2X0

-- 
2.47.3

