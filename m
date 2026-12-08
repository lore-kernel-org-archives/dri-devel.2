Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2972606A32F
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 01:01:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=seaslug.moe header.i=@seaslug.moe header.a=rsa-sha256 header.s=resend header.b=yHeewjqX;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=N1haZJ2w
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 30B3B10F766;
	Tue,  8 Dec 2026 01:01:26 +0000 (UTC)
X-Greylist: delayed 339 seconds by postgrey-1.36 at gabe;
 Tue, 08 Dec 2026 01:01:14 UTC
Received: from e234-55.smtp-out.ap-northeast-1.amazonses.com
 (e234-55.smtp-out.ap-northeast-1.amazonses.com [23.251.234.55])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C818F10F766;
 Tue,  8 Dec 2026 01:01:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
 d=seaslug.moe; t=1796691333;
 h=In-Reply-To:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
 bh=sltCbZI5nsZ2Pyjz/IE2ODSNJZz7u4dnq+xTJ6J5rcc=;
 b=yHeewjqXihH0BO3tgxjtDvBRpwCQqdzRN8vXU/C6WSuw5TWcoMwKkfl5SHnO2zYn
 FbqQ1acuze3DmMUq8+Y/7ivFAwq3NisBkYQRadqbqkNpXyYggdJ791/AdUcdL8QCNmz
 qKr2DTg/xGHe173O0wa4bee518/gso9Jeo0nx6CU=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
 s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1796691333;
 h=In-Reply-To:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
 bh=sltCbZI5nsZ2Pyjz/IE2ODSNJZz7u4dnq+xTJ6J5rcc=;
 b=N1haZJ2wrJM1ABqw44ljGUucAOuhjzBwyuXKJgb+8XvhMLbV55rCymZ47Xx6PQ+M
 ceshjl85Xz/1/QSKpOgyx6+xYfzGqMU03HXIRfDQqbS5i+R4ZaxuQ5oFq9BkJJt60OX
 ku3/AWe0M8gOKfSKxwF5UhgSBjSQafJeQAPBRcts=
In-Reply-To: <010601a1f3c9070d-685cf2ed-5db6-49ab-80d9-cb97bc0ca7a3-000000@ap-northeast-1.amazonses.com>
From: Jiekai He <i@seaslug.moe>
To: robin.clark@oss.qualcomm.com, lumag@kernel.org
Cc: neil.armstrong@linaro.org, abhinav.kumar@linux.dev, 
 jesszhan0024@gmail.com, sean@poorly.run, 
 marijn.suijten@somainline.org, airlied@gmail.com, simona@ffwll.ch, 
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: [PATCH] drm/msm/dsi: phy 7nm: derive the lane config from data-lanes
Message-ID: <010601a2532611b4-0cff4d13-d346-4ae5-951c-80d5b98ae680-000000@ap-northeast-1.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Tue, 8 Dec 2026 00:55:33 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.ap-northeast-1.ZNuWYJTX3AC0+KBOptCLUmfpt7SHI3IHQOkB5LcUBhBP6cY5WSpWElQ2N5/Rm+HvriE3mnDhS+CVg02tsA3KAKkClMNixvejJkY0vVdjLtRJQuD2EBZHHHT1rD84raItQTVO4CxeNwLsHKoTx4hYfcdB/UVTn0LeTis7osgztBXJRrMsmYLNe50eLAKwP82x:1.ap-northeast-1.tL27A1JIpKR2Y51a8BkHZBekDcSR82jwOhKrSwgRw2U=:AmazonSES
X-SES-Outgoing: 2026.12.08-23.251.234.55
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

LANE_CFG0/LANE_CFG1 hold the logical->physical lane map: one nibble per
logical lane, each nibble holding BIT(physical lane), and a lane that is
not routed reads 0. The downstream dsi_phy_hw_v4_0_lane_swap_config()
packs the same per-logical-lane map into these registers the same way.

The 0x21/0x84 constants the driver writes today are the four-lane identity
map. That only happens to match a link whose data-lanes are exactly
<0 1 2 3> or <0 1 2>; a three-lane C-PHY link (Novatek NT36523 here,
data-lanes =3D <0 1 2>) needs LANE_CFG1 =3D 0x04 so lane 3 is left disabled=
,
and a sub-four-lane link wired onto physical lanes 2/3 needs those lanes
enabled instead of 0/1. Deriving the value from the actual data-lanes map
covers both, while four-lane links keep 0x21/0x84.

