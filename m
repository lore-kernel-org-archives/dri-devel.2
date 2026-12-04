Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13FCC606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 21:46:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=HydhY3tq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6942D10E255;
	Fri,  4 Dec 2026 21:46:27 +0000 (UTC)
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 963B710E89F
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 21:46:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=kemnade.info; s=20220719; h=Cc:To:In-Reply-To:References:Subject:From:
 Reply-To:Content-ID:Content-Description;
 bh=Fsud2Lfv9JtpSZrJB1riSCrWC0Z2cCSZyyj2BZeFMZ4=; t=1796420781; x=1797630381; 
 b=HydhY3tqjGO34dgda+bLnjLR37LWAv8A5yC7VcurZFbEUOnhYXv2wJ+URkmo1D2o+Hkclaf7FsK
 G6sikozt+Mbl/pc/JMCrGya+e/zfrgVlhCMnpInAr9EXrRtTQRyxThmOW+Co1NgnWkVE/1COBuVfo
 KYWYT+NKLLMM2iMUoD35c0O+uZsPLuuMBnkDzqD2mXL2lHDWkOSwWYtYck/ocmw3rDGNTBIUsT2ai
 XMi7+hNroFFLwrRGrKcz/fOGA1cWeTtzh15ugpFbR9Wn+EfTjBOlGu+1nPYfp5eVsbaFZENYftR8g
 3UBt7dee1XBNjnJ5lwSU8iK7YFKl8I2+hcYA==;
From: Andreas Kemnade <andreas@kemnade.info>
Date: Fri, 04 Dec 2026 22:44:09 +0100
Subject: [PATCH v3 4/4] arm: mach-imx: enable shared gpios
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-bl-aw99703-upstr-v3-4-b98b78720ac2@kemnade.info>
References: <20261204-bl-aw99703-upstr-v3-0-b98b78720ac2@kemnade.info>
In-Reply-To: <20261204-bl-aw99703-upstr-v3-0-b98b78720ac2@kemnade.info>
To: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>, 
 Jingoo Han <jingoohan1@gmail.com>, Pavel Machek <pavel@kernel.org>, 
 Griffin Kroah-Hartman <griffin@kroah.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Helge Deller <deller@gmx.de>, 
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Russell King <linux@armlinux.org.uk>
Cc: dri-devel@lists.freedesktop.org, linux-leds@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-fbdev@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, 
 Andreas Kemnade <andreas@kemnade.info>
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=576; i=andreas@kemnade.info;
 h=from:subject:message-id; bh=SZDDq+kT9+NwzxJD5Yfr3A1GtjR6B3ouiNUf4z6+W1o=;
 b=owEBbQKS/ZANAwAKAYRhRfpAKNzxAcsmYgBrEzSXViKLV//l9aJOUltJrutALmr43dO6St1ei
 yKPEsj2WKiJAjMEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCaxM0lwAKCRCEYUX6QCjc
 8UxmD/9SAglAOD793kHp4h6ryWLHPOq5DYEbCt1hqMn6Ut4KjY7Kijxbh2I7OJbKvwtHet4vLuu
 GW5v/pZhTcDPTzgB03+m03O9dpYQRaiRyHnzeBtatyd1VtXDsyiI7cGl7gkR4KcYuBjWTVmX4Xw
 aU+n7xye9O0FYnDeIp6tVlvZAKb4EDQ90AgwId/j5dwxh3YXH5LKLeZxQqECsaEiVx1QtWX2Xnp
 pN0+J4dbg2YyehyBZ5Nspevs+OpAcXDHLDm3WmopFQNEbbf5IVq6S3AdhHJFn71xNYogygLgSbA
 lzElTS4kRHZCStHudMSH2ohnjvey7zQDp4gvaPlpuVahGg6PlWH07Q3jdEAKnP7eHviwKWUpTFv
 ziCnYrrppM4vKVXvy8kzMNlSOiea7Iy9jaNFIfvadSZyHSM39L8NlUERz+ZOdXvXK8KytAM1P0c
 A4JINY1gziZRqdVHjuBXv0G/B3PY70ktxo3M0GZEpvkQZp8JhIR7viQ3L15tghDsXMtzUwVpnkG
 mXIV9/nz5YJ+x2j+54W6raB9epNkjC34NWQXy7bQi7LImcdig1udf9OOyu+OJHbNH1R3TB5CdBo
 t5eNK/41kLmCeLEAnLsQWK9J50VDjJ8PeRRhjQzAz+oHNkNIgZNfNu1u+8xPldnODBbFOTT8Zbi
 6Za2buDnJmgwR7A==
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Backlights of Kobo Clara 2e use a shared enable.

Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
---
 arch/arm/mach-imx/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm/mach-imx/Kconfig b/arch/arm/mach-imx/Kconfig
index 3f0521c652cb0..67b1e9e4dd743 100644
--- a/arch/arm/mach-imx/Kconfig
+++ b/arch/arm/mach-imx/Kconfig
@@ -10,6 +10,7 @@ menuconfig ARCH_MXC
 	select PM_OPP if PM
 	select SOC_BUS
 	select SRAM
+        select HAVE_SHARED_GPIOS
 	help
 	  Support for Freescale MXC/iMX-based family of processors
 

-- 
2.47.3

