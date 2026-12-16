Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BDF760A260D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:12:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zx0u7Amo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7D0321124C7;
	Wed, 16 Dec 2026 08:12:04 +0000 (UTC)
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com
 [209.85.221.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 91C2310E715
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 08:11:49 +0000 (UTC)
Received: by mail-wr1-f41.google.com with SMTP id
 ffacd0b85a97d-4b52fcb410dso1289959f8f.1
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 00:11:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797408708; x=1798013508; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hoCZECPIuMrtVwu04y9xmWUBJzcSTOeZSnesgqWH+30=;
 b=zx0u7AmoA2+0zPXBQOVo+4RGT756FyFlMwpYCW/Zv/jRGXuyP5A//gD4XsHm1r9TzI
 UlXL7fUlwaVMmXqlJOWJHHi6vjwm4WHrU9jIvt+EH2fdpQC+8r7DF+qWWWlTVEUcPXht
 oHKjZymoiDL7vdDGHCn5hu0fLG8UArbiTQRGq67NSXOkKtBZ+8tsLFUf4wWbj0vyKy6/
 GP2ZubckWuNWqNNikt+48cNKTXi2x8qNY2mr/YhBFY2QRB7npsKgmzRZyGTDKt3erwF3
 tE8BT1g2pSYHUeD4ebE3qz/jJhhLhhVISMsdcuc9tsmQA8S0OxmPl/AnGWD7VEuT8C3J
 gOVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797408708; x=1798013508;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=hoCZECPIuMrtVwu04y9xmWUBJzcSTOeZSnesgqWH+30=;
 b=Vup1b/YMDBTGluddXQHDljqMS3yxoUOEOIZogkB3oYY+cwPB0VB/7CI+F7Louma39r
 jau9oXlBfTJBFUnsnzNKh4uOPkavhZyyaTmxuLwd8IYRU2nAJevrZ6dr3aRijgykBYBg
 Sp4ZBZQ+kXBlI6eTKudAdDI9Z+0unmzYTIpp+G8FQJzZG/QGBLupbYQ8BkrU0Moi2pD+
 6tJbzXHdSSIdHjvQad4+CK6XU1ONPgxZyUTHt/0DSPVU++oa0he2oLkVcPdpkrWATgPA
 81ZCDqCCBuGTGM7KWkC2gUQ2l0AuopPNuQIxzS6rwOZEe/jFeHP7ENJf4cFXmEdmlZ6K
 hoYA==
X-Forwarded-Encrypted: i=1;
 AL+hErGvG4+a5qURrfuxvhOcbOyqf+iMl1UoTs3hIldZXgUOTjHJxzYcYHc4ieOzsBeItmXZv8872zE/Iwk=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGpCYPYLf82CqiUEkNgM6lI6ilBcCpGIhykO3odwujpIGdoGPux
 rW4tY+Z6qn4myqQLGOjkZ67H4Uhu5+4lXcar+/2AbHSQ48f96W+YvFOlwMp3mk+y
X-Gm-Gg: AZFdTZfhmKRkShiBwKPZBoaoyiw1rT8JWAOpcoQZBom9sud4zvVICxWgkqvD2zyF9sE
 w14pxblWHb93j2FsSbHC9VZXM48bLBmeTLXbN+DnxtUKDY7KwcEJ6mmP5LuhrG083hMewp2c/8a
 U9BHHnTldLMOpqZRUHlAhHvMvdQAVflXMtvaHnIeXFNy0kfMmyXtxKCm5E3GJs4yHCNbLu5hBgs
 p9us0p2CL4MH/4vlWF+7sKoEu6KfayxTUqSSGaoyPny9MYhSFXnRFOkoNMoNhjoDMNE500XMHJy
 ZQlb8SyJ8hzhqreibW8yLIumwn+PXUyoqRJDdL5GBNC0++Ry/Ju0mr0C9cmkrbH8rIfcMSwZg6J
 s0UPpVvdqj809u3C772fbvs0JavVqOiKZFENFa2CSJqxp/3AeLDkZMMYAxV6v6oIUzHCpU9ycnk
 CeIwU+594bN3s6v2jpBdniDD5u8rmRZItPc2nlFsAK9P9UNjqnrGfBfO7QnDzq0vCkLd16dRoHQ
 2FVcE7VkL3aQnDf+UpBl5Ap4p6f+ZP28KZfM8InQr2Rx+e5cYYh3z7CI7ywPf8tDgGZe+HotBfd
 wG5c5RdwKpvUIftujmoqZ71kvDZ5tF5qBpTDB7ctvbStnI3Vhot2HXpuvA5QXmd46rNjtMjQ6eX
 CALzt+2jQgeC8eIGzY4hA
X-Received: by 2002:a05:6000:2310:b0:4e1:419c:c1c0 with SMTP id
 ffacd0b85a97d-4ea83b8465dmr2479194f8f.22.1797408707819; 
 Wed, 16 Dec 2026 00:11:47 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5be5c76csm3789773f8f.28.2026.12.16.00.11.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 00:11:47 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net, heiko@sntech.de, ogabbay@kernel.org,
 joro@8bytes.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 chaoyi.chen@rock-chips.com, xxm@rock-chips.com, gahing@gahingwoo.com,
 Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 03/13] arm64: dts: rockchip: rk3568-rock-3b: Enable the NPU
Date: Wed, 16 Dec 2026 09:11:33 +0100
Message-Id: <20261216081143.2332759-5-midgy971@gmail.com>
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

Enable the NPU and its IOMMU on ROCK 3B and wire vdd_npu as the NPU
power domain's domain-supply, so genpd brings the rail up and down with
the domain (the domain is marked need_regulator). The PVTPLL compute
clock is brought up later by the device tree's assigned-clocks.

vdd_npu is also marked regulator-boot-on and its minimum raised from
500 mV to 825 mV, the NPU's operating floor: the bootloader can
leave the rail at the 500 mV default, and PD_NPU must be able to power
the domain up from that state. regulator-enable-ramp-delay is set to
match regulator-ramp-delay now that the domain power-cycles the rail
dynamically.

The RK3568 NPU has no dedicated SRAM rail, so no sram-supply is added.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 .../arm64/boot/dts/rockchip/rk3568-rock-3b.dts | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts b/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
index b9f09087b..281d2c08d 100644
--- a/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
@@ -383,10 +383,12 @@ regulator-state-mem {
 
 			vdd_npu: DCDC_REG4 {
 				regulator-name = "vdd_npu";
+				regulator-boot-on;
 				regulator-initial-mode = <0x2>;
-				regulator-min-microvolt = <500000>;
+				regulator-min-microvolt = <825000>;
 				regulator-max-microvolt = <1350000>;
 				regulator-ramp-delay = <6001>;
+				regulator-enable-ramp-delay = <6001>;
 
 				regulator-state-mem {
 					regulator-off-in-suspend;
@@ -852,3 +854,17 @@ vp0_out_hdmi: endpoint@ROCKCHIP_VOP2_EP_HDMI0 {
 		remote-endpoint = <&hdmi_in_vp0>;
 	};
 };
+
+&pd_npu {
+	domain-supply = <&vdd_npu>;
+};
+
+&rknn_core_0 {
+	npu-supply = <&vdd_npu>;
+	status = "okay";
+};
+
+&rknn_mmu_0 {
+	status = "okay";
+};
+
-- 
2.39.5

