Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 253D6606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 10:44:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VjK9ZgE3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 53AAF10F61D;
	Tue, 15 Dec 2026 10:44:13 +0000 (UTC)
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com
 [209.85.221.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8883E10E2BB
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 10:43:44 +0000 (UTC)
Received: by mail-wr1-f44.google.com with SMTP id
 ffacd0b85a97d-4ad6219f7d8so425559f8f.0
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 02:43:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797331423; x=1797936223; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CX+zzRmlJyDx/jGHfy67Zij5l8RFSJA4T0nG29e6K18=;
 b=VjK9ZgE39WD4qCU3A+zGA7q9pLFghtN5vEUf0A3oVE6+8XqEGhjGkCyf9tFW0eQihZ
 +DGZyHvYa2EOgPfeSZ37Wj7CUQeNfiwGGZHmYtpvilyKRnU7OvOswBZLDiHDu074uzlG
 7BGtoD0Ekejx/ClLLxd474Y4eDTVu0oMlxiIsZ8GyT7WlGG3vbbqDS46f20zk4QtcVgq
 EOU8rjKXkJygjhr2Fc5ncxeKvFMwHiJzlilDzEOjMDLw+QypgDQMom2WBJDyihnaMZP/
 FGx85SpnZ+HMYoJOVPzKwLFB3C/bOC5P0OjNvtwvlxkx2Y4w9RihrQNZq1yeYrDEbGdd
 xtdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797331423; x=1797936223;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=CX+zzRmlJyDx/jGHfy67Zij5l8RFSJA4T0nG29e6K18=;
 b=vChPkpq62rdEzLN5RqhLzhhebvFb+aRjyaHRWA0roOm1Sy2yrNW9yx0JCMo63diqLQ
 +y839No+xnX4oaOnKCp1Fx9W8oOCQNFi+RoflTP5v5Y3tsM/wot8BmxDLTFZBsm+0HcY
 MpY/31p1jX3R9a7DVa3qy2wv4XDmDqoYZ3JM/X6YNlmJ02Y4MCEn8ZvKCbJfbqAWEzBm
 oNz929wgpSlU3XpCR5skLls7lDXf0GPIJbKCF/9XhUAVO8s1pSMBa555wXYCqLPXJIO3
 DR0fyTLWkRp612k3SV+Aoz6ifIhvdSw2PImhzTvM3cLhXYVH2XM6A0j3XNNqmocbEbBF
 4kFw==
X-Forwarded-Encrypted: i=1;
 AL+hErFDcuO6TowcUOAgyO1/fI36uAz4VnEnYyH838tSf/X5b62iKSIpYpdL0QmmV5srD8UAnAz/nk6WgsQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGDkE4nCQoIv9AuOU7njH+aPbYbjOdqtb8Xr2ssh8omj735AYq1
 xfVmA3B1OJhy/eHC1yDHzsqUEO5AwDk3sNDlej6dz2dbiHA5KjtMUMIy
X-Gm-Gg: AZFdTZerxxggVlR5SVAv1vNEqcMdRxG5WlhxZObUiQeqhFSTAA84qUJCa3Bi9GtiJSR
 Iui2XAUYhPaRNO1mklFPGkhBMfDDviYgQn+ablEJwGazQZBebt6A7DR4rviVDKkTnk4N9mpZ5Zy
 4LuWQvWh7HzTEx+r5nn4h3lMDmqQB9IOFFB/yrYVr6RuYgvvTI9WYTTHJdxun5qjOGYU01rX9Fk
 rATaxL49u4YSvJ6xNPQ9qlkhZdf+L5L6l24ullM1LuTgBrXC3sLtppb4krlENeBHgIHi5x5/WMz
 dxzFCmWKyi1DY1vYALVVueVGjc5w7hcDZHmfKgmgGz8ZvqK9L17cQD3huy6ETdV1R/LVP0l1noM
 5ODC7Tvh702/6J4x/CP5J7nxOpmYD4glOLIHSdXJ83z14H6UabKhgW8dBw94UgwpvK2XW1c4iGH
 2wGKKSilRi3KWDoDL2eZCnb9cwDYoqQmqhZPKNtGY1VcbJ+3nouVEuH4ubYcUtMvMDDCMSPcJLK
 hSxu+NZgbdeKnCtx72GPEtD9SLSvS2skVxbaQ6dZ6pk8QAua/L5lnNVERF4jCdRvlDsGq4JM4Ti
 Zng+W1CKdckE3iAOgetIIR9BHRJ3FOoR3YaUg21BRjQIT73awbb12gyWdU7ba0e2eUZjb3rrsEu
 ieH/JfFopNeKGnbqn6vXt
X-Received: by 2002:adf:e001:0:20b0:4b3:e605:163c with SMTP id
 ffacd0b85a97d-4e55a30706fmr11716228f8f.42.1797331422916; 
 Tue, 15 Dec 2026 02:43:42 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e95e429b51sm2810436f8f.15.2026.12.15.02.43.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 02:43:42 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net, heiko@sntech.de, ogabbay@kernel.org,
 joro@8bytes.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 12/15] arm64: dts: rockchip: rk3568-rock-3b: power the NPU
 power domain
Date: Tue, 15 Dec 2026 11:43:29 +0100
Message-Id: <20261215104332.1959585-13-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215104332.1959585-1-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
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

The RK3568 NPU power domain needs its regulator attached so genpd can
power the domain up: without domain-supply, vdd_npu stays disabled and
every NPU register reads back 0. Also give the NPU SRAM the same rail.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts b/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
index fe5350f2f..95715a450 100644
--- a/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
@@ -860,9 +860,16 @@ &pd_npu {
 
 &rknn_core_0 {
 	npu-supply = <&vdd_npu>;
+	sram-supply = <&vdd_npu>;
 	status = "okay";
 };
 
+&power {
+	power-domain@RK3568_PD_NPU {
+		domain-supply = <&vdd_npu>;
+	};
+};
+
 &rknn_mmu_0 {
 	status = "okay";
 };
-- 
2.39.5

