Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9918D606A32C
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 00:17:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PaIRv37+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C5D1B10EF37;
	Thu, 17 Dec 2026 00:17:50 +0000 (UTC)
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com
 [209.85.221.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E166610EAA8
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 00:17:41 +0000 (UTC)
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-4a9be758734so66503f8f.1
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 16:17:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797466660; x=1798071460; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ozZ4NlSJBisZL2z/sFsbl8E1bocVKj5D4dgRrM5nUvw=;
 b=PaIRv37+yPRDmwb9WKcCOkNufTJfQpWcIZha2J5KBzJfGGm4V8km9IJuxjgrmG88zB
 1xUFb4OUjkBZ+JPxKHwUehxQy4ptGE2vClqjpkMR9K1kR5BcCnjufo0e+zsbP/2ieVFm
 LDkT4Rj7V6mr/o9jq7QU/L9/A2lajo4r/6Zhd7fbTKWPkM+StUpqgfQkANdPaAXXIsvX
 g0C/HoB1zidZaHtv3byIEJaFW0+VNbzwRjOxAsb89WT67e0p5SryWYIpfa62zmzFJ9LR
 mzlDmoOWyBxa7ZLU3KawARzAgmkvV3C0QdJVAFYO3J22dkrVsar9Afr5IlJOybPMjM/F
 LtWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797466660; x=1798071460;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ozZ4NlSJBisZL2z/sFsbl8E1bocVKj5D4dgRrM5nUvw=;
 b=lf85ixbkLolXESjHpKhZ1uTJw4FLTplMhJMQ1zmQtPliwRzAw/u12fGLwCx6sIjrE6
 ciXKZZOzgYtZ6mNcPlOjzeOUUq1l51BkWIxa8fBpFaNbwh3LIaRHwcZg9Ldw1TRa7OT4
 oLFMQk+Q8DVpASjwEtfUxqJhucPtzDBdOlpo6f5GPrp1W+9SAhi9rRIyKO2ELge5x3nh
 q3CoKezW7nlKFmzF7Z5c8162P4LRtr+Utt+iIMmrsOYfhrOBLe22DirLNFDdfxS0Eayt
 q92uOClF+GRdx/Y2Vhv2ET1bznKq9CkJoqvJRDcezCp713Wfz+4I/hdBuhMXvyOShUWe
 AjHg==
X-Forwarded-Encrypted: i=1;
 AL+hErFHV0pnWgTt+FqaeYqwfbr9QHmReaCgf+HvYYOQCejOdX6QE6dFnzbrRNBSONQnioT4+j+zH7lGdso=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHrRn1E2FUlFp/z+sZJgNcuWSLNbBLLcRsSayH7LxldLUjGV4KW
 GAQnWlj9Tp+Z/PUxsf8CeSmQnXhTk+DQ7mHllpc9bp61JfNLLjp63r2b
X-Gm-Gg: AZFdTZdPWSi13KCwRWMCF/QP/u+HpXd8m/Usqw1Mp2j79zVkFY6Jr4Jyo4MjDnN+nG6
 vB8N5rxMwgzRibGF4ZsalybdH2KOlC9bTWr0JsYi3270xkyfQVdALQbe1i7TCyE2FiTsMkjpM97
 gd/qp6SxyoW6mHVvOQCyjsUVyzooZu+tGNcwode29tMjqFuHBtRSIbjq1qVw6ZnK8vajEGsh3rS
 ihHepWvm60+ybJzG5TDmTYJWdpjGvCNK0bKnQu9/HJFK23l+wPMxGumUCFa3C1v4huBL7XOuO9m
 YdxjDM6nRjS5hR8HdFoX4vuu65dgU7tjXG/rOGwKCQEW66sKwd15RY1dT44Q93gkdJHPo0zOojM
 NnUkp8/IxMKfaxw9EJh3F/Ek4HH33RvdoxIBURxKs0qNAdhevLofN4KTlqRKUvyrKkkNdBs+Dz9
 Hf/2NZjnFT8oJY6Qip/1SYAyM5Dw9BJvnKo9ir84JLD29TD2OkRJPeiDcCEtmtZhduqFi+yC0Pf
 ttymYkrgiUqJ7fEpY8bz1J8DesoPIiQKG0ulFz6tDmYpCQmpgygeY3umfepT2+fjsI00ZAdoAgY
 +ggl5RpOjP+18p7FLOzBIgzk2BaRq2Ibhvg3GI7I5s6ltvIJvmFlAGFKcuuLh+dGqjV1bGMIKHa
 sdckhtTbr3fZM/3pas9uomFFl
X-Received: by 2002:a05:6000:29cd:b0:4e8:ce77:9a6f with SMTP id
 ffacd0b85a97d-4ec1d891d4dmr149606f8f.14.1797466660282; 
 Wed, 16 Dec 2026 16:17:40 -0800 (PST)
Received: from debian.tailb81abf.ts.net
 ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5b89e530sm9327172f8f.10.2026.12.16.16.17.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 16:17:39 -0800 (PST)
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
Subject: [PATCH v8 03/13] arm64: dts: rockchip: rk3568-rock-3b: Enable the NPU
Date: Thu, 17 Dec 2026 01:17:25 +0100
Message-Id: <20261217001735.3242899-4-midgy971@gmail.com>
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

