Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69999606A33B
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:12:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rpo/Sfn8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ADB431124D9;
	Wed, 16 Dec 2026 08:12:22 +0000 (UTC)
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com
 [209.85.128.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2995D10F4FF
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 08:11:50 +0000 (UTC)
Received: by mail-wm1-f51.google.com with SMTP id
 5b1f17b1804b1-4bd92ae9808so4318195e9.0
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 00:11:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797408708; x=1798013508; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XqB+QnmWu+YkWcUxmFEAmgpmZQOGUuX0FQFaLKDWaEY=;
 b=rpo/Sfn8lUZFvrc3VVhrv+nNKTeHmQPCaJJgDi7XJLAu5Q6GV30DxU6K9YCeHZHSi4
 l39b1Bpz3BtctLyq2PV+bL2+5tucfBE/hcHdrcloWU8oEbk9O8Tj06/rRMB5EsK5szfG
 t4X0FuX106UjYSe+A4Q6NfqzoEb4TIc5lqvd1z46Pi1pYg5xyEbFPrtp+Mbz+xmjXKCE
 HZOtnngfnroC7Vd2yVdGzDSq/Qoy6E4U2tuQIRzc0JtW6INs8IfCLIU5h0cuJI8Qzhp1
 PRLuOAnTtCV+mwmdVS0g1fkiAmETgn8rcfQSz4dlZvvNuw/BahnP6WpSDEHb5oT4fzH3
 acZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797408708; x=1798013508;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=XqB+QnmWu+YkWcUxmFEAmgpmZQOGUuX0FQFaLKDWaEY=;
 b=thOlGs8s9ujopMuOMHtdtMYyzBa1gNGjfC1UL1tIyu9qjp8RBq0jDNQFU0PyD69zUf
 wd5TQ6OezKopi8Izq+vMMBx+jDKZSIBTF4XHis6rFUGCcP3gKhAa75+DeYNudFxMtI3b
 7X+51PsgGoMJOVMpwjPTIoErdtWvETI1Ef1ad4Dcpv2X8XrH2SSMuSX7waT1pkMKEhqj
 5PhmvI4nkGK8uPPmRcsD3KHcJQv5/+AC4zqzFrP6DNUSAfhckWvDeP6sbagG1WMqZEbP
 qciouqLFAzDGZXR1zhLLgZb98cg+KaiYprg3Zqt0BbwftM9sjIBZaOT/UaIE/fL9gfO5
 Ynxw==
X-Forwarded-Encrypted: i=1;
 AL+hErEBcoLEIKSfLW8QWNmW0sx7/lIaT7KOsnWosaykz3a/v7160dRJb+q98a/jUZLg8zu1Gv2aMY8T8N0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHhOK+6vXbEwuLv6KmmOPyx1Ho+F4E0l1XGR216F1/CCzxLd0QR
 Hlwddraaf6PcmL41HUCZjxZzqfFryuhRZl7JY0VSoDNd2l5LK04rKfU0
X-Gm-Gg: AZFdTZcNUaxUlr7DJsZOwDuHvWm9JdQxWc1LG3+T0gQwyRoE7tyTBsPknDtMHoOSF5r
 aLojR6VhqYVypgcQNziVuhzrf73+Z5d8GCdREARgH2gAoCj2QR3OtyXLwm9+HKZ1YBnnRqzKRAs
 ZnxbPDkYpdWGhZUNjYBBVDJQQwi1DNdUqx+GSL0FIkjQLnj3PxRBD/RtphtZnTItcuAdRlczUfz
 5nWVqZ6VhzEmrOGmRDaFw0bPFu749J7mKUXc/cI1+vWsQCzIbR1japMuVhgTom2I/83Tl0II6Er
 ra7zn7jL+lAFj9crCYyWB2Lo02tsFKxSWgRVP2Lql2L2GMMt8IJvHVDP5x8Df3AzdMtOGOi1XUy
 AECOqYOq+oXSw0bnwF4AXW2UWrSXFBJL10E3R5zOYAROI1BpQTyzY/7BktbWsW4h9nTFVKLZFW9
 IPMV1vjvKiwIE5VdDJ22UZcqW9zkWXa75Gyb80CthFo8WhEMqOhTaiN7oCvQTKw/Cr7pBiWKrjS
 tETpDoqrR5oU+i5N8uXprbngJY3iXQW17KeDMxWwOiq+VArNc1BzkAyaDTZ+EJcXw/Tzn1TpCIv
 MGnX5jNKvAeHDL9bYlClZ6rvn4iGBiLsHyWTz3awTebl+4k4/9moKiooTuBuoYqy64DJz9QcanP
 T9TKT2fMFmkPI7Pieg6M4
X-Received: by 2002:a05:600c:4ece:b0:4bd:8168:edb5 with SMTP id
 5b1f17b1804b1-4bd92c72b01mr35647245e9.2.1797408708521; 
 Wed, 16 Dec 2026 00:11:48 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5be5c76csm3789773f8f.28.2026.12.16.00.11.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 00:11:48 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net, heiko@sntech.de, ogabbay@kernel.org,
 joro@8bytes.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 chaoyi.chen@rock-chips.com, xxm@rock-chips.com, gahing@gahingwoo.com,
 Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 04/13] arm64: dts: rockchip: rk356x: Use the RK3568 IOMMU
 compatible for the NPU MMU
Date: Wed, 16 Dec 2026 09:11:34 +0100
Message-Id: <20261216081143.2332759-6-midgy971@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Midgy BALON <midgy971@gmail.com>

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
index c366f9cd1..9d618b91c 100644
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

