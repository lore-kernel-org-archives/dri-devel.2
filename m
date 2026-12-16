Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7950606A320
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 09:54:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bnsD0mA0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DE0C8112682;
	Wed, 16 Dec 2026 09:53:57 +0000 (UTC)
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com
 [209.85.128.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5446B11268B
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 09:53:48 +0000 (UTC)
Received: by mail-wm1-f51.google.com with SMTP id
 5b1f17b1804b1-4a2000d5fb1so10441755e9.1
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 01:53:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797414827; x=1798019627; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=RIuAJ/+cPcP61QXBQugqsTpoeuq1o/DMsaIuopLfzGs=;
 b=bnsD0mA0CHs4Pgtu4SXRqrVl5LAY3Ry6sZT+/334MczL5zCjL6FWiPK14PAvWIPOKo
 ivVUO113ZY1IR55pBthftSpCXjskAGinrSs7NzlPdLJGkweWcOHSbpUZRH9pigrzFsat
 u52uHwLXlibz8Znz0yuy9BNRuh8JH5q44PeE/LTeRBIyqS+nV9XvQFnbVFnDTC9xdunV
 K/1T2zKWFKUbCgXhe/8ixOm/ucjYk+htx3B18Y6yUI0ttOoNiEDDEHyU5L4qAPrhoNup
 ap4fE5WLTZiL7RjniXb+BrG13RcCBEAZHwB4tDt2z3h18KNkJ/oEpKBQuiukFnosTKJH
 tgBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797414827; x=1798019627;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=RIuAJ/+cPcP61QXBQugqsTpoeuq1o/DMsaIuopLfzGs=;
 b=KKTpMH45UOVpoefpnwC531EATx6KiGp5iKYqFQe0oE/wP/SbnzwWTjyn98F6j3F7Fi
 f4+eASpHTT5G0j6wbB4VDg2l35H8/eKNGFI9CuMzjoLqVbaHRemtBkM0n9+g9oIQvQSd
 cTd05R3vHedOXBNRcke9vFv+Eokxnu6zG8rZyBs+Tu3Le1snqjk1x1jDf5wam6vgx9+I
 5HcofMjrjCf1TPm3i5+wI9j0cKPodO4n5VxLVOX5ZsiLcjN3HJiWVn/lFNOLrOsoNvmi
 RZG6Lu33tc/XgIiZoB8nl0xHmH7qUglYC6hGOKS2YS100boNnWQIy0yElfil2GWY2nCb
 EriQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHm79vZGfBFrZkLC4QhwrXKiBfbxhNUkALmqWqPwPgwSNspQDiT03Mg+sNxIS4fHbSedtY50GG1pC0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGv2r4CCR1JbSyEQH3UzTVOKvXYyBG2AhLC9w+f/6gNxpWRDzCK
 w4lyItMfw/W1rMja+LuJjMVXl0iGTTmCx59QTG8MGTtFIxO5dxEBZYd+
X-Gm-Gg: AZFdTZdx/piWzwWjC5DFt3k3zjGjxdqODn7chr939Wvl7fTXMtn11AnUnZM1WLGQXqp
 avf3qPzmJRqJcefErwzjrq704u4iHIFIKZZO7YkHqSWTqlUey/K//bijB2NySEGb83AyxL4iwIw
 jB4dSw26nyHEEcwUkuF10oIdQ5CW+/Bh7/hmME/jyivbGtU/Owksg9bI5mPAQiLJh9ifPul9GQv
 JpjzxnWXC8QLgY91+yiZHHPcCYBUJ26P9r6lyerL0w2jqWxYdC/v2hgnPzAkb8ffd6mtF6yJsc7
 8RutHjXoZ/IOrZHDfziG9/WB9CPsmnPlJCr3uqcs6mjq9CQmxF7+e4amtBLeYvcMRGpgH2zIhZ5
 7+HtqcDt7gZKIAux8r8yM6FlRp/w8fpKtk6x/iXM9INKtUQAEsPPhM5yArG54y4wFSA41J9tgha
 7oWA7Bgo4jtDtTxGshesD6osXR3uwrqqdvmJmMZNav3Gj0q37TPQbNnwumtLWJqKE42GVLZzgSZ
 ND9i5/0LgSVIDkFbSfvgVhtJZyQRw2QWP9jyyGq0M3JmriGHHu2O9KyFzK9lWVEfYFqj7Vx2qph
 BVt/yHVJdRgGMv6tM+e4A7ivAFLP7fcDtt4zc9MxE1xhZyFtxaQ6blqqhD9iSo3qbXpJas7Mnkh
 wULawudZDD7v7cqO16e6Buq8TWqAaL4ec7HSVVKdJi78=
X-Received: by 2002:a05:600c:83c3:b0:4bc:3a74:5cd7 with SMTP id
 5b1f17b1804b1-4bd936a9e18mr32536665e9.15.1797414826554; 
 Wed, 16 Dec 2026 01:53:46 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd93488252sm38005115e9.3.2026.12.16.01.53.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 01:53:46 -0800 (PST)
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
Subject: [PATCH 04/13] arm64: dts: rockchip: rk356x: Use the RK3568 IOMMU
 compatible for the NPU MMU
Date: Wed, 16 Dec 2026 10:53:34 +0100
Message-Id: <20261216095343.2504526-5-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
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

