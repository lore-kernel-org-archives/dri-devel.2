Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C18E4606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 10:09:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=retsim.com header.i=@retsim.com header.a=rsa-sha256 header.s=abaygg6onarqet2uti4t4yyiczbpngnf header.b=KOnRkcMl;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=wLDsqm88
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 26C2F10EC09;
	Wed, 30 Dec 2026 10:09:48 +0000 (UTC)
X-Greylist: delayed 891 seconds by postgrey-1.36 at gabe;
 Wed, 30 Dec 2026 06:32:55 UTC
Received: from a27-34.smtp-out.us-west-2.amazonses.com
 (a27-34.smtp-out.us-west-2.amazonses.com [54.240.27.34])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ABE1D10E348
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 06:32:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
 s=abaygg6onarqet2uti4t4yyiczbpngnf; d=retsim.com; t=1798611483;
 h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 bh=/Aq0ZL1+Te4Nw/JuRcjbawaDsOp+dH7LuCn4124IzdQ=;
 b=KOnRkcMly976lB6llmrHnE1W7Jnh4SK8EmWFYMaug5EWQTlxLWcSBqihdHag4QYa
 QCai3F65IEvqfWDuVj1BSqEReCc5aDakvBilCQB6ZZfLUCpHZG6Pd2r+Kr7KvswD/lf
 uO3hTEdBMOIY1Wfr9V2wjzv9If9w5YgWG023+xKY=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
 s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1798611483;
 h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:Content-Transfer-Encoding:Feedback-ID;
 bh=/Aq0ZL1+Te4Nw/JuRcjbawaDsOp+dH7LuCn4124IzdQ=;
 b=wLDsqm88/Rea71Yn7fSexTgLZHTNZ9+wbLkiL8DhbzguLgD7/INtJiZxOonYxauZ
 QaZbTnalLiYC3vrngRrIjomUdYPck89+QHMd8J6wC/mpPR3GJuZ4UNIMw3XcGa/e5U8
 70k3cN62X45WZJEPjdd4EUV8OU7yGbzTso5y4VMk=
X-Virus-Scanned: Debian amavis at 
From: Lewis Lakerink <lewis@retsim.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Lewis Lakerink <lewis@retsim.com>, chunkuang.hu@kernel.org, 
 p.zabel@pengutronix.de, airlied@gmail.com, simona@ffwll.ch, 
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, 
 tzimmermann@suse.de, robh@kernel.org, krzk+dt@kernel.org, 
 conor+dt@kernel.org, matthias.bgg@gmail.com, jitao.shi@mediatek.com, 
 granquet@baylibre.com, rex-bc.chen@mediatek.com, 
 dmitry.osipenko@collabora.com, ck.hu@mediatek.com, 
 amergnat@baylibre.com, justin.yeh@mediatek.com, 
 jason-jh.lin@mediatek.com, dri-devel@lists.freedesktop.org, 
 linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 kernel@collabora.com
Subject: Re: [PATCH v4 11/12] drm/mediatek: mtk_dp: Add support for eDP1.5 IPs
 and MT8196 SoC
Date: Wed, 30 Dec 2026 06:18:03 +0000
Message-ID: <010101a2c5993a2d-7bb49372-50b7-4732-9a7c-ea37a7ae64c5-000000@us-west-2.amazonses.com>
X-Mailer: git-send-email 2.53.0.697.g625c4fb2daa
In-Reply-To: <20260709113148.49090-12-angelogioacchino.delregno@collabora.com>
References: <20260709113148.49090-1-angelogioacchino.delregno@collabora.com>
 <20260709113148.49090-12-angelogioacchino.delregno@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Feedback-ID: ::1.us-west-2.jZ+gdeR9TqNTaB6Dq50UPG8S0IjuYZETsFsi7SlhF6Q=:AmazonSES
X-SES-Outgoing: 2026.12.30-54.240.27.34
X-Mailman-Approved-At: Wed, 30 Dec 2026 10:08:35 +0000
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 9 Jul 2026 13:31:47 +0200, AngeloGioacchino Del Regno wrote:
> Add support for MediaTek's Embedded DisplayPort (eDP) v1.5 IP as
> found in the MT8196 SoC and other variants

Hi Angelo,

I've been running this series on a Lenovo Chromebook Plus 14
(google,navi-sku6, MT8196) and ran into a problem in the eDP probe path.
AUX only seems to work there if the firmware has already brought the
display up.

> +		/* Enable internal clock outputs for AUX TOP, DATA and MUX */
> +		val = EDP_TX_TOP_CLKGEN_AUX_P0_EN | EDP_TX_TOP_CLKGEN_AUX_MUX_DATA_EN |
> +		      EDP_TX_TOP_CLKGEN_AUX_MUX_VALID_EN;

This is only reached through mtk_dp_init_port(), and so is the initial
bias and reset setup. On eDP that doesn't run until bridge attach, but
the panel probe needs AUX before then to read the DPCD for its
backlight.

