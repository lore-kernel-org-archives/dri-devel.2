Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3321E606A698
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 10:44:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q2HH1jSa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 419EE10FD7E;
	Tue, 15 Dec 2026 10:43:50 +0000 (UTC)
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com
 [209.85.221.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D712E10F645
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 10:43:43 +0000 (UTC)
Received: by mail-wr1-f51.google.com with SMTP id
 ffacd0b85a97d-48e47347279so429859f8f.1
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 02:43:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797331422; x=1797936222; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=NHb5M8pQ9pzJFP3bSGAwOSIrc1b2Z7SeWh4jgm4uuS8=;
 b=Q2HH1jSah1GtVzWZUBvAxX0I9sC2saz+DorQ5cNMzS1lBb63WhIyA7khOuaZQEHXQy
 TB09qF5uBysUFDcQPWC2eIOAZoNkyhfjVWSRywOlEUT65vzXZJMjlLS17J70mer8D/Ic
 xrYSiMUXZm59+TlyaaI/b0PYwwB+NqQ9PMHUasp5Q337fUg6iiMVJPFnJxcSreHxSZg+
 WBvdeG0P3oT66lIYH9PTvKOEOhBCbAMByGn/0pg46Jn30V4YPp5oEGcH/3AH4czMDupp
 jjKe8/Gz6mW8CfyE/f0O2t1S9DL9uBbme2Jk1SCK73hejmlt+54dCvEGLl3eQSQLALC5
 WP/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797331422; x=1797936222;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=NHb5M8pQ9pzJFP3bSGAwOSIrc1b2Z7SeWh4jgm4uuS8=;
 b=v2ROmnAMdolWpotNQEVO12Qx0h1MTb9gz+Wbjc4vu7eREQF8HesUudtqBf2v95MbOn
 +Tp/SxTqVMgYHpvSyaHCr1o6G1iT+HEwYrnK5jDUpuqxdGLlWWoX/1qZ35tMbR5Ku7hZ
 FQBAeZCi4X3vWSPjVqCE0oAcG16+8RVdXOsPnyAbJdgc2QbGwHmE1/GzieANnMZx3iHR
 nLxwmVBxAqcMlUQD9yZI8ybnTzCLPKaYOeO0SQuJziOUIxUlSL5PqGCBajTnxOUGSVXc
 ywpMJkHSVZEKsOENr+S+ikDjjmabgt0mt8XB/uK1JTyccr9abC3ecaakjc6rlWzqInEY
 EWvw==
X-Forwarded-Encrypted: i=1;
 AL+hErFa1gi1zM9mU0nupYXbt9CTHWXJUqlYGbkaZP0qY6diKuVSCHJtV0yqNZw3UxYy9ATQNRAhOJx/DQQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFM5DQt0If34E+4WhVXXiZsRYKZ1XRqoAyRCDbpJoqEKFu4n3GV
 NvV3iY06UxkN7ehpWozbUnBR9BgcL+nYagBYRpqVMZ7YNOhXyWa44lHCJUBgHeQm
X-Gm-Gg: AZFdTZcK/R5oOoLcgIpvr+DJVZx+Tk1SOar6WJ6aQatWmxkgwp+WeSPm4Kjo3JdJzh+
 3LaXzL5u+gvzAGR3jIVCnBbiq1R8nCIkEDDA5TDOcR327hWH436NFNeMRnWrduE8ZflmaFCSs+M
 AjO38JRn/+iiHkWcCj+at6iskeOoxqZ8W8CRfuSMHIxbg58Wgi4ctQl2gj6HY8R87ONDXKOMkvO
 4UkYjaWNCIEsS72iof3YOE1gFQR2/xuILFpyt3mTztcKT/kOOu1x+idJoywoWya/Da8bAglkz6p
 MyH7kmRoqa9BiYOpZV0OA6RgW0ESeYtuRjZyxRHcenGKJLiTB227ruDIKpS0K05OgM/wwtyxZK3
 HZvIH3F24KK1o1KnYC/HymHofuoS8u8+Smu0oyFrpiU/+D+vkYvVCwA7M14RKI+ZHdH3XWVJR/s
 RDaVasIGM87Xr3hjdGF/vRcQTxQ3yblVwSpltm565e5ZZVWa0RQgZxu7Dny5753ni6K9X8yf74+
 BA4b3qLZLqdzBtk0jjD8tqSkHTolJsZcQb3qRNJDcUiLSyXWPiuIr0WP1zzNnCd5RR9OaC5YADE
 RAdhfLukDxfBmxfOMTFmvYjG9FHwGryk6eu7v1QfLQYQd8K+nHcFWiUtGpD5I7a3T2r3pHFwpei
 Ay3mr/Az0Kw9Tj5xgF5rG
X-Received: by 2002:a05:6000:2386:b0:4e5:b38:b720 with SMTP id
 ffacd0b85a97d-4e55bcf25b3mr14032259f8f.54.1797331422217; 
 Tue, 15 Dec 2026 02:43:42 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e95e429b51sm2810436f8f.15.2026.12.15.02.43.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 02:43:41 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net, heiko@sntech.de, ogabbay@kernel.org,
 joro@8bytes.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 Midgy BALON <midgy971@gmail.com>, Jiaxing Hu <gahing@gahingwoo.com>
Subject: [PATCH 11/15] arm64: dts: rockchip: rk356x: Use the RK3568 IOMMU
 compatible for the NPU MMU
Date: Tue, 15 Dec 2026 11:43:28 +0100
Message-Id: <20261215104332.1959585-12-midgy971@gmail.com>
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

Originally-by: Jiaxing Hu <gahing@gahingwoo.com>
Co-developed-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk356x-base.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi b/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
index d10934c47..31e020ecf 100644
--- a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
@@ -600,7 +600,7 @@ rknn_core_0: npu@fde40000 {
 	};
 
 	rknn_mmu_0: iommu@fde4b000 {
-		compatible = "rockchip,iommu";
+		compatible = "rockchip,rk3568-iommu";
 		reg = <0x0 0xfde4b000 0x0 0x40>;
 		interrupts = <GIC_SPI 151 IRQ_TYPE_LEVEL_HIGH>;
 		clock-names = "aclk", "iface";
-- 
2.39.5

