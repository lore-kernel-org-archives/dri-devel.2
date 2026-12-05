Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EB87606A330
	for <dri-devel@archiver.kernel.org>; Sat,  5 Dec 2026 23:45:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VJXwRbjL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EB5C910E30F;
	Sat,  5 Dec 2026 23:44:53 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3290210E30F
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 23:44:48 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 15BE24024F;
 Sat,  5 Dec 2026 23:44:48 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796514288;
 b=izQiAAoAHYbu9HYdOzTKrWBEyAnp9jivQEFlYFMsjEjXBZaD7DmmJBKCddB2MmBMXqK/
 85JgiFGI/m0BOGbYkHos47ZKIzKqN5TEA6KvwkuH09nlS3Bp98V4DEEj3Wa1SLlRhEYvA
 GHXk43vgXXC9dVJHxJSYqmlDNlnCWnWMTSv+DqtRMFUqAOYuRVXBAt8SpKMlEr5BAnmZo
 +lDl4ndYG7tU9F4xy2xUnyKJ7ZUZ10P0Z9tlPRHx5dAni1EHJsag/gCv5LgViAOzARub3
 FmxPBWpv0FxjY/lcKOV0ZbVaMW6zFSmrJ8loxq6Dzo500JFklkQAUfYh2at77Sdr/tg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796514288;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=ckF8DTVDWCYSXipYvXkBPHznDBVPxONXGmy03wVtL0k=;
 b=fzIZWz7KoTiFzne5IY+lgEpbf8DyzQ249oNivJ+8Njqp1lRM7oQ1jrFcRtb6YdnvtdJp
 9pViNP+qDq5KKVQwHVJvm9KYerlKviOZZYCsTxJhlwkbDrzovN+gHNqStH0r2HdWH+E5y
 fMpSoVzUFE9pBSNlkbUigM3rXwI7qFWrnSCb3GZKf4n65pjA+lsoscxRJ0RJJI3p3ZNcZ
 2lMCD/5ef6Tg8wo4cCOIAd06jG87CyPZ1Ufa5r1xj/D4aEmFUoEVe5yJta7xjVC0jaY4V
 VsHo+QSBdvXbhxOHo25PDV/tX2B6fP2El6/9Jm8/aIB4w/4wl8piAxix/X00Vm4rMow==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 32EB01F00A07;
 Sat,  5 Dec 2026 23:44:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796514287;
 bh=ckF8DTVDWCYSXipYvXkBPHznDBVPxONXGmy03wVtL0k=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=VJXwRbjLhy4n+wdl9bF4hansb7Nj07nyheGi5H9El/Hb5Ya7k5hySFqxdCeTBpnJB
 hr56qR86N4w/SQp7cXs4Av7ECTpkM9uohqfm+HT4A2xrZd0ybUAjMt4CaxoIC9FR9l
 O+mPSHK3Mdntx06ZeXP9hlIl+NFNtuHbzNpwR0t+gk+EuOAc7ec6iz8oa5u3toVN1X
 HmQJdZrYghRopsPMpK8UJOwa1ZwUO1aBMTh6NoTmUjjNL8jtTe3Z2BgQclYVibTPHN
 0Ps8wpsuFujdHo0eL9ydSFgWkjFY0UPKaV8HJ6JXc6UmUBJxusDOaL68S9JQAOm/LG
 lwIsmJpF2tWdw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id AFBED504EF;
 Sat,  5 Dec 2026 23:44:46 +0000 (UTC)
From: Alexandre Marquet via B4 Relay <devnull+tb.a-marquet.fr@kernel.org>
Date: Sun, 06 Dec 2026 00:44:25 +0100
Subject: [PATCH v2 1/4] drm/bridge: analogix_dp: deassert DP_PHY_PD on
 power-on for exynos
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261206-drm-misc-next-manta-auxbus-v2-1-390b739ce0db@a-marquet.fr>
References: <20261206-drm-misc-next-manta-auxbus-v2-0-390b739ce0db@a-marquet.fr>
In-Reply-To: <20261206-drm-misc-next-manta-auxbus-v2-0-390b739ce0db@a-marquet.fr>
To: Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Jingoo Han <jingoohan1@gmail.com>, Inki Dae <inki.dae@samsung.com>, 
 Inki Dae <daeinki@gmail.com>, Seung-Woo Kim <sw0312.kim@samsung.com>, 
 Kyungmin Park <kyungmin.park@samsung.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Douglas Anderson <dianders@chromium.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 Lukas Timmermann <linux@timmermann.space>, 
 Henrik Grimler <henrik@grimler.se>, Hendrik Noack <hendrik-noack@gmx.de>, 
 Nikita Zhandarovich <n.zhandarovich@fintech.ru>, 
 Alexandre Marquet <tb@a-marquet.fr>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796514285; l=4232;
 i=tb@a-marquet.fr; s=20261023; h=from:subject:message-id;
 bh=bD7m+8/88W0ylJMwSYgBfk9AUDi1B73KFNs1iIkHE/M=;
 b=poE+k34f9vAPaUhJtP/DacYymZo2j/lS3of223Wfr8t5cLERzLP+ftp/xmixYcYpxAFVNsOsv
 5g7uPQAkBBrAulKBPPTFwCzoMOeT1VrrrKhklTF0uylLjtry5dWb9a8
X-Developer-Key: i=tb@a-marquet.fr; a=ed25519;
 pk=zVRSO6FDK46rqmeA2GuzAhM24eFlUq1QpmXi9/KCFyk=