I didn't notice this in Developer Mode, but in Normal Mode coreboot logs
"Skipped display initialization" and every AUX transfer in the panel
probe times out (64 of them, including the DRM DP helper's retries),
ending with:

  samsung_atana33xc20 aux-3ec42000.displayport-controller: failed to register dp aux backlight: -110

The panel still comes up afterwards, but there's no backlight device, so
no brightness control.

The ChromeOS 6.6 driver calls mtk_dp_poweron() in probe for this IP, so
I did the same in the diff below. With that the backlight registers fine
in Normal Mode and there are no AUX errors. I haven't tried to narrow
down which part of the init actually matters.

The diff is only compile tested on top of this patch as posted. What I
ran on the laptop is the same change on v7.4 with the cabochon/linux
rauru-7.3 patches, plus some local patches that don't touch mtk_dp. The
rauru-7.3 patches include this series and some later changes, a few of
them in the same init code.

Without the change, all 3 boots in Normal Mode failed, while the two
Developer Mode boots just before them had no AUX errors. With it, I've
had one good boot in Normal Mode so far, and 3 short s2idle cycles on
that boot were fine too. Link training needed a retry on 2 of those 3
resumes, but I see that on most resumes without the change as well.

Feel free to fold it into the next version if it looks ok to you. It
probably belongs with the hwip_v1p4 part if you end up splitting this
patch like CK suggested. If you do use it, please add
"Signed-off-by: Lewis Lakerink <lewis@retsim.com>".

I used an AI coding assistant to help with this (see
Documentation/process/generated-content.rst).

Thanks,
Lewis

diff --git a/drivers/gpu/drm/mediatek/mtk_dp.c b/drivers/gpu/drm/mediatek/mtk_dp.c
index fe7e05e27..896506a4d 100644
--- a/drivers/gpu/drm/mediatek/mtk_dp.c
+++ b/drivers/gpu/drm/mediatek/mtk_dp.c
@@ -3089,6 +3089,42 @@ static int mtk_dp_register_phy(struct mtk_dp *mtk_dp)
 	return 0;
 }
 
+static int mtk_dp_edp_probe_poweron(struct mtk_dp *mtk_dp)
+{
+	/*
+	 * On eDP 1.5 IPs the initial AUX clock, bias and reset setup is in
+	 * mtk_dp_init_port(). AUX only seems to work without it if the
+	 * firmware already used the display, so do the full init here.
+	 */
+	if (mtk_dp->data->hwip_v1p4)
+		return mtk_dp_poweron(mtk_dp);
+
+	/*
+	 * Set the data lanes to idle in case the bootloader didn't
+	 * properly close the eDP port to avoid stalls and then
+	 * reinitialize, reset and power on the AUX block.
+	 */
+	mtk_dp_set_idle_pattern(mtk_dp, true);
+	mtk_dp_initialize_aux_settings(mtk_dp);
+	mtk_dp_power_enable(mtk_dp);
+
+	return 0;
+}
+
+static void mtk_dp_edp_probe_poweroff(struct mtk_dp *mtk_dp)
+{
+	/* Power off the DP and AUX */
+	mtk_dp_update_bits(mtk_dp, MTK_DP_TOP_PWR_STATE,
+			   DP_PWR_STATE_BANDGAP_TPLL,
+			   DP_PWR_STATE_MASK);
+
+	/* Drop the PHY init count too, or bridge attach won't init it again */
+	if (mtk_dp->data->hwip_v1p4)
+		mtk_dp_poweroff(mtk_dp);
+	else
+		mtk_dp_power_disable(mtk_dp);
+}
+
 static int mtk_dp_edp_link_panel(struct drm_dp_aux *mtk_aux)
 {
 	struct mtk_dp *mtk_dp = container_of(mtk_aux, struct mtk_dp, aux);
@@ -3097,11 +3133,8 @@ static int mtk_dp_edp_link_panel(struct drm_dp_aux *mtk_aux)
 
 	mtk_dp->next_bridge = devm_drm_of_get_bridge(dev, dev->of_node, 1, 0);
 
-	/* Power off the DP and AUX: either detection is done, or no panel present */
-	mtk_dp_update_bits(mtk_dp, MTK_DP_TOP_PWR_STATE,
-			   DP_PWR_STATE_BANDGAP_TPLL,
-			   DP_PWR_STATE_MASK);
-	mtk_dp_power_disable(mtk_dp);
+	/* Either detection is done, or no panel present */
+	mtk_dp_edp_probe_poweroff(mtk_dp);
 
 	if (IS_ERR(mtk_dp->next_bridge)) {
 		ret = PTR_ERR(mtk_dp->next_bridge);
@@ -3203,14 +3236,9 @@ static int mtk_dp_probe(struct platform_device *pdev)
 	mtk_dp->bridge.type = mtk_dp->data->bridge_type;
 
 	if (mtk_dp->bridge.type == DRM_MODE_CONNECTOR_eDP) {
-		/*
-		 * Set the data lanes to idle in case the bootloader didn't
-		 * properly close the eDP port to avoid stalls and then
-		 * reinitialize, reset and power on the AUX block.
-		 */
-		mtk_dp_set_idle_pattern(mtk_dp, true);
-		mtk_dp_initialize_aux_settings(mtk_dp);
-		mtk_dp_power_enable(mtk_dp);
+		ret = mtk_dp_edp_probe_poweron(mtk_dp);
+		if (ret)
+			return ret;
 
 		/* Disable HW interrupts: we don't need any for eDP */
 		mtk_dp_hwirq_enable(mtk_dp, false);
@@ -3233,10 +3261,7 @@ static int mtk_dp_probe(struct platform_device *pdev)
 				if (ret)
 					return ret;
 			} else {
-				mtk_dp_update_bits(mtk_dp, MTK_DP_TOP_PWR_STATE,
-						   DP_PWR_STATE_BANDGAP_TPLL,
-						   DP_PWR_STATE_MASK);
-				mtk_dp_power_disable(mtk_dp);
+				mtk_dp_edp_probe_poweroff(mtk_dp);
 				return ret;
 			}
 		}
