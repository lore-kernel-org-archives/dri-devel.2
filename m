Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EB42606A320
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 07:16:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B2tTRoYU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3FD7E10E440;
	Sun, 27 Dec 2026 07:16:03 +0000 (UTC)
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com
 [209.85.128.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D88AD10E443
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 07:15:55 +0000 (UTC)
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4bcb9d0f8c0so31842925e9.0
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 23:15:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798355754; x=1798960554; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+Ls1457LNV584tU9gOiMnaujKXfxEj3McTVRONa2LoA=;
 b=B2tTRoYUM6Zn2ScffgZd5gYRt42pWvZUTziKyq1fY2/55rwV1EEFpuhyFT0BA9PA9j
 1puDQXo9O6s8kbkXZD0APGn124KITyautcVKbdju1TKoI9fufYeOfcYc1kZ5Pl6L5goj
 VlWoIBjUUitaHgDO3eiI5ob8IXzKBn3kmmLcZbI7f1u3S6OVPTB0rZxsA9SPnGTCx9j+
 6ksW/WS+dIOUEQFv0Lxtn2aKuBqEPwLCQQCRaeMv4Vp7mLZr7Kh0aqcOt6tBZECFObt4
 Rv+/p06/neLTVpDpFnJ4to7dvmlP7qmX18Kqhu8R+UfwrVO/RC2rQ7Psoy4ExqJbMq1H
 ztHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798355754; x=1798960554;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=+Ls1457LNV584tU9gOiMnaujKXfxEj3McTVRONa2LoA=;
 b=wWRJY5RX6VIXPrHcVQyoA73D05BYzRn2SgX+bMVaHWjSW5JKMtDvPkEqlXe/ANSL+O
 I3spaDhDJEMbOiGsThrCY4UcX320f4bFhuhPeczrcf/nxig2UML6jZ9PJ0/kSsfqaUj6
 W0RDu7A7oiPFnob4UqdPNE8tazg0q2oD8A9Xhwz+OyRAfXcC8ozdFKefkuQvQrGV7LCr
 oj27bFgXtjFrapAaU0Rl0RjVYJ/BIKIYbnkje9rVAFcCrmpgF9UIuLUSCA4drTGYOc4Q
 BVBR9f3fShzMiC3YC5yJMSvkAtiwfpwn9mboHFglZvlsdOY90Otga9qtGydyt4GkAHHa
 Iq5Q==
X-Forwarded-Encrypted: i=1;
 AL+hErFk4ZdvBEc5p7g7bjfIlo4DPVvM9C+dU6rVnZ85695mWvoYG47NTv+GFUJ4ccvv3SY4HGm4JxJyIsc=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEcJKGSyTuFSAO3AwPWq9ElR2Yqs9J6+TirNG5DPx7JGUAYNMgX
 AH0nQ/+gmgCcDhG/6r5tPeXnEnraDeQmlOlKtK3hlsdOri/7sS0JQ30SNfdBAUTw
X-Gm-Gg: AZFdTZdgSaQ7zgVZiReDN4flGyJ2iloQ1tJcAU5jJBwruZm2QTEyPd2wikKbM8UmERo
 urx7A/0mxHRfEgSTUR5+bpBQes5VZewUF707O2WGeLeiOHdw92f1iNlH21BQT0J0SXg+7I8t3RL
 i83NrmNTG9cl6T7nWr3loXWUddimKYkfEq+McD2w2gHGe9/mGYV34VXTIk6b5TW6gs5nc1YuxTe
 /xDfp6DeA60XkeS3N16coFSOmSlMOpI9Q0D3XEyCYWpYuPyEJR00YfLkRKSLGY0mSIQpKhCw6Of
 vD33oaYDWWs8CktXURtUJOm0CgugHnGCn4lJ/XBSHqcDj1akhGen8c3FMLAfSNiWzVx6EhlSdTW
 XgaN0i+tbOijE3lHVtSq3UIY/8hTgumD+zENVElDpIyrClEPRVp/Adrt2hcNCUw99sIA4dzcK/0
 u5bMEPfMEB4Ii9ez0ved4MEO3JrGze5Hk2PQxGIgT7luXl0jruroAiMDm4MMs3/viuaHe2pyj0e
 vOlXPZlSZd+Jla2FQ4UjnZlf4o9Y6MUMt0JnJa5qlpXUHfxNlsUGkx4fWTMKXoysX/ybmWqsIPM
 9L6W+AZuaPvAysfuU3lvhSj9IBYFu9qjPf0F1uftpvmcrRk/Y90MOVYP8g/s1eGnH2/CFJUQzJl
 Hu0I1h980zRMWBx75e/mKk48ssEnptu4bDPIHqGexOX4K
X-Received: by 2002:a05:600c:620b:b0:4bd:895e:519d with SMTP id
 5b1f17b1804b1-4bdcf8b5e12mr245048395e9.17.1798355754266; 
 Sat, 26 Dec 2026 23:15:54 -0800 (PST)
Received: from DESKTOP-BJ3EVC4.lan (85-67-246-30.pool.digikabel.hu.
 [85.67.246.30]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdccbcc642sm346374725e9.0.2026.12.26.23.15.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 23:15:54 -0800 (PST)
From: Abdur Rofik <rofikcoga@gmail.com>
To: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org, linux-input@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Dmitry Torokhov <dmitry.torokhov@gmail.com>,
 Abdur Rofik <rofikcoga@gmail.com>
Subject: [PATCH v10 6/7] arm64: dts: qcom: sm8250: move usb-role-switch to
 usb_1_dwc3
Date: Sun, 27 Dec 2026 08:15:43 +0100
Message-Id: <20261227071544.11513-7-rofikcoga@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261227071544.11513-1-rofikcoga@gmail.com>
References: <20261227071544.11513-1-rofikcoga@gmail.com>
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

Move usb-role-switch from board files (sm8250-xiaomi-elish-common.dtsi)
to the SM8250 SoC devicetree, matching newer Qualcomm SoC dtsi files
such as sm8450.dtsi and sm8550.dtsi so boards using the default OTG
dr_mode with a Type-C connector do not need to duplicate it.

All other existing SM8250 boards override dr_mode to a fixed role
("host" or "peripheral"), and dwc3 only uses usb-role-switch when
dr_mode is "otg".

Signed-off-by: Abdur Rofik <rofikcoga@gmail.com>
---
 arch/arm64/boot/dts/qcom/sm8250-xiaomi-elish-common.dtsi | 1 -
 arch/arm64/boot/dts/qcom/sm8250.dtsi                     | 1 +
 2 files changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/sm8250-xiaomi-elish-common.dtsi b/arch/arm64/boot/dts/qcom/sm8250-xiaomi-elish-common.dtsi
index 945127dacc822..98326f5a1dd6c 100644
--- a/arch/arm64/boot/dts/qcom/sm8250-xiaomi-elish-common.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8250-xiaomi-elish-common.dtsi
@@ -990,7 +990,6 @@ &usb_1_dwc3 {
 	/* Remove USB3 phy */
 	phys = <&usb_1_hsphy>;
 	phy-names = "usb2-phy";
-	usb-role-switch;
 };
 
 &usb_1_hsphy {
diff --git a/arch/arm64/boot/dts/qcom/sm8250.dtsi b/arch/arm64/boot/dts/qcom/sm8250.dtsi
index f975c2183269a..51899cb144516 100644
--- a/arch/arm64/boot/dts/qcom/sm8250.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8250.dtsi
@@ -4231,6 +4231,7 @@ usb_1_dwc3: usb@a600000 {
 				snps,dis-u2-entry-quirk;
 				phys = <&usb_1_hsphy>, <&usb_1_qmpphy QMP_USB43DP_USB3_PHY>;
 				phy-names = "usb2-phy", "usb3-phy";
+				usb-role-switch;
 
 				ports {
 					#address-cells = <1>;
-- 
2.39.5

