Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 017B7606A6B7
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:12:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F9e2qq7k
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4E06410E715;
	Wed, 16 Dec 2026 08:12:02 +0000 (UTC)
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com
 [209.85.221.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BCF611124AB
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 08:11:52 +0000 (UTC)
Received: by mail-wr1-f49.google.com with SMTP id
 ffacd0b85a97d-48e09aa5264so1070548f8f.2
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 00:11:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797408711; x=1798013511; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Cds43oze4SwCK5e/PNaZWjSivYMyehB3Zo8i75HVqxk=;
 b=F9e2qq7kGVjZwFh46L8OAN5ctwiZbYhcZhDXZQ3lS/7418AVnivnE1j6Wli8cXuwfe
 9NvzqLrRMRaOOAGW9JvVZSReJsny/UWgjmDv3x0cUwb3UhvG82BYRQtOi1xxfcQCihR6
 yu9EdrvTy5u2SFWA9zOd3+IBrbhah5ZjyW9WYD8zClfxVIpuPE8k8WNKKCgqi8QIv9wp
 JYWs3BdNUmzFLQSptOI6wqiOHSexMYmOzS2s4F3dDlwIL23Y5QfjBPgz0oSaEm/bUfou
 YTtTpTbNY0pH9DlTZslBa5gXGQuXwakmn4xjTSEeRHGt6mUJ1+SeMWz7rTbOfb0UdDRV
 SMTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797408711; x=1798013511;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Cds43oze4SwCK5e/PNaZWjSivYMyehB3Zo8i75HVqxk=;
 b=VF0EbJyJ7sf+Zn5pgdO0CXNNKoFivDoTEUnaS6SXxmU+sjMmSQbY4oADPZOys1rwkp
 iHkN4tzekSYmaoSUOOBv5nOR4YlRARULJrZOAi7LJdmJRP3cdnomCB6RLrTN31mX/gmQ
 CoE/5+Ti4cwewXHKAOJ2lRyF8nutlxeSzRRckFSlkUZWKZ30DdzaAYnwcF/I/pk1inmu
 S8kgXmmkkmc3lJnBtHHkayjhe/KicAa+hobgzVN7hNlvqkVYNmyX25E0hKuVLBHj0quF
 7v8XChA6h44a9q/0D+vyhWOJ/NzyQpmdO2ROilWZsOFYqnHxqs+kCh+7qSScQEkPDo73
 I5xg==
X-Forwarded-Encrypted: i=1;
 AL+hErGiXJOp/cgYTFW6OPv6UZKQWy5NBrPT0dQDooVJhhwWAz+ryBrsqRbUqyJe2M8KT9E/XE1WaJRV71Y=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEZ20IzRFfjP0wjpun4Nk4OW6KxfRHEqbmYwgB9UH63eKxIZlm7
 SjtzOIy8chE1MN5M21u7DAcvMewo5eOszCWwJ3EfxdnEfKKwtpXxYLxU
X-Gm-Gg: AZFdTZcLbZNLTvcfYz7QYuwm8qRsEtCREplGDEhevIk1vtAn5vvpIE9sAnga5LcOzZx
 uOMgYZAJXIWejf3zdYZquMNpfIa6D9NLRqu7tzz+o2zRZ4yQmmTA+8x4RvffapQb6o+ARTPKMB5
 y/eT4VBwaYB1ZDguvpnf/vPX2bWdieaiImLofnXuZUYCd/ePzg7s+Cd1XK/wwmyFA0cO2o4Q/AJ
 YIbSCePs/yzIgQklsgRGIaxabDn2NZQx0uH9uCTTIjf7Fh8jhJu6OiIrSyRt22vTTOW4qUrAAD2
 HJaCQkQiQ/8uumR3h67pCG3ppoqUtyT/khQXrAUECq31b+TZs04UxDAQoVEPYQBX/+9rBdxXSSF
 GAf1ZGRgJ7UZOOpS0QKm2n3vkO4z0ycf7q6rBa4VuRZZqp19aC/kzRKW5OZr4tm0U9te/c2THtj
 22Z4kfKbawlf58/zvrxa7P4AhZpGmqLvSkwY2Nle2WXnzvXZej/CjOF0llKxnv6sRLbZybqupmB
 WaqwV2FAPxdlazG/z0qq5rzvT60ZnsIJz/wmry+bv2t+S/0STfZzcjYCc4q3QB3drx+43yZ1lMw
 D7OlxAVS2t5RXmaLXLqSH5dyXhFiVEOi0vUDTT+Rnqe/5WGPFlju6m3RhJCkoG+67GvvSTSP+At
 zgqbvt/PfeJxfmdAtO0EQ
X-Received: by 2002:a5d:5d81:0:b0:4dd:cb63:db6b with SMTP id
 ffacd0b85a97d-4ea7f94e40dmr2828026f8f.42.1797408711070; 
 Wed, 16 Dec 2026 00:11:51 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5be5c76csm3789773f8f.28.2026.12.16.00.11.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 00:11:50 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net, heiko@sntech.de, ogabbay@kernel.org,
 joro@8bytes.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 chaoyi.chen@rock-chips.com, xxm@rock-chips.com, gahing@gahingwoo.com,
 Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 07/13] accel: rocket: Add RK3568 SoC support
Date: Wed, 16 Dec 2026 09:11:37 +0100
Message-Id: <20261216081143.2332759-9-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261216081143.2332759-1-midgy971@gmail.com>
References: <20261216081143.2332759-1-midgy971@gmail.com>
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Midgy BALON <midgy971@gmail.com>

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

