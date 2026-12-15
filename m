Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E4B0606A689
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 10:43:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hLSibxSw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 41C8A10FD80;
	Tue, 15 Dec 2026 10:43:50 +0000 (UTC)
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com
 [209.85.221.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A2C0B10FD71
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 10:43:41 +0000 (UTC)
Received: by mail-wr1-f52.google.com with SMTP id
 ffacd0b85a97d-4a9be758734so372516f8f.1
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 02:43:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797331420; x=1797936220; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=WYHLDkUsC/vGlPPj0LACWq9ZpGzfikQfFOFJiuS0Zm4=;
 b=hLSibxSwPh1vdyb4hOnJvNxIqNIH2zHXUpNIR7wCd4nNWnNDDqQZaDXg0gwz68rPCK
 +Qw2RpL0v6h3rKbotCoZs/wsUZoFiDR8RZQhYZlLboaqZ58pQP1RdpnuzqpFrqJeZ8/P
 t2bWuV3+B6Aa+JMenBKYKPXw2WPLVUbNmc3DEQ5gB1JGYzzN+KT3++DAINrsPX5Byawh
 8e/CmxCeZVrfrukhSSkASuVFe6MaED1w9NQcEmP4pz+x1bSNK0mmObdrSRvrdYOjacoa
 5td/yotNMA6CRaeqlwVrVDlqWs5hWxsNg133MQSwwBUCa9pWRx2NvFq++3z9QeoLXIcr
 ElkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797331420; x=1797936220;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=WYHLDkUsC/vGlPPj0LACWq9ZpGzfikQfFOFJiuS0Zm4=;
 b=RsyEhQ7W/szbvaXDFuVTY7XsPuNaOd58QeIizh9t63MCMIuet+frxyHRDtZSFnaonA
 qt4cHUiJG7cCIqgEsFomxtdr9jex9/30/Mx1YDWY75WwF2igEd0te4e2fAPCJK0xhH1o
 9lvAbn05W+wHf/ZQ/vT48ObYeQRr5btiX4+T1J7/+tHVq0b8MWBlaWVpoM8m/htKOaSk
 V5SRKgA8xrfvKuHflvnBmZt7p/ZtCKYUtiRquasgQnCPQTtbMZpsYNGHo4IlZXOK9YVs
 37dKhNv7ajO8S7U0dBc88Mn2C/6eChqwpW2OaE+Y4oCXXwwGLqsYZLzmTI5uaM/7HqiK
 Ob2Q==
X-Forwarded-Encrypted: i=1;
 AL+hErH4kjbO9b1IKw8x3c/1z1X6gYNFMMaGX4FY3ULGjG6BIw7ZpEhJJD/dHPCvdKLhMEYrmOvcq5vVsdY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uELFAs2dIEyYAZZyKmGuP8ExmhHN/1U6uGZ45PE/GyT0nWlBdxt
 a+zrZ11EcgftdDXL1JyBO8JNmaBqUYdNmWMq9Lt4F3ngkcL5bpjIHWlu
X-Gm-Gg: AZFdTZd8t1nsJQNXwvC0Vt829VZ/xGK35JaAo4mx3pPXhYH3IwVGjqbV0nnUiYyiyxI
 I6EWlkN90srXc3uedOfDvIcFGx/gDbraGJJov1eMsOlTBBwxPvyjsRVPPpv5GkrdwkrivDTj+V2
 dG22T8uxOY14wn+HyWaG3Wavz67uXsXfSDRkZH9TATlOKMrtMtM2Ivy+eebP8Ol+/V5AWWPNCmB
 YuGldKP2etZW3hqYD/jqLXhmYCu2UY90GfdnagrhIgjkJOO25v+KEHbjsXHeEdUgpFF6O6pNgRe
 +2W/M3svMe/MfHyOhgorQpInAENd3mAGgcfZLmaJNUDDLyaeKZdlo9UfnKLroNZAyBGHGWSvheO
 mlUfHETNmUxgGNWwj03nH255xckt4zDs0LTdw0+kcEnP4KKEzqU0VWyB5L823aTdmBe5V/iN4iw
 1fs8LhZ26mfG8Oc5N5sPS6Z+n6fpnN3jQCUL+QUU23WrSWV7U1pqpaeMPyFIdtjueFtpzuznis7
 72QXZzizAfnG1iOoyi20pdnWhywhcpCoQPRi/r/lCU8KzLENSEY0B40gBCrUh4CHzGUq4q5VabN
 pVJPLrvlKERcVlV1w56zM1VRWm5vGIw8LfI6F/R2LshtJtZ+G0B4HIh9A1yGsdH0zWK2/+RqH7w
 =
X-Received: by 2002:adf:e003:0:10b0:4a4:f208:6a46 with SMTP id
 ffacd0b85a97d-4e924d46cc8mr2167528f8f.13.1797331420024; 
 Tue, 15 Dec 2026 02:43:40 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e95e429b51sm2810436f8f.15.2026.12.15.02.43.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 02:43:39 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net, heiko@sntech.de, ogabbay@kernel.org,
 joro@8bytes.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 08/15] arm64: dts: rockchip: rk3568-rock-3b: Enable the
Date: Tue, 15 Dec 2026 11:43:25 +0100
Message-Id: <20261215104332.1959585-9-midgy971@gmail.com>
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

 NPU

Enable the NPU and its IOMMU on ROCK 3B and wire vdd_npu as the NPU
power domain's domain-supply, so genpd brings the rail up and down with
the domain (the domain is marked need_regulator). The PVTPLL compute
clock is brought up later by the driver.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts b/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
index b9f09087b..fe5350f2f 100644
--- a/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
@@ -383,8 +383,9 @@ regulator-state-mem {
 
 			vdd_npu: DCDC_REG4 {
 				regulator-name = "vdd_npu";
+				regulator-boot-on;
 				regulator-initial-mode = <0x2>;
-				regulator-min-microvolt = <500000>;
+				regulator-min-microvolt = <825000>;
 				regulator-max-microvolt = <1350000>;
 				regulator-ramp-delay = <6001>;
 
@@ -852,3 +853,17 @@ vp0_out_hdmi: endpoint@ROCKCHIP_VOP2_EP_HDMI0 {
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

