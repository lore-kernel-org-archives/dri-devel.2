Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53F61606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 23:13:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0HrPn9yA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0FAEF10ED5C;
	Sun, 20 Dec 2026 23:13:28 +0000 (UTC)
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com
 [209.85.221.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5912210E087
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 23:13:17 +0000 (UTC)
Received: by mail-wr1-f53.google.com with SMTP id
 ffacd0b85a97d-4eeeb4fbd5aso765037f8f.0
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 15:13:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797808396; x=1798413196; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=l0/GlautAUJy3X/w4IBOr65+T+UWWq8jxtVwb3BemFc=;
 b=0HrPn9yADkC/KixDzN8qf402t4aXQXtzS6T2nTYGrWSJy/tRwZDLdqFZq2QflRjqDq
 laRmyqF6UYYY4M3Ka9KvPCcImwPy2EJ7fzgR4TB9GgWRGuwdjJ5IEw01nV97gB0SzazU
 PydupK8nX3fsny2VQrHJiHOMb3IelNuY060S6JS8Y3IC4a3fEeZD+nHfjrZ2HsqS+GHl
 98o+/lDHwYgJ0MgsiFraspOXtJ+D+Z9Q/kZjxdOpDdm/KiGtWqwsd/tW2ZlPFM6g4CFz
 PEH87rCGQzsWcVq5KHFrLlR5qjZeSgVG3fm5XkTxT70rNh0hYYcDpGd0MOLB+2abv6O4
 KpIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797808396; x=1798413196;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=l0/GlautAUJy3X/w4IBOr65+T+UWWq8jxtVwb3BemFc=;
 b=Y4LHSQJKYrnYVQnkoJBO0AO2dVnXK0nhUelk0p/a0HgbkbzEXjFEei2pmDyTG8MraV
 Qk4yVf9cJK67XKmH51AMM4qpHVbJTZ9G6Ymkdd68HnfZGPoBu4S+3l6Gh6UPpmG5sZsP
 65XdI1DP+TizVg278ZdMFQUjE/GA568Kx/R6JKnMp7SDDzgwoNrRASWBpUwS3XWIVcbv
 KtI9h98BeXKaDlDOPUcj47WJNJKS8UudVHEhErKyL9TPwzqVie8/eYkCczBWC4VE+r9c
 B183IVKT12I3SCRZM0ds4fus7EKTb/EC6Ky8M1Ol/DKAQNgUX+9QGXE4csMd6UUySzZj
 kH5w==
X-Forwarded-Encrypted: i=1;
 AL+hErEf6Ylp7Hi+EBk772f+E820805x5T7a7xWLdXEy1WFIO/Ve+L3/5jSBtju2d4+yvxOzPCw6F0eknS8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHp/yRhwG/N2FjV/0R6aAVjjqJ0l5gSGAsG3bD5lV5VzM3pqKeU
 MNvJyxhQ60YGng02Eg0h8d9bvrnoXHopjmJ3qZnExMDbms+hW4MzjxCWX8j/SjK0
X-Gm-Gg: AZFdTZdyZK8y9Vtlh5lJbKOBd2GDkSGGD7nOEMJKQbRTouK8xX2m/rQixx+PAOJCrFH
 vyEt8cwGHp6/sTb92V0Ij7MLT7v5713NcJgD0XS/Cgmnkt1s4XyC4dhtnrB3rba18oV5Qaw7DZn
 OQ6tivaD8XBsayU9t7Gy0XzoYMaAQjpEsSe7ohdFY82Veij5R02gcUG0kExEFhHp+Qh20xYM9sV
 OuUek+HDHJx/vb/41BsCzoKu12ZNOYF26P0qWoJdWGmeBtL4R874Z6oDBG52cgcJzs/ck322Z0J
 kTpUpK7fE9M+7iH8NmoC6sMYkGjJzdLhTRVRKtDSZhuBZDR3zx0h04GiHfQOrK7Z5VUbWAn9rex
 tNE5br3OAfF0blciMKsDkALV9w47uxphzN2AA91TuCBrZYot8Vr61xotCvOAJ8E8COOsxQX9Ywy
 wyyoPBhJpv3gf292YxIBlNnwXVJYrzkN0qRZnzTkB0BsQ8IbHjV3ecctFZgdkml9XVhPPc/8NDt
 DtYAQ1MnkXTM9qiVKY8TOYNlRskpe0uS+57rxZOGwedX2RMazdq2eoV8GGL7EbVmh0ti24GdxAn
 Sr1MAYwl4QGDlH3H1WcIkhUduwjnOV37YEZL3yR2eDZTAMQFiISkbIu9898NP9Veur7G0DKy7X2
 4PW4RafBkZkm2fSpn0ntWAH3w
X-Received: by 2002:a05:600c:198f:b0:4bb:a602:6c8b with SMTP id
 5b1f17b1804b1-4bdb253c88fmr97275555e9.14.1797808395658; 
 Sun, 20 Dec 2026 15:13:15 -0800 (PST)
Received: from debian.tailb81abf.ts.net
 ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee238c2f9sm13629084f8f.57.2026.12.20.15.13.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 15:13:15 -0800 (PST)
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
Subject: [PATCH v9 07/13] accel: rocket: Add RK3568 SoC support
Date: Mon, 21 Dec 2026 00:13:02 +0100
Message-Id: <20261220231308.40951-8-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261220231308.40951-1-midgy971@gmail.com>
References: <20261217001735.3242899-1-midgy971@gmail.com>
 <20261220231308.40951-1-midgy971@gmail.com>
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

