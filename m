Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C61E606A699
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 00:04:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zz5QiIci
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 350F61126A3;
	Thu,  3 Dec 2026 00:03:57 +0000 (UTC)
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com
 [209.85.128.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 632B01126A3
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 00:03:51 +0000 (UTC)
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bb70074ab2so143159275e9.0
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 16:03:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796256230; x=1796861030; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Rp0UX41FukwX+dMPNmck/3WjT3n743++MyyV5cQ1xQg=;
 b=Zz5QiIciPkqVP69fe9DwUnfNZOeeMBKYJAwMsUIaiJR1zEQTXGa4xUVghVIR9lCNX3
 7COAzqL6bvZUB01w5ao/PZcNlHmArDTr2HmLdWAdW27Wa0o7uoSixVA3x+vjSjSCzrqd
 bvh8SqCsEPyFjeXzNnjAe36RxdhB3z4s5Bft2ucT+uZpEaSuNQji8X5Ect7fDXS8BHCq
 Xm3mPklQ+EmHNgc+zdXrdgeSm0sELgIsFYH/dS2HnNV0Ge2XzhjD7eR7Njtmnc2TPF3I
 liOeM7U7jzm2WeUiXVb8d8/Y3I03zin497YknP18kJRFg3fwGWZIt1iRdtF7RHCw+5xC
 Nbwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796256230; x=1796861030;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Rp0UX41FukwX+dMPNmck/3WjT3n743++MyyV5cQ1xQg=;
 b=vpyTATgkeS4yKh8jKxlOLtW7OOgooS8TlqjYOwDVkPehyPfXadI4sGqih2HP57mV0F
 aCBowATtmW7omxADrAkCT6F6sGMWG/jyHCWt6vg+WzXsvKZ5EiUVMYib/owjXXi87vF+
 vYZHqtHl9iWl5855DSidwgXoYMNN43hhxsvV/kjVT8xgWLm5K14hkFQbbhhoPbqwUYHm
 0m79TgKS2aeM37idtrmB2PdrdISV9NrDwnNu8Pa3vO7siCRxOtYbs5VG8SAZ6yLZpjFx
 O3vMMy4mKNMhutrgo553cvJzu4w+m+fITb6oBjdAhUmno8Pqqf/DAZjCDYBUX5mZMBUH
 TWwA==
X-Forwarded-Encrypted: i=1;
 AL+hErGeh2y6zvpKRhfopcUIYOVWR8mAo6/mPTDOSLynvmVv+EM3sfOEDsxlsMmHTb+Pu7U1ilXS2HLEyC8=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z88YWlN/+5n0wqmsa4qEVEqdGdPJiHY+1VS11B1u8P2mZe/bAya
 WgCIbvgCSSLJ5vS644csCIlJ3sd2NvRAOzavKJih4mnyi7LFmRaPJtM=
X-Gm-Gg: AZFdTZdTGlVdJnRphWa0/6N1AVnWXdMDhJDfO2POREDTjaDqrRftwp+bR7OKpi2czYt
 ugxeHD0dCVEOP1UPhPb5bKXRswc29ZWG+aUrW0Gkneei5wGE7tYqhuf5GMrZiywcQQxmH0pRghX
 NX/pfXoReYk2Shle9fVpJ+6BDck3FKkWxp9aW68CeTtNLi+4hGn476UV8s+erT23JGRKwX9xrJ1
 Ckpugt9zfwvOVKA43N28yiqnwrkCKDCbPunzK8YTPOqpZ8y84a8ew5qB73ju49/0v+1mM+bVjSi
 Ior7Myv7FlJ0QMsHA3OHREuZ6uKifDCuq1OApgTjKvQjQYjVTI1r4skjKBzhaeR/3HnVB009TeB
 KbtU9+NrylubUU2cohpbOjUIF+HJUWyhGLOxVNpHWQPA+b/HN1FOOKdr96eJJDPvRfsl3bph3w+
 roDmVc+MS/6t/zMvhEv3B1fA+D92Q7yjfGHeKr31Wr28XRawRi4jMuWhYwxdhV5wIE/4UeThXaC
 rjB3Z2WiXI7XtxQsPokaIRPIaV3tGFLPraBpBDcP20kL9dOHTf8J8znBByNJxcoR0Bm6HtFu8qj
 dl1nlYRXjfunx0fZ0WI6WI4YcpRndcbG6yRXVGE+R1J40Fn1qs2Lrvzx2LsS/DtTiTyQTTa0Deb
 UiQ6NZ701mJP2eVc=
X-Received: by 2002:a05:600c:37c6:b0:4bb:7033:c938 with SMTP id
 5b1f17b1804b1-4bb888147b7mr839547685e9.14.1796256229789; 
 Wed, 02 Dec 2026 16:03:49 -0800 (PST)
Received: from localhost.localdomain ([193.207.72.118])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe0055020sm49508025e9.4.2026.12.02.16.03.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 16:03:49 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Dmitry Baryshkov <lumag@kernel.org>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Liu Ying <victor.liu@nxp.com>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH 2/2] drm/bridge: dw-hdmi: enable HDMI mode for non-HDMI/DVI
 downstream connectors