Lane ordering (swap) is programmed separately by the DSI controller
(REG_DSI_LANE_SWAP_CTRL); this register only mirrors which physical lanes
each logical lane uses, as downstream does. If DT has no data-lanes the
four-lane identity map is used.

The value is derived from the link's =
data-lanes rather than from a per-SoC
table or a separate lane-map binding:=
 data-lanes is already parsed by
dsi_host_parse_lane_data() and already =
drives dlane_swap, so the PHY lane
config and the controller lane order =
share a single DT source. A dedicated
PHY-node lane map would only be =
needed if a board's PHY routing cannot be
expressed by data-lanes, or must =
be expressed independently of the
controller lane order. The =
controller-side lane order is dlane_swap; this
change does not touch it or =
dsi_phy_hw_v4_0_lane_settings().

Link: https://lists.freedesktop.=
org/archives/dri-devel/2026-November/616987.html
Link: https://github.=
com/LineageOS/android_kernel_samsung_sm8250/blob/lineage-24.=
0/techpack/display/msm/dsi/dsi_phy_hw_v4_0.c#L146-L154

Signed-off-by: Jiekai He <i@seaslug.moe>
---
 drivers/gpu/drm/msm/dsi/dsi.h=
             |  2 ++
 drivers/gpu/drm/msm/dsi/dsi_host.c        | 21 =
+++++++++++++++++++++
 drivers/gpu/drm/msm/dsi/phy/dsi_phy.c     |  3 +++
 drivers/gpu/drm/msm/dsi/phy/dsi_phy.h     |  2 ++
 =
drivers/gpu/drm/msm/dsi/phy/dsi_phy_7nm.c |  6 +++---
 5 files changed, 31 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/msm/dsi/dsi.h b/drivers/gpu/drm/msm/dsi/dsi.h
