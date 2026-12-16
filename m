Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F636606A324
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 09:54:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UmMDmAPW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9D12E11268F;
	Wed, 16 Dec 2026 09:53:56 +0000 (UTC)
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com
 [209.85.128.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CA3A110E359
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 09:53:47 +0000 (UTC)
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4bbcb9bccf6so17683975e9.1
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 01:53:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797414826; x=1798019626; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=jUBtOc4V+KlY6oryoAA4SRB4u7N/rpnb+2azAILqlzU=;
 b=UmMDmAPWRJ5DGCerLq+weOTHB29ty44X/721dwb01jkiJiOvRknLaWApjqN3zF8YzN
 sbxqRUxE9/Nzh/soKefvThthKMW/SdrofctZ6Z6/YRT+fEe2ZaPFxmWfhRX0eRGhnNb3
 I4fAT2TF+xWQy6OoW6KVDZ8ROOMTqwFpVebEnZii0ovb5oisWPm0mpW3SE4LLMLAuAsy
 xL74PRMkmM8T0G2OrpvYmJ4/ezmavHXvVVe9jy1YXI7DJvuuSb0e4PlJfc0b0Ul9dHfg
 /4p3g7EBuE1LtdGpS8auIS2MCmNNN/LOoA9PpRtP5Jzf3EX2FvS3BKKbdiCarPSDExC3
 stUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797414826; x=1798019626;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jUBtOc4V+KlY6oryoAA4SRB4u7N/rpnb+2azAILqlzU=;
 b=yzDaEv+bJzScct7vQx1PlCE7jWOAATnFs0o6pA3OKA/BjwUMilz0p36xDmc0RPVUOR
 9/XYXwK9N0ECEufkyw91Wb3Q4kRnWF2MOkgo0Cl3yNP5TcIGxK5xLfsh9Z9oLx+U86t9
 tQa4R9V1ngam62nINCNBamzF3HJPaaSazCdFbb708gpwxvHOhwOjW1qrNQoDFNJkCdaP
 Lqjsq/tRE2qKF5SH/XHyqhjCLRBcDvpQ2Ig46ULdFOwuLdwNdLyfpa0j6UVc4ACW+SKF
 YxqzGNAL353034/3obsIfdbVCkWvkw5R5PyeaDST3pmNBaTjvgqbIta7z664D1VQG6J+
 IqaQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHyxiY5Fv1aqdQ+c1QtztQpfu5nZ4F4dPop13HtGCb/fhHXTIiaKlGuwwdhUxUQS81/utrYYLi9a5Q=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uECKFu07WJzNXQGF2wp643sCJXAGcgONTwKG1ij6/9PxJEP4TUH
 DtL36bjAO5/mgAkTz8zHGp+a2EF2/GcGoJnbsOR4BWTjRhyqvVYWp81b
X-Gm-Gg: AZFdTZfWoX7X8MtjwcRzvBVUSdq8iYSHFpe8CiiddJOtKzNmxRewYav8ngSv8JEaaQE
 in117ZHPrwc7dtZob4nu54CiGxstf2h/8uN1dst99n3tr6UAggTxnywesh0vMIbFTTw1aAF2DxT
 Puy162yfs5Cnente8U7BN+TtZhdCqBc2KIK/IIX3bekK7TQhH03KeoVnZbjimMQyhpr+ppiFY2B
 fmIwykILVTuVbhOPuALa/JoqlgORvu0ZvpBqbqj2CJgu0c1Gadf0XZnLk3Qgn7yd+IY1XbR0qan
 hU/qZsf+e15Q/r5v8sxE/l4zqT7xuDSry5rrXS+tF5BJu1qzitfMb7K2JI7yuTkFgA6T1sObXF5
 lLC1n1iYlGsHVDSlaM5hy7aSxtsn4e7Uc7+Pvh5QBerkNmwOHWTiPBRO9e8OgTJ79FvKbucgcQQ
 /UmrGLRtPhqCGPp2PXc9atRyONaOb02YHLb7OEpVF8XKXzzjdHUU6oT2dDZtExk3+V4L2A4mTHn
 DPG4xELaztfFWAel403aeuQcIIB4hwB4yQv4wcf6uSUkZ5l9+Uavb8hCYGnkbfYQkXl4v0Qf1Vv
 hRoh6vE5e7A56fMasC1YMXoRmeDsBlg4LnoYPHataLVdOqYwbie+NaePYmEVQhhyqfoJcEwJk1d
 1qPrD59DMEaww2Wqe13px
X-Received: by 2002:a05:600c:4fc1:b0:4bd:8327:c400 with SMTP id
 5b1f17b1804b1-4bd93a12160mr28717065e9.9.1797414825956; 
 Wed, 16 Dec 2026 01:53:45 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd93488252sm38005115e9.3.2026.12.16.01.53.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 01:53:45 -0800 (PST)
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
Subject: [PATCH 03/13] arm64: dts: rockchip: rk3568-rock-3b: Enable the NPU
Date: Wed, 16 Dec 2026 10:53:33 +0100
Message-Id: <20261216095343.2504526-4-midgy971@gmail.com>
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

Enable the NPU and its IOMMU on ROCK 3B and wire vdd_npu as the NPU
power domain's domain-supply, so genpd brings the rail up and down with
the domain (the domain is marked need_regulator). The PVTPLL compute
clock is brought up later by the device tree's assigned-clocks.

vdd_npu is also marked regulator-boot-on and its minimum raised from
500 mV to 825 mV, the NPU's operating floor: the bootloader can
leave the rail at the 500 mV default, and PD_NPU must be able to power
the domain up from that state. regulator-enable-ramp-delay is an enable
time in microseconds, unlike regulator-ramp-delay which is a slew rate
in uV/us, so set it to 500 us (the RK809 enable ramp time) instead of
copying the 6001 uV/us slew rate, which would add ~6 ms of synchronous
latency on every PD_NPU power-on.

The RK3568 NPU has no dedicated SRAM rail, so no sram-supply is added.
Keep the new phandle overrides in alphabetical order.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts b/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
index b9f09087b..fa745facb 100644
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
+				regulator-enable-ramp-delay = <500>;
 
 				regulator-state-mem {
 					regulator-off-in-suspend;
@@ -620,6 +622,10 @@ &pcie3x2 {
 	status = "okay";
 };
 
+&pd_npu {
+	domain-supply = <&vdd_npu>;
+};
+
 &pinctrl {
 	bluetooth {
 		bt_reg_on_h: bt-reg-on-h {
@@ -721,6 +727,15 @@ &pwm8 {
 	status = "okay";
 };
 
+&rknn_core_0 {
+	npu-supply = <&vdd_npu>;
+	status = "okay";
+};
+
+&rknn_mmu_0 {
+	status = "okay";
+};
+
 &saradc {
 	vref-supply = <&vcca_1v8>;
 	status = "okay";
-- 
2.39.5