Date: Thu,  3 Dec 2026 01:03:40 +0100
Message-Id: <20261203000340.10415-3-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261203000340.10415-1-gianfranco.mariotti94@gmail.com>
References: <20261203000340.10415-1-gianfranco.mariotti94@gmail.com>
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When dw-hdmi is chained to an active protocol-converting downstream
bridge (such as HDMI-to-LVDS or HDMI-to-eDP, e.g. Rockchip RK628 or
Lontium LT9721), the terminal DRM connector represents the downstream
panel/interface rather than an HDMI/DVI sink. Its display_info therefore
never contains an HDMI VSDB, leaving connector->display_info.is_hdmi
false even though the link between dw-hdmi and the downstream bridge is
HDMI.

HDMI receivers such as Rockchip RK628 require HDMI TMDS framing
(preambles and guard bands) to lock symbol alignment and color depth,
and cannot lock to raw DVI mode.

Enable HDMI framing when the terminal connector is not an HDMI or DVI
connector, while keeping rgb_limited_range restricted to HDMI/DVI
connectors with hdmi->sink_is_hdmi so downstream panel/bridge pipelines
continue to receive full-range RGB (and HDMI TVs preserve limited-range
RGB across transient RXSENSE power cycles). External HDMI/DVI connectors
and passive redrivers in front of them continue to derive HDMI vs. DVI
mode from connector->display_info.is_hdmi.

Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/gpu/drm/bridge/synopsys/dw-hdmi.c | 29 +++++++++++++++++++++--
 1 file changed, 27 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/bridge/synopsys/dw-hdmi.c b/drivers/gpu/drm/bridge/synopsys/dw-hdmi.c
index e24fd67264ce1..dc1fe449d98e8 100644
--- a/drivers/gpu/drm/bridge/synopsys/dw-hdmi.c
+++ b/drivers/gpu/drm/bridge/synopsys/dw-hdmi.c
@@ -2251,6 +2251,20 @@ static void hdmi_disable_overflow_interrupts(struct dw_hdmi *hdmi)
 		    HDMI_IH_MUTE_FC_STAT2);
 }
 
+static bool dw_hdmi_connector_is_hdmi_or_dvi(const struct drm_connector *connector)
+{
+	switch (connector->connector_type) {
+	case DRM_MODE_CONNECTOR_HDMIA:
+	case DRM_MODE_CONNECTOR_HDMIB:
+	case DRM_MODE_CONNECTOR_DVII:
+	case DRM_MODE_CONNECTOR_DVID:
+	case DRM_MODE_CONNECTOR_DVIA:
+		return true;
+	default:
+		return false;
+	}
+}
+
 static int dw_hdmi_setup(struct dw_hdmi *hdmi,
 			 const struct drm_connector *connector,
 			 const struct drm_display_mode *mode)
@@ -2291,7 +2305,9 @@ static int dw_hdmi_setup(struct dw_hdmi *hdmi,
 	if (hdmi->hdmi_data.enc_out_bus_format == MEDIA_BUS_FMT_FIXED)
 		hdmi->hdmi_data.enc_out_bus_format = MEDIA_BUS_FMT_RGB888_1X24;
 
-	hdmi->hdmi_data.rgb_limited_range = hdmi->sink_is_hdmi &&
+	hdmi->hdmi_data.rgb_limited_range =
+		dw_hdmi_connector_is_hdmi_or_dvi(connector) &&
+		hdmi->sink_is_hdmi &&
 		drm_default_rgb_quant_range(mode) ==
 		HDMI_QUANTIZATION_RANGE_LIMITED;
 
@@ -2998,7 +3014,16 @@ static void dw_hdmi_bridge_atomic_enable(struct drm_bridge *bridge,
 	mutex_lock(&hdmi->mutex);
 	hdmi->disabled = false;
 	hdmi->curr_conn = connector;
-	hdmi->sink_is_hdmi = connector->display_info.is_hdmi;
+	/*
+	 * When the pipeline terminates in a non-HDMI/DVI connector (e.g. LVDS,
+	 * eDP, DisplayPort, or DSI behind a protocol-converting bridge), the
+	 * terminal connector has no HDMI VSDB in display_info, yet the
+	 * intermediate link out of dw-hdmi to the downstream bridge is HDMI.
+	 */
+	if (dw_hdmi_connector_is_hdmi_or_dvi(connector))
+		hdmi->sink_is_hdmi = connector->display_info.is_hdmi;
+	else
+		hdmi->sink_is_hdmi = true;
 	hdmi->sink_has_audio = connector->display_info.has_audio;
 	dw_hdmi_update_power(hdmi);
 	dw_hdmi_update_phy_mask(hdmi);
-- 
2.25.1

