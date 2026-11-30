Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75C0F606A32D
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 19:09:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=BFcR7LGu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C59E710F384;
	Mon, 30 Nov 2026 19:09:19 +0000 (UTC)
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B6C5C10F384
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 19:09:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=kemnade.info; s=20220719; h=Cc:To:In-Reply-To:References:Subject:From:
 Reply-To:Content-ID:Content-Description;
 bh=Fsud2Lfv9JtpSZrJB1riSCrWC0Z2cCSZyyj2BZeFMZ4=; t=1796065746; x=1797275346; 
 b=BFcR7LGu360TSp35LPXsKEzev3MJ6eAQNSeSidRbI53CnUSfj86/ZPaij47RWV3r23Dlg32xGFx
 3oQgkLr0IAXcrOlFmEB5r3UGrnDss18yo/BkZ6uDHSqu90I3ykrfhwyh2HCkaKgZLh3FcRtkzs7Wi
 k/QxcafPEeCU8ATa666vFuQdJqb1jwKOqCRXdceuRG9TWV6YUjDNaVm4yUNjJK1JToEfAwWE7WK+G
 DHWhCD7C7a7QHN1oabCXE3TmQs/dFlfZVo0L2b3beoKZLuxVLL1vt8rqFqLMlE8MXjIWt52l3DOnL
 5xXr+WI4BrheQQHpBSIfScHKeWj2MjI5lzHA==;
From: Andreas Kemnade <andreas@kemnade.info>
Date: Mon, 30 Nov 2026 20:08:10 +0100
Subject: [PATCH 4/4] arm: mach-imx: enable shared gpios
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-bl-aw99703-upstr-v1-4-986a15505ad7@kemnade.info>
References: <20261130-bl-aw99703-upstr-v1-0-986a15505ad7@kemnade.info>
In-Reply-To: <20261130-bl-aw99703-upstr-v1-0-986a15505ad7@kemnade.info>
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
 b=owEBbQKS/ZANAwAKAYRhRfpAKNzxAcsmYgBrDcm32vWl55BiblM/uvKPi/p4Vhw4jeSUenJoo
 qLaHn2ZFL6JAjMEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCaw3JtwAKCRCEYUX6QCjc
 8arYD/9fManRCbqjv5v8jAH+Rm0oOtUqhbf4jql6y+82nZuZ6dG9OzfTAECSYrr1xSdnRhmIZHt
 GrSf4lfx9BQXO6Wuj0OOXqy+B3mwSm621X3ceX+oEwvzCGAHXSP2Su7YMP5IKcNxkkk93MxyC62
 YUAliOB1IzM8ao4t0T9Xyqy47zZ6TBa2NcKYflKmuW0EPXNQMRnr5Vhjn9v5I1AL2syT2k6znOj
 ESRj3SDTLY8LyfS05h8Mb6g4O5brNRxsZanjk3qTDaZkxsu/l6ybJlnrdcR+rEZC0j+Yv4dcQle
 qYYjRDUFwEPnL3nH7+HlXLfQiXrSS+b5RjdOK4uLPQohF3cuQ/RJ6H3tW7lH7VtABGdF3ctqABl
 gysP6br3vIsIK3lW3YJOHJfs9OQCbq9YGrRE56PNyyM8H8DJ5rIwyLR7mTBGdoWxxVnhmlgyB54
 PMfUjJsGAD2urPbfH/mt6bVv9welFWTCeEZYyDKhV5OuOxe+/cuxGu3NsJY4ThrFR2AIS12dsQa
 0J7fL4OzyyOJGfuj+0sXMLldUHfSLBdLKtrzsCKZ5+gdKhXPNU/RgeVs5gjhvfbgOAvO2j/KMfq
 4K6Tdf6AUG/MRIrTBpgN1Cs6TmKXjLAdiuSPG7dKws9c3TbAROAn4Ukou+6aPypXqqPpUldLsFA
 Y/l9R6UW0o7sRdA==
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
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

