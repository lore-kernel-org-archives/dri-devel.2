Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A958606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 02:24:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=seaslug.moe header.i=@seaslug.moe header.a=rsa-sha256 header.s=resend header.b=bPUmfKsi;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=ORSD3MmN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D4BAF10E2DE;
	Tue,  8 Dec 2026 02:23:52 +0000 (UTC)
X-Greylist: delayed 904 seconds by postgrey-1.36 at gabe;
 Tue, 08 Dec 2026 02:23:41 UTC
Received: from e234-50.smtp-out.ap-northeast-1.amazonses.com
 (e234-50.smtp-out.ap-northeast-1.amazonses.com [23.251.234.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A30F510E2DE;
 Tue,  8 Dec 2026 02:23:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
 d=seaslug.moe; t=1796695715;
 h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
 bh=LENC/xb23TSxznyUBpv7k+XOGAwafPCvGT271uiGH6U=;
 b=bPUmfKsiL9xWcFWf0RjKwpVNxr1frncy+E18H8uXBI8TzEDXLNxOG4qXa82qlTu2
 8CygnMGKRI8yhqk/xnw78gFaeE/s4ASOTimH1opspHS+9aEwkxdPCYVIcRGk9hA8BNj
 hv9XPzMPmMiT9zo47STjsRuinZ8YJn7M3w0YRnhA=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
 s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1796695715;
 h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
 bh=LENC/xb23TSxznyUBpv7k+XOGAwafPCvGT271uiGH6U=;
 b=ORSD3MmNSsZm7XvdqTNOLUIG0ini+vw/YLCyXKm587otGu23ATZDIgJ2op183HI7
 K5AIjd2H2ud9TZR5TQ3hV9zNuaQEfqsw7KokL7w2sHl5QbcSvbgtVhI5Kw7BCHKik2U
 Xt6LuJ77OKC0kr6x+Yt+tV25+5BSMKx0wkA1FeZA=
In-Reply-To: <010601a2532611b4-0cff4d13-d346-4ae5-951c-80d5b98ae680-000000@ap-northeast-1.amazonses.com>
References: <010601a2532611b4-0cff4d13-d346-4ae5-951c-80d5b98ae680-000000@ap-northeast-1.amazonses.com>
From: Jiekai He <i@seaslug.moe>
To: robin.clark@oss.qualcomm.com, lumag@kernel.org
Cc: neil.armstrong@linaro.org, abhinav.kumar@linux.dev, 
 jesszhan0024@gmail.com, sean@poorly.run, 
 marijn.suijten@somainline.org, airlied@gmail.com, simona@ffwll.ch, 
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2] drm/msm/dsi: phy 7nm: derive the lane config from
 data-lanes
Message-ID: <010601a25368ec07-187dc562-10ef-44ec-a7bf-006b407a4154-000000@ap-northeast-1.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Tue, 8 Dec 2026 02:08:34 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.ap-northeast-1.ZNuWYJTX3AC0+KBOptCLUmfpt7SHI3IHQOkB5LcUBhBP6cY5WSpWElQ2N5/Rm+HvriE3mnDhS+CVg02tsA3KAKkClMNixvejJkY0vVdjLtRJQuD2EBZHHHT1rD84raItQTVO4CxeNwLsHKoTx4hYfcdB/UVTn0LeTis7osgztBXJRrMsmYLNe50eLAKwP82x:1.ap-northeast-1.tL27A1JIpKR2Y51a8BkHZBekDcSR82jwOhKrSwgRw2U=:AmazonSES
X-SES-Outgoing: 2026.12.08-23.251.234.50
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

The DSI host only forwards the parsed map=
 in the per-enable clock request;
the 7nm PHY packs it into LANE_CFG0/1, so=
 the register encoding stays in
the PHY driver and the shared host code =
stays generation-agnostic.

The 10nm PHY packs LANE_CFG0/1 the same way and=
 still writes the identity
constants; it is left unchanged here because =
this change is verified on
the 7nm PHY only.

Link: https://lists.=
freedesktop.org/archives/dri-devel/2026-November/616987.html
Link: https://github.com/LineageOS/android_kernel_samsung_sm8250/blob/linea=
ge-24.0/techpack/display/msm/dsi/dsi_phy_hw_v4_0.c#L146-L154

Signed-off-by: Jiekai He <i@seaslug.moe>
---
Changes in v2:
- Forward the raw data-lanes map to the PHY in the enable-time clock
  request and pack LANE_CFG0/1 in the 7nm PHY driver, instead of encoding
  the register value in the shared dsi_host.c.
- Drop the =
lane_cfg0/lane_cfg1 fields from struct msm_dsi_phy; the PHY
  reads the map from the clock request, as it does for bitclk_rate.

The pre-existing REG_DSI_7nm_PHY_CMN_CTRL_0 locking issue raised by the
same review is not touched by this patch.
---
 drivers/gpu/drm/msm/dsi/dsi.=
h             |  3 +++
 drivers/gpu/drm/msm/dsi/dsi_host.c        | 12 =
++++++++++++
 drivers/gpu/drm/msm/dsi/phy/dsi_phy_7nm.c | 20 =
++++++++++++++++----
 3 files changed, 31 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/msm/dsi/dsi.h b/drivers/gpu/drm/msm/dsi/dsi.h
index 93c028a12..9f170290c 100644
--- a/drivers/gpu/drm/msm/dsi/dsi.h
+++ b/drivers/gpu/drm/msm/dsi/dsi.h
@@ -136,6 +136,9 @@ struct =
msm_dsi_phy_shared_timings {
 struct msm_dsi_phy_clk_request {
 	unsigned long bitclk_rate;
 	unsigned long escclk_rate;
+	/* data-lanes from DT, PHYs with a lane crossbar encode them */
+	u32 data_lanes[4];
+	u32 num_data_lanes;
 };
=20
 void =
msm_dsi_phy_driver_register(void);
diff --git a/drivers/gpu/drm/msm/dsi/dsi=
_host.c b/drivers/gpu/drm/msm/dsi/dsi_host.c
index b292dfd26..7a814d7e6 =
100644
--- a/drivers/gpu/drm/msm/dsi/dsi_host.c
+++ =
b/drivers/gpu/drm/msm/dsi/dsi_host.c
@@ -177,6 +177,7 @@ struct =
msm_dsi_host {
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
@@ -2403,6 +2411,10 @@ void =
msm_dsi_host_get_phy_clk_req(struct mipi_dsi_host *host,
 	const struct msm_dsi_cfg_handler *cfg_hnd =3D msm_host->cfg_hnd;
 	int ret;
=20
+	memcpy(clk_req->data_lanes, msm_host->data_lane_map,
+	       sizeof(clk_req->data_lanes));
+	clk_req->num_data_lanes =3D =
msm_host->num_data_lanes;
+
 	ret =3D cfg_hnd->ops->calc_clk_rate(msm_host,=
 is_bonded_dsi);
 	if (ret) {
 		pr_err("%s: unable to calc clk rate, %d\n"=
, __func__, ret);
diff --git a/drivers/gpu/drm/msm/dsi/phy/dsi_phy_7nm.c =
b/drivers/gpu/drm/msm/dsi/phy/dsi_phy_7nm.c
index 5d805a797..ec9785d71 =
100644
--- a/drivers/gpu/drm/msm/dsi/phy/dsi_phy_7nm.c
+++ b/drivers/gpu/drm/msm/dsi/phy/dsi_phy_7nm.c
@@ -969,7 +969,7 @@ static =
int dsi_7nm_phy_enable(struct msm_dsi_phy *phy,
 	void __iomem *base =3D =
phy->base;
 	bool less_than_1500_mhz;
 	unsigned long flags;
-	u32 vreg_ctrl_0, vreg_ctrl_1, lane_ctrl0;
+	u32 vreg_ctrl_0, vreg_ctrl_1,=
 lane_ctrl0, lane_cfg0, lane_cfg1;
 	u32 glbl_pemph_ctrl_0;
 	u32 glbl_str_swi_cal_sel_ctrl, glbl_hstx_str_ctrl_0;
 	u32 glbl_rescode_top_ctrl, glbl_rescode_bot_ctrl;
@@ -1110,9 +1110,21 @@ static int dsi_7nm_phy_enable(struct msm_dsi_phy =
*phy,
 	    (readl(base + REG_DSI_7nm_PHY_CMN_REVISION_ID0) & (0xf0)) =
=3D=3D 0x20)
 		writel(0x04, base + REG_DSI_7nm_PHY_CMN_CTRL_4);
=20
-	/* Configure PHY lane swap (TODO: we need to calculate this) */
-	writel(0x21, base + REG_DSI_7nm_PHY_CMN_LANE_CFG0);
-	writel(0x84, base + REG_DSI_7nm_PHY_CMN_LANE_CFG1);
+	/*
+	 * LANE_CFG0/1: one nibble per logical lane, nibble =3D BIT(physical
+	 * lane) from data-lanes; a lane that is not routed reads 0.
+	 */
+	lane_cfg0 =3D BIT(clk_req->data_lanes[0]);
+	lane_cfg1 =3D 0;
+	if (clk_req->num_data_lanes > 1)
+		lane_cfg0 |=3D =
BIT(clk_req->data_lanes[1]) << 4;
+	if (clk_req->num_data_lanes > 2)
+		lane_cfg1 |=3D BIT(clk_req->data_lanes[2]);
+	if =
(clk_req->num_data_lanes > 3)
+		lane_cfg1 |=3D BIT(clk_req->data_lanes[3])=
 << 4;
+
+	writel(lane_cfg0, base + REG_DSI_7nm_PHY_CMN_LANE_CFG0);
+	writel(lane_cfg1, base + REG_DSI_7nm_PHY_CMN_LANE_CFG1);
=20
 	if (phy->cphy_mode)
 		writel(BIT(6), base + REG_DSI_7nm_PHY_CMN_GLBL_CTR=
L);
--=20
2.47.3


