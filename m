Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87432606A333
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 00:18:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=etcZtoyM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7C92B112508;
	Thu, 17 Dec 2026 00:18:00 +0000 (UTC)
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com
 [209.85.128.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D187310EE8E
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 00:17:45 +0000 (UTC)
Received: by mail-wm1-f53.google.com with SMTP id
 5b1f17b1804b1-4bc2532ec42so2013985e9.1
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 16:17:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797466664; x=1798071464; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=l0/GlautAUJy3X/w4IBOr65+T+UWWq8jxtVwb3BemFc=;
 b=etcZtoyM8BI5FImyFqhn+elX+t/lwiTAXMhR3aaUXocIkx5YUckJz326jv6GTLtSLx
 /FRtQc8FZMuEp7vmQS91L2WgmF63JmYp3bvzaqqX0O10GmJqOwevtQgetc2JjBruDlYp
 fkxzMsI0wULdNlyITUEcvbXs1nCX3uiwYNI7IFanjttVXvSXFRHvZw/tySiAaHcOFS8G
 8/rV8bedkZjh6haQg3wux4ocdqGJCLG1KshGuWfIRkzteRdeb5aFXGgzNhtFQQwm3XTF
 jB3oa4OUyen24yvlyXn9bDYw+TK2HNgwyaU32tPpkQCFsjkAqPmcxotF0Q8RQxkg92lf
 MToA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797466664; x=1798071464;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=l0/GlautAUJy3X/w4IBOr65+T+UWWq8jxtVwb3BemFc=;
 b=fS4Rt5onroVY3rtm1HiE18wfPsI/HN1zUzXe1YxZChR4nvEbDTiJ/wbSgF3AJ7XcJz
 Ha3ou2ySEOV7nLVw57cfONzbh/AlR+W5wOBJj0w3ceUm/5u0RQMWgdfU76zl/Ikk3JUE
 eGihE/+AepYTBEVhqP6LO3Ntb+GdoX8zRj/2vCYotPFgis6dwEWFNh84A5LBlDOhNX6h
 m9FZaedmzDBiGFt30g5+vQl74Jh+THt3SrV9wZQyZnOxFOtiRC5te9d0VcTMcFqn2aCe
 blHYfzELj1TtqFSgh/sEi0y/nuCFc44yXaBwvSK3KoxO11ewnq0G6zsTSS3T8CjUdSp7
 DKeg==
X-Forwarded-Encrypted: i=1;
 AL+hErHiBsG/r1nKse20cA+3YxbmWsgg16Bx1F9pNbq7zQ6qm2QHucLYKdaNvbNFc1tnGSjphVql222HTlA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uG2urk74SLAf95ztz0RCx36lxQt6ZlcRJEQEuIAjFox9fA1xEa/
 NrpvePBSufoxHRUN+mzF31Ve67OYgT/kaEWiic775dZPnSR0EEUt+NgMiGzpByKO
X-Gm-Gg: AZFdTZehFSOFfYUeycVoW8w2pJCbAXZ0jS3z3BmUDmHOhNbFzRtWQVsPPj+pHtQmC3M
 xd9jTawVURzdCfcBU7pZiLZ9cPwSxW/L2k10eXj6ctP3Pz12YKDnSE6DzTP8eBmVs0XqujVAGfZ
 LWHZUYf+NPcnXv6vCVnnLsRRYYZQBq8u2Jsm14BY/uYI7/5B5wq0YaDb1f9OpTmkmtWrA43Uizj
 DLJg4LYLx5aZusIGxJ0aIOubbKMaCO0E76OceCi37MGN/KIcUa84+nHd0S32kowpB/ve6D16cZa
 kzEQZTcw4m4ywIhT1sUneM/drqdBOCSYLwAqjTYYaircs2pRr525xwfzyT0aX26/ctFdmEL/hnb
 Niojq6//KzRq3TC66I2raFRd56yMMsZVpJKdJQQKxny4p6c2Ka+utVkubLHlKP2thx3Xulk9MyB
 OxOzFuBFYxcP86IXqMK4Q9MBqSYoyDnSlxHja11dfWXDOYe1rYNgcU3HgSWDtYcJrKgaMlfiVrN
 cipqu15Y9D2/kRTa5HHszN3mn7P7uXo5L0rsdzrflH3XwgGQRtNyL/sDFiAo5CaFKsdJgPy394U
 lk1LC3Z72tMiD0FnLV7k46Tnfd+y8fGBJfJmX3Acrk1ApQFx++L/LnqH51CaTJeVingDxaNke91
 G29+EphgODj5sJZPiPlYZyaPjQFyWHswcpIaBOT649Xc+Rw==
X-Received: by 2002:a05:600c:474a:b0:4bc:36c7:7882 with SMTP id
 5b1f17b1804b1-4bd9e0ce4a2mr2080675e9.21.1797466664097; 
 Wed, 16 Dec 2026 16:17:44 -0800 (PST)
Received: from debian.tailb81abf.ts.net
 ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5b89e530sm9327172f8f.10.2026.12.16.16.17.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 16:17:43 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Heiko Stuebner <heiko@sntech.de>,
 Oded Gabbay <ogabbay@kernel.org>, Joerg Roedel <joro@8bytes.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, Simon Xue <xxm@rock-chips.com>,
 Jiaxing Hu <gahing@gahingwoo.com>, Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v8 07/13] accel: rocket: Add RK3568 SoC support
Date: Thu, 17 Dec 2026 01:17:29 +0100
Message-Id: <20261217001735.3242899-8-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261217001735.3242899-1-midgy971@gmail.com>
References: <20261216095343.2504526-1-midgy971@gmail.com>
 <20261217001735.3242899-1-midgy971@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The RK3568 has a single core of the same NVDLA-derived NPU IP as the
RK3588, with a 32-bit AXI master.  Add rk3568_soc_data and its
compatible.

Unlike the RK3588, the RK3568 NPU's compute clock is a PVTPLL managed by
TF-A via SCMI; leave its rate to the device tree (assigned-clocks) and
later to devfreq with an OPP table, as on the other SoCs, instead of
changing it at probe time.  The NPU works correctly at the 200 MHz
assigned in the device tree, with the power domain doing the power-up
and NoC de-idle, so no driver-side clock kick is needed.

Powering on and de-idling the NPU NoC are left to the power domain
(genpd), which performs them when the IOMMU supplier is resumed, so the
driver does not poke the PMU directly.

Co-developed-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_drv.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index c2de13f6f..ac38dcde7 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -253,12 +253,18 @@ static void rocket_remove(struct platform_device *pdev)
 	}
 }
 
+static const struct rocket_soc_data rk3568_soc_data = {
+	.num_cores = 1,
+	.dma_bits = 32,
+};
+
 static const struct rocket_soc_data rk3588_soc_data = {
 	.num_cores = 3,
 	.dma_bits = 40,
 };
 
 static const struct of_device_id dt_match[] = {
+	{ .compatible = "rockchip,rk3568-rknn-core", .data = &rk3568_soc_data },
 	{ .compatible = "rockchip,rk3588-rknn-core", .data = &rk3588_soc_data },
 	{}
 };
-- 
2.39.5

