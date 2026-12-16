Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09A9A606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 10:42:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Gyhnbooe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 683A211271A;
	Wed, 16 Dec 2026 10:42:53 +0000 (UTC)
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com
 [209.85.208.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ACFF610FB8B
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 10:32:59 +0000 (UTC)
Received: by mail-ed1-f45.google.com with SMTP id
 4fb4d7f45d1cf-6baa6f27904so2200783a12.0
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 02:32:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mswin-me.20260707.gappssmtp.com; s=20260707; t=1797417178; x=1798021978;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=iqI23iLlZC3r1a2TmyY5rvs8rubynmZ77j2kJp+Oja0=;
 b=GyhnbooeRfKqZPhdVr+qpcYOalo/Xtb7MFTXnVgDfY6QHN6kCxuNKJWfhxPjag4iA/
 bggcUENUzmVh0giWDlWmh9cMhTaA4FUvSBvBXLMMM+DqBV+GFgb168A+DJcxWQy31Qmx
 g6k/VjNkl5tsHs3tu4rk2QIK0LfxJPI5XNWmkSBEQGgIDcIGnbC/PoLdWwt2OtuETyHS
 o5d+dqXp7o5PjUdGPqwb94EJ0pT4TQ6Ff2ZESByey+lug5xe/3PpQsHwcnuJv9sGEUs1
 ecHizVu4wVB8U7i6uVGGQbYGbUDt6psi6y4rTteAnyPoOnTWWBuKSTwuY758fjvNjihk
 JqKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797417178; x=1798021978;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=iqI23iLlZC3r1a2TmyY5rvs8rubynmZ77j2kJp+Oja0=;
 b=HCePOYcFQc9A1fH2TqWSVCI5s2XCt4dav0p620V4qoy5sMq4XPic1Y/WtGHQHy22Ls
 N4vf44enqQiXnpaumwQtSP0ptP2W/7dMZk142H+PjbHq4HtIiAq5BXWEMB14mgOext1C
 ZjBo9H36ReUGxWAfqnwxz6h+EYXZ88IY8lQJNhhJVh7bypmxcOOBSK0iOlc/cjXYLavW
 d7wojEa9DXGlY2Wmj3pDzWg4z2A+ZU2DRMGVuQIYji573na3NNz7a0uZezqZPaJiOolL
 W8sz9Gk+Edg9PLr/q5v4dO7agP+r0cVEO0gpIuPGvX62PAuORSX+GEeDuJeut7aTTjFz
 60ug==
X-Forwarded-Encrypted: i=1;
 AL+hErHHlaJyoN7QcAdZYB7dDy4KerxnJgq38eLvRJ5E+MIJ1z8eAB/7FuOlcne1cUNgo4UJg7J8uK2NUbo=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFmr8pzPYYBQs6f26Sm+CUYS/YryfPy02WpN2Q1mhVZX+PQjBW3
 BT/orVDkiIPU5VQR3fTZQv0OERGzBNWGRPgYjLadzP6uTf8iLCDeEq1i/8vXV4hWw0w=
X-Gm-Gg: AZFdTZe0lvHWF3DDkciPfSY+k1ke2QO2Ccs15+4S3VW0HdPrgsGKWNsrLx9jqkbEa3Y
 VEc9hhpqlxSOn2zV4UX7q7KJc/p6kdolXWhwvktfTf0X0PGXEe8zO4kiD+qgLU/nA7+fmd9mAPA
 lEysBSEqOGWi8CXKVikh83wvLLuXjDPuS9AYA4nsTDtoBpX8RLgxq37iT4Nq5ZjDIaO7lYD8WZz
 Vxd+fhsKIRy/GwTyK/T1ZZdML/sQZLog+2nh7hDhA+ZQ8Eb+Xr8CkT5w3zPEdEUy0EG6iv47AvU
 kwPX8LL7jhVqUpcJp4/6PKLWJH8nsS8RxVppKyiLEZgDfX+OrjGxLnDgciisQ+7IDyGIfM57ZGH
 JG725z5IAhIdV8xMkHsOXCdF8KGCl0o0DncfRCqgYTfJSgsS3CP++T6Wm+xRYFygCyoEFnpfrWl
 o+py+DpCRj/MkAbWsVbW3y0JcgUYGBgxmeifjw6QZPPQj2+7M7w+3qzRBUvRmp+g6XSUMJ31sTH
 PG+hS5LeOXIYiWBtSgo7VmAXnEMGdsGSYg/JBXbwAMznyVtb14bohoOQzTCQAx8/Jt550NCv2r6
 G/KwjuDR6K1ZrGZcTA8O8LdvFZJVp9+2mRf8SA==
X-Received: by 2002:a05:6402:4594:b0:6bd:304c:688f with SMTP id
 4fb4d7f45d1cf-6c96048dfbcmr1151011a12.8.1797417177669; 
 Wed, 16 Dec 2026 02:32:57 -0800 (PST)
Received: from zephyr.guest.lc ([169.40.129.30])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c805b286d2sm1607006a12.17.2026.12.16.02.32.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 02:32:57 -0800 (PST)
From: Roman Linev <admin@mswin.me>
To: andersson@kernel.org,
	konradybcio@kernel.org
Cc: abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, vkoul@kernel.org,
 neil.armstrong@linaro.org, mani@kernel.org, linux-phy@lists.infradead.org,
 jonathan@marek.ca, lumag@kernel.org, freedreno@lists.freedesktop.org,
 robin.clark@oss.qualcomm.com, dri-devel@lists.freedesktop.org,
 abhinav.kumar@linux.dev, jesszhan0024@gmail.com, sean@poorly.run,
 marijn.suijten@somainline.org, maarten.lankhorst@linux.intel.com,
 mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch
Subject: [PATCH v3 3/3] arm64: dts: qcom: sc8180x: Select the v4.0 DSI PHYs
Date: Wed, 16 Dec 2026 13:32:43 +0300
Message-ID: <20261216103243.345527-4-admin@mswin.me>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216103243.345527-1-admin@mswin.me>
References: <20261216103243.345527-1-admin@mswin.me>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 16 Dec 2026 10:42:52 +0000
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
X-Spam-Status: No, score=-22.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Both SC8180X DSI PHYs are v4.0, as described in the downstream
SDMshrike device tree. The generic qcom,dsi-phy-7nm compatible selects
the v4.1 configuration in the MSM DSI PHY driver. On the Huawei
MateBook E Go LTE this leaves the panel displaying noise even though
both DSI hosts bind and the CRTC is active.

Use the SC8180X compatible with qcom,dsi-phy-7nm-8150 as the fallback
for both PHYs. The SM8150 v4.0 settings restore readable output at
1600x2560 at 60 Hz.

Fixes: 494dec9b6f54 ("arm64: dts: qcom: sc8180x: Add display and gpu nodes")
Link: https://github.com/yhnu/op7t/blob/611f5f8640441eb3a9da8409017f96d5b84443bb/blu7t/op7-r70/arch/arm64/boot/dts/qcom/sdmshrike-sde.dtsi#L545-L583
Signed-off-by: Roman Linev <admin@mswin.me>
---
v3: Put the SC8180X compatible first on both PHYs, as suggested by
    Krzysztof Kozlowski.

The visual comparison used a local board DT on v7.4-rc3 with the
SM8150 compatible alone. A probe-time PLL warning remained.

With both local PHY compatible overrides removed, the only changes
from the previously booted gaokun2 tree were the two compatible
properties. Both PHYs remained enabled.

An arm64 QEMU test on linux-qclaptops b46f2b89ca3d unflattened the
DTBs as detached trees and used the registered msm_dsi_phy driver's
match table. For each PHY, of_device_get_match_data() returned the
same configuration pointer for v3 and the previously booted DTB.
The old generic compatible selected v4.1. The SC8180X string alone
did not match. This did not exercise PHY probe, PLL lock or scanout.
The v3 pair has not been tested on the tablet.

An OpenAI coding assistant compared the sources and test records,
prepared this patch and message, and ran the host and QEMU checks.

 arch/arm64/boot/dts/qcom/sc8180x.dtsi | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sc8180x.dtsi b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
index bbdca7d0..1b8e2417 100644
--- a/arch/arm64/boot/dts/qcom/sc8180x.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
@@ -3183,7 +3183,8 @@ opp-358000000 {
 			};
 
 			mdss_dsi0_phy: phy@ae94400 {
-				compatible = "qcom,dsi-phy-7nm";
+				compatible = "qcom,sc8180x-dsi-phy-7nm",
+					     "qcom,dsi-phy-7nm-8150";
 				reg = <0 0x0ae94400 0 0x200>,
 				      <0 0x0ae94600 0 0x280>,
 				      <0 0x0ae94900 0 0x260>;
@@ -3253,7 +3254,8 @@ mdss_dsi1_out: endpoint {
 			};
 
 			mdss_dsi1_phy: phy@ae96400 {
-				compatible = "qcom,dsi-phy-7nm";
+				compatible = "qcom,sc8180x-dsi-phy-7nm",
+					     "qcom,dsi-phy-7nm-8150";
 				reg = <0 0x0ae96400 0 0x200>,
 				      <0 0x0ae96600 0 0x280>,
 				      <0 0x0ae96900 0 0x260>;
