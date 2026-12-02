Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 803FD606A330
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 22:59:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=GvLi5rtQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D6D4A1125DE;
	Wed,  2 Dec 2026 22:58:56 +0000 (UTC)
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EDB831125DF
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 22:58:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=kemnade.info; s=20220719; h=Cc:To:In-Reply-To:References:Subject:From:
 Reply-To:Content-ID:Content-Description;
 bh=Fsud2Lfv9JtpSZrJB1riSCrWC0Z2cCSZyyj2BZeFMZ4=; t=1796252329; x=1797461929; 
 b=GvLi5rtQR/Z3f6Bo5zCFn/KBHSKbtQ0QUZNeCTvyP3SIsdzZf9vXOH5mtgFdkG2oX0mPpO3oAWJ
 6OWjcewehk4lgh6t4UL+lRvH8q87kA6HJ9Nkp6mf4P97ptgzix7u+ASfBfdwk7v+s/bI7nhItSAVB
 qCwZeMN2A0DwHgL9jo6ZsybPlie0WxVGUtkQFtpjjw+plUAhz85HX5Kl19veZam9TpqBjOjNyykGD
 /cnNNxlei+xqp0+cbN0m0PMo7zFolM9xuvIXifFrJ6/j+OaWbgB482EzPEX6vosgp/Q8HfVFhpGjZ
 UE1CkfPOjMWmX384RI7AYAP190mmcR4EWFIw==;
From: Andreas Kemnade <andreas@kemnade.info>
Date: Wed, 02 Dec 2026 23:57:39 +0100
Subject: [PATCH v2 4/4] arm: mach-imx: enable shared gpios
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-bl-aw99703-upstr-v2-4-cc41570c0404@kemnade.info>
References: <20261202-bl-aw99703-upstr-v2-0-cc41570c0404@kemnade.info>
In-Reply-To: <20261202-bl-aw99703-upstr-v2-0-cc41570c0404@kemnade.info>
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
 b=owEBbQKS/ZANAwAKAYRhRfpAKNzxAcsmYgBrEKKJg4kkIWG+zD2OnDSDrZFUVOLnasdHaZxRU
 OOG+dOrudGJAjMEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCaxCiiQAKCRCEYUX6QCjc
 8bKtD/4gDEuIuK4D9zldCzEJxtE/M4hFMPiLPAo80I5f4PVStycvHWx8xWY6mL6umTSkJ20IrH+
 mSkJENilHBu7hOwIh9LxL+ARBu8g85mfV3flz3dAs/eYXlazf869WVhIKBlqxmpc3xp6mdRgQlM
 QA8QNXic138DBFLxN23HZcHMqd+OAmRp9Zx+EAZevnwDxCon4aW7iqH0IKAhPEQCjqJkhczoLts
 aKrsCdq9BlbK0ZcAH5DSzAE3aK5gmKczCI3bU5N91K2TDmM7yvmYOYEfGvd2/QtScle+V8BI2If
 Nu4PRfYhhnNR6YeCFvrHHugE/n2wiHJBVQkNye493iEFxjkPI+9XTl4kFYLxvsWKrHQ38zkt+wt
 DsyXgf5CvmE7Of+Nj/5FsNMODpuQmXgTC6+6B59KGQ7XB+21VkanNl358lXGrHI71jzHol7Tq+9
 egXpmJzapEmk9VZKBbe+AW2/ONRMkNju9K5G0f6x1nYjIiNmo4KQaVaDnHsyO4/1xgGj2ZmrB7G
 /+BWeGWZmt8FFHiNxFtNsVk1KWFuUpj6yuiJ6EK07/lUEY0ZULjVScHiwtybnLHgtuwLctZSYCK
 IWfvsgidthVqXiOnDlfoBd5OBY/T/ZbK8xKFKivMSKGzMDe9TlUTYhYLNnqDE2nKxEApgAcLtSM
 xMS3GzRgpgJ4zcA==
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

