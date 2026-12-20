Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14325606A32F
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 23:14:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sLFeW5tk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 78BE710E087;
	Sun, 20 Dec 2026 23:14:13 +0000 (UTC)
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com
 [209.85.221.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9C89710ED4B
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 23:13:13 +0000 (UTC)
Received: by mail-wr1-f51.google.com with SMTP id
 ffacd0b85a97d-4ed8035aad4so1333160f8f.2
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 15:13:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797808392; x=1798413192; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ozZ4NlSJBisZL2z/sFsbl8E1bocVKj5D4dgRrM5nUvw=;
 b=sLFeW5tkmk1E8R8hd59Ayc2K8TMFBjpZdT2H6sdgt2tIBvCfOzN5vR+4+MDDSyjawy
 AaZ+LsiKBre8CSGdNIi6PJnf74UQnk97mBe0il6uQmBCUN9PXw3+QnULHVywrLaBMWwr
 Be8m9AJBHSVbvRQ5b36KrbR/859Sv04baTQj0HimfjCEY4Sta2I+F0p5+O0SDEW+2KaV
 JI9shW6wdS4Ip7/iOWNDINdAUYfrlNlBGjTJ01UCPER+Kbod8OrL7pjIDCVpxGDan3ue
 UmivUzKwgN0Xu4ZHs3MuUk96Ybae0Kc6hz7f/LCbNKPe7cujpWi67XeQ8N7aP1tbnlGx
 PcTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797808392; x=1798413192;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ozZ4NlSJBisZL2z/sFsbl8E1bocVKj5D4dgRrM5nUvw=;
 b=qB/x5bg4h0MRD7zElgOSsv3uraLgHRlCA7w2id+pkxITmJXsutf9ZUdM1q2yb7WLhE
 Zz0qX6pxsJNALwFOwd0F0Xvno06mP6ljW8r8dzAb7BytH5Sw8TVlUTZPZv2Zd5geYxI5
 1z2hKUGY+/d/VCWNfNLfYY22bqpYb1wPAqoaGeex493nV1vzWXanNFlYyQzIUiwQZ42u
 1s8iiUL6bwxGDi48rDnUxkdZcAC6Fmyfs69Kwgktecd7ywdPYC8eJBzQj3r9yxSvYsc9
 OKOeI25p/3DJAXa+/GUWEiCRPlbWPw2GPVK/bIFh5K56WAU0c0VJIzP4djBuU5tuwB0c
 B2fg==
X-Forwarded-Encrypted: i=1;
 AL+hErG0yPElwWnM3LnEcBhcN+1U4GmRZ8u4Z8SGu5hNBVK+ryTp/cTMN/rU8cXON5oyRR+U6nb2Pm4FN00=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGwyH/3aXzRHQJLdwROEIk6Z92BYydfiAIQBb04hqhzoaQOH2s3
 b7y9vQninQzCioepfMLf9Zs89iJOpNlOWd/299wg2T2harbLQX+hvmwvOdGFO/pw
X-Gm-Gg: AZFdTZdzjtRUHheNisdVGjOpJWVS8ZmsFrPjHsaqENViwM2ual6O5Wni84Vjv8qD42L
 EggJ9gu1dwm9lvGMReXh0aaku3iM6zjjilFTZD1/3mu6Mi9TF7O7XsP4sUIbFy6vLcsn/pg0OEj
 WXLqf+4NpiX7h2PhCljE0EKzN1H9sI21gVnLiq2Y0b04EowZ+NwFXPxZGyXAu1wYFoHTpgfojVg
 NbVnFlXhYAYYjqXUdQ2kQ+NguZQbyDTE5YVC32MQ3Ge7nMPFV1JgbmzQBYdOIM5uwPggTnrx/iP
 m+rw54K1QkqnSfVA4NCrPK2F0f9RDdanwIfbfIxvKTzP3w1TkvNrkeoUOvoXt9NI2amcfcDlSzB
 Jc0OnSVWkEYkHgC8eIeUtHp+DnH9+yYwM8hxdWwQb6fSU/8FhZXmzqb/Nwrc/MPpgCkPJCl3WKm
 a46/98Vyj4frIQ3jjMPNxpeRIiblhKfKlS8k2eUWd3wfcPLBmFzoAswYdQfG0McoT8ccy/RAHdK
 sG2zA9UwjOdhASinJxwzVgXPC+zmZufeeZXs7bhuBQnIxixHiwfRpr7hsniVWoALcalMDfXZ6n4
 HB+FGDTzXWLOmaWefHDfXmsJAV7styTB3RtNZfs/CbCg0yfgK2j8RLFZ8z+AHNN0WyfUe4uw1Om
 H+C6LGP9jXAj4PyXRgD7ucwzq
X-Received: by 2002:a05:6000:2c04:b0:4ef:db55:68cb with SMTP id
 ffacd0b85a97d-4efdb556a2dmr1460498f8f.29.1797808391974; 
 Sun, 20 Dec 2026 15:13:11 -0800 (PST)
Received: from debian.tailb81abf.ts.net
 ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee238c2f9sm13629084f8f.57.2026.12.20.15.13.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 15:13:11 -0800 (PST)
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
Subject: [PATCH v9 03/13] arm64: dts: rockchip: rk3568-rock-3b: Enable the NPU
Date: Mon, 21 Dec 2026 00:12:58 +0100
Message-Id: <20261220231308.40951-4-midgy971@gmail.com>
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

Enable the NPU and its IOMMU on ROCK 3B and wire vdd_npu as the NPU
power domain's domain-supply, so genpd brings the rail up and down with
the domain (the domain is marked need_regulator). The PVTPLL compute
clock is brought up later by the device tree's assigned-clocks.

vdd_npu's minimum is raised from 500 mV to 825 mV, the NPU's operating
floor: the bootloader can leave the rail at the 500 mV default, and
PD_NPU must be able to power the domain up from that state.  No
regulator-boot-on is needed: the RK809 supports state readback, and the
domain powers the rail via domain-supply when it powers up.
regulator-enable-ramp-delay is an enable time in microseconds, unlike
regulator-ramp-delay which is a slew rate in uV/us, so set it to 500 us
(the RK809 enable ramp time) instead of copying the 6001 uV/us slew
rate, which would add ~6 ms of synchronous latency on every PD_NPU
power-on.

The RK3568 NPU has no dedicated SRAM rail, so no sram-supply is added.
Keep the new phandle overrides in alphabetical order.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts b/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
index b9f09087b..bb3ca4cb6 100644
--- a/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
@@ -384,9 +384,10 @@ regulator-state-mem {
 			vdd_npu: DCDC_REG4 {
 				regulator-name = "vdd_npu";
 				regulator-initial-mode = <0x2>;
-				regulator-min-microvolt = <500000>;
+				regulator-min-microvolt = <825000>;
 				regulator-max-microvolt = <1350000>;
 				regulator-ramp-delay = <6001>;
+				regulator-enable-ramp-delay = <500>;
 
 				regulator-state-mem {
 					regulator-off-in-suspend;
@@ -620,6 +621,10 @@ &pcie3x2 {
 	status = "okay";
 };
 
+&pd_npu {
+	domain-supply = <&vdd_npu>;
+};
+
 &pinctrl {
 	bluetooth {
 		bt_reg_on_h: bt-reg-on-h {
@@ -721,6 +726,15 @@ &pwm8 {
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