X-Endpoint-Received: by B4 Relay for tb@a-marquet.fr/20261023 with auth_id=1334
X-Original-From: Alexandre Marquet <tb@a-marquet.fr>
Content-Transfer-Encoding: 7bit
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
Reply-To: tb@a-marquet.fr
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Alexandre Marquet <tb@a-marquet.fr>

On exynos platforms at least, calling
analogix_dp_set_analog_power_down() to power on (with enable=false)
AUX_BLOCK or CH[0-3] currently produces no effect, unless the function
is first called to power on everything (by setting block to POWER_ALL or
ANALOG_TOTAL). The reason for this is that DP_PHY_PD being asserted
(which is its default state) renders every other register bit
ineffective.

This is particularly an issue for DP AUX channel initialization, that
tends to happen before anything else (e.g., to request EDID), and thus,
before anything has any chance to request a power on of the whole analog
section of the chip.

This commit allows analogix_dp_set_analog_power_down() to power on any
block, by deasserting DP_PHY_PD if needed. Care is also taken to release
the bandgap power-down bit DP_INC_BG, as appropriate, on power-on.

Signed-off-by: Alexandre Marquet <tb@a-marquet.fr>
---
 drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c | 84 +++++++++++++----------
 1 file changed, 46 insertions(+), 38 deletions(-)

diff --git a/drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c b/drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c
index c1344a3f013ab..894be581a3902 100644
--- a/drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c
+++ b/drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c
@@ -245,6 +245,47 @@ void analogix_dp_set_pll_power_down(struct analogix_dp_device *dp, bool enable)
 	writel(reg, dp->reg_base + pd_addr);
 }
 
+static void analogix_dp_set_aux_ch_power_down(struct analogix_dp_device *dp,
+					      u32 mask,
+					      bool enable)
+{
+	u32 reg;
+	u32 phy_pd_addr = ANALOGIX_DP_PHY_PD;
+
+	if (dp->plat_data && analogix_dp_is_rockchip(dp->plat_data->dev_type))
+		phy_pd_addr = ANALOGIX_DP_PD;
+
+	reg = readl(dp->reg_base + phy_pd_addr);
+	if (enable) {
+		reg |= mask;
+	} else {
+		if (dp->plat_data && (dp->plat_data->dev_type == EXYNOS_DP)) {
+			/* Make sure to release the bandgap power-down bit */
+			if (reg & DP_INC_BG) {
+				reg |= AUX_PD | CH0_PD | CH1_PD | CH2_PD | CH3_PD;
+				writel(reg, dp->reg_base + phy_pd_addr);
+				usleep_range(10, 15);
+				reg &= ~DP_INC_BG;
+				writel(reg, dp->reg_base + phy_pd_addr);
+				usleep_range(10, 15);
+			}
+
+			/* On exynos, register AUX_PD and CH[0-3]_PD have no
+			 * effect if DP_PHY_PD is asserted. So, when powering
+			 * any of them up, we need to deassert DP_PHY_PD first.
+			 */
+			if (reg & DP_PHY_PD) {
+				reg |= AUX_PD | CH0_PD | CH1_PD | CH2_PD | CH3_PD;
+				reg &= ~DP_PHY_PD;
+			}
+		}
+
+		reg &= ~mask;
+	}
+
+	writel(reg, dp->reg_base + phy_pd_addr);
+}
+
 void analogix_dp_set_analog_power_down(struct analogix_dp_device *dp,
 				       enum analog_power_block block,
 				       bool enable)
@@ -263,52 +304,19 @@ void analogix_dp_set_analog_power_down(struct analogix_dp_device *dp,
 		else
 			mask = AUX_PD;
 
-		reg = readl(dp->reg_base + phy_pd_addr);
-		if (enable)
-			reg |= mask;
-		else
-			reg &= ~mask;
-		writel(reg, dp->reg_base + phy_pd_addr);
+		analogix_dp_set_aux_ch_power_down(dp, mask, enable);
 		break;
 	case CH0_BLOCK:
-		mask = CH0_PD;
-		reg = readl(dp->reg_base + phy_pd_addr);
-
-		if (enable)
-			reg |= mask;
-		else
-			reg &= ~mask;
-		writel(reg, dp->reg_base + phy_pd_addr);
+		analogix_dp_set_aux_ch_power_down(dp, CH0_PD, enable);
 		break;
 	case CH1_BLOCK:
-		mask = CH1_PD;
-		reg = readl(dp->reg_base + phy_pd_addr);
-
-		if (enable)
-			reg |= mask;
-		else
-			reg &= ~mask;
-		writel(reg, dp->reg_base + phy_pd_addr);
+		analogix_dp_set_aux_ch_power_down(dp, CH1_PD, enable);
 		break;
 	case CH2_BLOCK:
-		mask = CH2_PD;
-		reg = readl(dp->reg_base + phy_pd_addr);
-
-		if (enable)
-			reg |= mask;
-		else
-			reg &= ~mask;
-		writel(reg, dp->reg_base + phy_pd_addr);
+		analogix_dp_set_aux_ch_power_down(dp, CH2_PD, enable);
 		break;
 	case CH3_BLOCK:
-		mask = CH3_PD;
-		reg = readl(dp->reg_base + phy_pd_addr);
-
-		if (enable)
-			reg |= mask;
-		else
-			reg &= ~mask;
-		writel(reg, dp->reg_base + phy_pd_addr);
+		analogix_dp_set_aux_ch_power_down(dp, CH3_PD, enable);
 		break;
 	case ANALOG_TOTAL:
 		/*

-- 
2.43.0


