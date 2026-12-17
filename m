Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97952606A681
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 00:18:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m01m6oDq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7EDB9112BB0;
	Thu, 17 Dec 2026 00:18:00 +0000 (UTC)
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com
 [209.85.221.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A0C8510EE2A
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 00:17:42 +0000 (UTC)
Received: by mail-wr1-f53.google.com with SMTP id
 ffacd0b85a97d-490d59c3edaso78532f8f.1
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 16:17:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797466661; x=1798071461; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=u4t+v31KSNytoOXPX35SSXJPtAFVP927f8DV2m6PYRw=;
 b=m01m6oDqLHX9+7T2Y6uenzRmIQgRl8TE+KFTTKi0N8n6XRzFcBNFAM6sXb2zJgGqSK
 xh95IpTPu1x8i72iAuK4yQf6cmMwgFLJk3ehS1ngE/fKAW96E/YVJ5YytFSHygnvboGx
 Ol+MpEaJtSWbOBoanLYQ9ZV2jXtKH0BTpITmqFm2vMDQQsk7IZXoMJr4yvzP1QrXpR1Y
 BPO8PWg37c3GWFqLbayFcvX8wKAji15RKQBKcVK2QUePV7uyXt1w+ws2oaQMKdfvNh3i
 V3fod7nR+/R4b5ZfiMp2+hB+jN9GH7p1mkyiaMrmSyJTKRGW4mN/i5gFY8jUyirB/g9e
 bjFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797466661; x=1798071461;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=u4t+v31KSNytoOXPX35SSXJPtAFVP927f8DV2m6PYRw=;
 b=M9VCWbRIBnJ0Queki0uU+XGstd4l4K1b07eUqYM1viOUYUb0q4DIQXahyTcjAMZlaD
 +PMDnvUMqVXRhrqA9yNCGXBvgHmQPwljSDyaRioIpxqgKpagFEBL2dtCNFyGb4R462q4
 SJE4D39YWgzge+lR5QI3rjgqLl6DuSvRF/g8LGy798PUdJkEX35cyKwxZKZk55yTGPMt
 +fZYIOr/Bnm0cmpbj3ZaeOg8RW+RSKWGvwfVe6IfKyfvN5MY0B8ibgC/Oju0usiEJ5cL
 NdoURH4clqTc8jl2CJ477g8Vvy79SP/5Bk1dkT9rbsMgV7P0Mdxa+/Qpyno7+CwHj7Nj
 wn+g==
X-Forwarded-Encrypted: i=1;
 AL+hErEJYlabXWNSI+T9GqXIotYQuJ35HGKb/C+pO8xZDU8obAh3InqGMtIqbtpCX5yQwqFiqWHbQ/XFH5o=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH19JL2E84fbRosY+RarPVSSQhmAx3ByKswJ8UldxCcQKawnF+J
 vWQzmGHZ8CuRR1Z3jqo4UInXtIcTDgQ1PFNyn+2iSxUiJQqE9j6g27Cv
X-Gm-Gg: AZFdTZfdtxL9xh9lj9y19qBVVbDuI5XBbad1YLelSslojrPYb/w53j7sSJhY5Lu9P7J
 rsddlFNHuMcdHUcLGeBvQJztjsYecMdFLbAwU1auwGW6HXOTcHZ/WW71A4VzuccAp13o54u+Kc8
 vAIBpDSJDmrBEQ8rTuNxTRtIJnMnYkMtFf+bUA5WgmtE/dZuPh8O6pIcRu4ZIiIsD2TbVOGsroC
 ZAL3knBtr2pb8QDkkX+9PKpzMW4aRK8rCeDRSfDwduaW6pebMAtKvBpiwc3GXgaOTnsUKNejG5E
 MztQbSOREjJYMT6Oyqrplp6lbtX6Qei0fGhfoYo3unVWsEvz7dGa+UzAD0jXzTSgRHbaq3bsgwy
 0Rc/7vs80V4LrRVG8nidbG4h8mURRRKXrPEY3nkbal5blWPWfiZs9tfhlTTyv7R683DDZU5KE5i
 Hi3bGxBui4IXmmZBpepWIHUxc4vQAXfXRhQ4tm5G7ZhHmdQoclH6+jfz+ELfleCQcIv8TLPnzcg
 pUkVSKuKOpZOgjq8ZHv6p5mdZTmKbeGSBH5Lwj5oojxviWykFGu5wG1OmwTW+S/p61wRbWOW80U
 seWIPbtEU0LiUPvhB+Bedlh83PPwo4Po4pv08MlZ7exD6FV6TYjs5lkQA2CDHGUElUvOp9xlyrP
 uLuRoZgyPHnFOdSKWVkbEnYcd
X-Received: by 2002:a05:6000:4a1a:b0:4e3:212b:2031 with SMTP id
 ffacd0b85a97d-4eb83cae112mr3832822f8f.10.1797466660991; 
 Wed, 16 Dec 2026 16:17:40 -0800 (PST)
Received: from debian.tailb81abf.ts.net
 ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5b89e530sm9327172f8f.10.2026.12.16.16.17.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 16:17:40 -0800 (PST)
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
Subject: [PATCH v8 04/13] arm64: dts: rockchip: rk356x: Use the RK3568 IOMMU
 compatible for the NPU MMU
Date: Thu, 17 Dec 2026 01:17:26 +0100
Message-Id: <20261217001735.3242899-5-midgy971@gmail.com>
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

The NPU's MMU is the same v2 IOMMU as the other RK356x MMUs, which all
use "rockchip,rk3568-iommu". With the generic "rockchip,iommu" it binds
the v1 ops and their 32-bit DMA mask, so on a board with more than
4 GiB a page above 4 GiB is mapped at the wrong address.

Co-developed-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk356x-base.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi b/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
index 99d297167..289f02aa8 100644
--- a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
@@ -601,7 +601,7 @@ rknn_core_0: npu@fde40000 {
 	};
 
 	rknn_mmu_0: iommu@fde4b000 {
-		compatible = "rockchip,iommu";
+		compatible = "rockchip,rk3568-iommu";
 		reg = <0x0 0xfde4b000 0x0 0x40>;
 		interrupts = <GIC_SPI 151 IRQ_TYPE_LEVEL_HIGH>;
 		clock-names = "aclk", "iface";
-- 
2.39.5

