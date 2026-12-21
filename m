Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 604BF606A333
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:57:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uiM4Lagf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4951010F58D;
	Mon, 21 Dec 2026 11:57:23 +0000 (UTC)
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com
 [209.85.128.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A1C7E10F586
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 11:57:07 +0000 (UTC)
Received: by mail-wm1-f47.google.com with SMTP id
 5b1f17b1804b1-4bd85564de9so32940335e9.2
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 03:57:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797854226; x=1798459026; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=l0/GlautAUJy3X/w4IBOr65+T+UWWq8jxtVwb3BemFc=;
 b=uiM4LagfJ9mFefhGc57bUbAqMrXFo0/6srhgyyOPqbJwQl8DmhzCOBjmS1QZWiv1qM
 3xUMJ8DEmrnJfyJKoCFVz5TeGXy1u3EYYSHlGoWYnOGvSIHTWPUh6RZEZugjRPYJ2S4q
 HV9nFP+xfND6WeFdkauoL1PPfv/hBS6Fvz/S5uEIH7eLRt2TG/G3AsZ/pixrA2gIy7e6
 jhsQrX9UdHz85c8p/d0Zl4WV5HxaGrn83wgAQAbYYOxWItwuXQSsMBJ/DqBaR7KOu0Ds
 6C4QSdCXr+lL5m5L0EvqtVZPopBvlPuR18wH5006iR0SsY4EHkPTzVoWwhG5bZKqPhK2
 fq1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797854226; x=1798459026;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=l0/GlautAUJy3X/w4IBOr65+T+UWWq8jxtVwb3BemFc=;
 b=Qd+EuD2V8A+SJT9ObzpYLdVfYbCn8RBYChM/sfFdsre4xvc6Ggx5Lb5xSCl5tFwXbQ
 BQQL5+g+okwcddZkn/SLhx2xuGSir6Nx17XtzWoaPEim4nubnYjkJd06QWg9eg9tlVHf
 InBeb21uDDoBcv2jfku/tt2P/6gLR6mC66alPuSyFmCvp+5zIaGH0wUNVGIN6TfcXb89
 PyjdBUuHA5uAFo9rDz5bTbH7EpFZGhDPOou/7K9ldrpGsdL9g1LmUo+wfYlSdSUoWKEZ
 1Dbxcf1nqWaf7vrJkp77Y4JCSEKEiCuge81aHAPivJcaKm5BowyLQklshUVIAk79XlyZ
 DDpw==
X-Forwarded-Encrypted: i=1;
 AL+hErEOucyjbIIszm7xgu0VLr8as/28vIdyhwN0FMGw5YTOljVR72zahJ7Fnte9k11w5+sQc+gsrfTvnI4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE1rhngBRhBYWAQ0EA6dZMEQP97RLdu7o8mSEhgh2OQQcsXx//p
 gotZxv1fzmGuvdPXl9p77hWAkfCdBgUfA8AZRalfGW0HA9lRUTWO0x6hJyEGDVHn
X-Gm-Gg: AZFdTZcjfE4ORHgrQp/UwG3RmWx14F75ZkXK2LyHmgIDRJUIs+npb/KBkx1rjYwcnkf
 gSuwRwK+DiY/OIyFkA1OBF/B57lzkZirw5UaiwsChYCpEq8+rhkVQLb0eLXU62qW5Y0Pg+GJaYr
 UkksCpsgHufQNNBvhkg/CBXjLHlIC0hkj1xIEJ0cczmBisdIAMQENxQRXfa9LGhurpw9IlPKCNj
 i1QIVzndcS+LGjF3rvLzuWLaAlWdG6r+eFzbrJ6sOokZt/aO28qggG6n1UFZsuR+VXaegvcjnTK
 kz7GQjF4UcOLYM2MRymbHwC0WOUwaB6nr9hZIChHfiPav3reFvXUu/y7rEP8WBwI/RNGmfOdgro
 rl7LBGKgkkzYIXQyllIJike73abiQs9d6PFSwt1xMW1elICBoKyZNO/tpi9Ud9K22xsEcFmJXCf
 DIFBgj49UoAC7a59K5P0QA/xx5VqpEvaRBkB2V8cQZK2OyhxodErkGVLLd8pQz67293yjHZcGnx
 DBHzHBMvgGdj7Cqnyi3buvqeTdsHA9HNh3BKNXSUNSSRUF2DRBjv0NMGZC938EQ5XiMGRPQjUPZ
 /MBAwGeE7Zxc1raqj3aoFCdiZE8cz08c7BUeDEH5E4Bmv7gSJXZIbkmIl00xX2MYpZKWXOP9EQo
 BZsey5c67/pTyOTbFhxYA
X-Received: by 2002:a05:600c:1d2a:b0:4bd:972f:d350 with SMTP id
 5b1f17b1804b1-4bdb253d906mr121073775e9.8.1797854225833; 
 Mon, 21 Dec 2026 03:57:05 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb101cc59sm181775315e9.4.2026.12.21.03.57.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 03:57:05 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Heiko Stuebner <heiko@sntech.de>,
 Oded Gabbay <ogabbay@kernel.org>, Joerg Roedel <joro@8bytes.org>,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, Simon Xue <xxm@rock-chips.com>,
 Jiaxing Hu <gahing@gahingwoo.com>, Sidong Yang <sidong.yang@furiosa.ai>,
 Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v11 03/09] accel: rocket: Add RK3568 SoC support
Date: Mon, 21 Dec 2026 12:56:56 +0100
Message-Id: <20261221115702.99742-4-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221115702.99742-1-midgy971@gmail.com>
References: <20261221115702.99742-1-midgy971@gmail.com>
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