index 93c028a12..9a01662df 100644
--- a/drivers/gpu/drm/msm/dsi/dsi.h
+++ b/drivers/gpu/drm/msm/dsi/dsi.h
@@ -136,6 +136,8 @@ struct =
msm_dsi_phy_shared_timings {
 struct msm_dsi_phy_clk_request {
 	unsigned long bitclk_rate;
 	unsigned long escclk_rate;
+	u32 lane_cfg0;
+	u32 lane_cfg1;
 };
=20
 void msm_dsi_phy_driver_register(void);
diff --git a/drivers/gpu/drm/msm/dsi/dsi_host.c b/drivers/gpu/drm/msm/dsi/d=
si_host.c
index b292dfd26..e4ac1e341 100644
--- a/drivers/gpu/drm/msm/dsi/d=
si_host.c
+++ b/drivers/gpu/drm/msm/dsi/dsi_host.c
@@ -177,6 +177,7 @@ =
struct msm_dsi_host {
 	/* lane data parsed via DT */
 	int dlane_swap;
 	int num_data_lanes;
+	u32 data_lane_map[4];
=20
 	/* from phy DT */
 	bool cphy_mode;
@@ -1824,6 +1825,10 @@ static int =
dsi_host_parse_lane_data(struct msm_dsi_host *msm_host,
 			"failed to find data lane mapping, using default\n");
 		/* Set the number of date lanes to 4 by default. */
 		msm_host->num_data_lanes =3D 4;
+		msm_host->data_lane_map[0] =3D 0;
+		msm_host->data_lane_map[1] =3D 1;
+		msm_host->data_lane_map[2] =3D 2;
+		msm_host->data_lane_map[3] =3D 3;
 		return 0;
 	}
=20
@@ -1842,6 +1847,9 @@ static int dsi_host_parse_lane_data(struct =
msm_dsi_host *msm_host,
 		return ret;
 	}
=20
+	for (i =3D 0; i < =
num_lanes; i++)
+		msm_host->data_lane_map[i] =3D lane_map[i];
+
 	/*
 	 * compare DT specified physical-logical lane mappings with the ones
 	 * supported by hardware
@@ -2403,6 +2411,19 @@ void =
msm_dsi_host_get_phy_clk_req(struct mipi_dsi_host *host,
 	const struct msm_dsi_cfg_handler *cfg_hnd =3D msm_host->cfg_hnd;
 	int ret;
=20
+	/*
+	 * LANE_CFG0/1: one nibble per logical lane, nibble =
=3D BIT(physical
+	 * lane) from data-lanes; a lane that is not routed =
reads 0.
+	 */
+	clk_req->lane_cfg0 =3D BIT(msm_host->data_lane_map[0]);
+	clk_req->lane_cfg1 =3D 0;
+	if (msm_host->num_data_lanes > 1)
+		clk_req->lane_cfg0 |=3D BIT(msm_host->data_lane_map[1]) << 4;
+	if (msm_host->num_data_lanes > 2)
+		clk_req->lane_cfg1 |=3D =
BIT(msm_host->data_lane_map[2]);
+	if (msm_host->num_data_lanes > 3)
+		clk_req->lane_cfg1 |=3D BIT(msm_host->data_lane_map[3]) << 4;
+
 	ret =3D cfg_hnd->ops->calc_clk_rate(msm_host, is_bonded_dsi);
 	if (ret) {
 		pr_err("%s: unable to calc clk rate, %d\n", __func__, ret);
diff --git a/drivers/gpu/drm/msm/dsi/phy/dsi_phy.c b/drivers/gpu/drm/msm/ds=
i/phy/dsi_phy.c
index 1fb3899b8..71bc12fb9 100644
--- =
a/drivers/gpu/drm/msm/dsi/phy/dsi_phy.c
+++ b/drivers/gpu/drm/msm/dsi/phy/d=
si_phy.c
@@ -744,6 +744,9 @@ int msm_dsi_phy_enable(struct msm_dsi_phy *phy=
,
 	if (!phy || !phy->cfg->ops.enable)
 		return -EINVAL;
=20
+	phy->lane_cfg0 =3D clk_req->lane_cfg0;
+	phy->lane_cfg1 =3D =
clk_req->lane_cfg1;
+
 	dev =3D &phy->pdev->dev;
=20
 	ret =3D pm_runtime_resume_and_get(dev);
diff --git =
a/drivers/gpu/drm/msm/dsi/phy/dsi_phy.h b/drivers/gpu/drm/msm/dsi/phy/dsi_p=
hy.h
index f5d3e806f..cc6d02f9a 100644
--- a/drivers/gpu/drm/msm/dsi/phy/ds=
i_phy.h
+++ b/drivers/gpu/drm/msm/dsi/phy/dsi_phy.h
@@ -116,6 +116,8 @@ struct msm_dsi_phy {
 	enum msm_dsi_phy_usecase =
usecase;
 	bool regulator_ldo_mode;
 	bool cphy_mode;
+	u32 lane_cfg0;
+	u32 lane_cfg1;
=20
 	struct clk_hw *vco_hw;
 	bool pll_on;
diff --git a/drivers/gpu/drm/msm/dsi/phy/dsi_phy_7nm.c =
b/drivers/gpu/drm/msm/dsi/phy/dsi_phy_7nm.c
index 5d805a797..18043d326 =
100644
--- a/drivers/gpu/drm/msm/dsi/phy/dsi_phy_7nm.c
+++ b/drivers/gpu/drm/msm/dsi/phy/dsi_phy_7nm.c
@@ -1110,9 +1110,9 @@ =
static int dsi_7nm_phy_enable(struct msm_dsi_phy *phy,
 	    (readl(base + REG_DSI_7nm_PHY_CMN_REVISION_ID0) & (0xf0)) =3D=3D =
0x20)
 		writel(0x04, base + REG_DSI_7nm_PHY_CMN_CTRL_4);
=20
-	/* Configure PHY lane swap (TODO: we need to calculate this) */
-	writel(0x21, base + REG_DSI_7nm_PHY_CMN_LANE_CFG0);
-	writel(0x84, base + REG_DSI_7nm_PHY_CMN_LANE_CFG1);
+	/* lane map computed from data-lanes by the DSI host */
+	writel(phy->lane_cfg0, base + REG_DSI_7nm_PHY_CMN_LANE_CFG0);
+	writel(phy->lane_cfg1, base + REG_DSI_7nm_PHY_CMN_LANE_CFG1);
=20
 	if (phy->cphy_mode)
 		writel(BIT(6), base + REG_DSI_7nm_PHY_CMN_GLBL_CTR=
L);
--=20
2.47.3

