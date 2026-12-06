Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A344606A321
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 03:08:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lt0zk9Nt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6636410E34B;
	Sun,  6 Dec 2026 03:08:50 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E3E5410E10E
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 03:08:36 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 6835F60E52;
 Sun,  6 Dec 2026 03:08:36 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796526516;
 b=m55lMT8fZx3KJLw6w9LNCXEj06hzP7tF6iF8Zr7WfUyQddJgd/ICWc5I4PsUMAr4dSEs
 orZikxFjWMXNsdCQCqSM2ab4kmHRrrgXYBn8mRslS79Jyu0Ai2QeIuDRC0B7ihW6TqyX4
 eSbnXp2hs61xzWoXSMYSpCFvkqx0vVE+YcKDlGHP0X7A0PZoZZxpd+3UXcG8XdxttU6sw
 2S652y6xeT8sUXL572BpEB7cN7RDOFO3iRK01OHvPx50tikAA8mkTS9g7WrpFvJWBjFaY
 KLh1CkgtubIQ+L4swsC5UVNs8imlelV09CwruEqhBjW8byXtvxkcb8hH8R5jjUWUJuQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796526516;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=jSOORgnd4XfrgJ4LmYU9qQO/EU5qznZhWbcj4ofWnfY=;
 b=IGqIqoUPEygo1t6X/IbHswh8SvPTlkR346y4+bGFnBScaNz8CFxRbkPzJrRdkNZjktD/
 yo0NiZvtBSP7SML5RNXQ2n1+ZPQwcEqS+78oFSKxyDxdmisUIet2t+6okMNO+MSwqBq/1
 k4WKzXl00rxAWGHmOygebvVieDvNUD/M7pAU+f0Y/NdBdiJZ5Ji8IZ3qAWVmReGiidJJB
 19gJgUAxhFowR5JdoWKqEFcYyhm8kZQPS3r3ZpMkAsGHuyMlS1K1BfpkFeY/WOUKifWbA
 CSXQcsoV+Q18wfDxzYzy1bzu8z/88OG3Z7MhWRLK2rpg/XqSp6kYzLSDRhCCfx8WgYA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 8CCA91F0093B;
 Sun,  6 Dec 2026 03:08:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796526516;
 bh=jSOORgnd4XfrgJ4LmYU9qQO/EU5qznZhWbcj4ofWnfY=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=Lt0zk9NtlwNN/uNRpR8DY+NI7o0hTzRdcFddyUW6CyYvv7DFv8bo3mn5y0KkQrKGB
 eQ4XemH2H+bGGXG8F1PMzQQp9e2gt1s8nhNAkfvhkAS9sqh0GUmgOYych0JGRmUu/Q
 o/bj+bzZ1T/IOW1DA7M1aHKC9/Ocd9yO2d1SKhUg1XDAeNKR7nf8bvoaaLvduBipX0
 b0/ocGXEPPDRNsEmfXMw4CZASV1caDXrNFhF2c84VAJd4dGRTfkf3dc0Nea/3lSLnD
 HdWKXibUefcCsof55fdp5ijVBppvfWsYqNTK5xV+jlWtPbQkQlGq+ByHmVe8wepvdF
 xqU5B3BDTlohw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 1901550558;
 Sun,  6 Dec 2026 03:08:35 +0000 (UTC)
From: =?utf-8?q?Moln=C3=A1r_M=C3=A1t=C3=A9_via_B4_Relay?=
 <devnull+matemolnar88.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 04:08:32 +0100
Subject: [PATCH 1/5] drm/rockchip: lvds: Do not override the panel bridge funcs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261206-rk3128-lvds-v1-1-09543f8e1e9f@gmail.com>
References: <20261206-rk3128-lvds-v1-0-09543f8e1e9f@gmail.com>
In-Reply-To: <20261206-rk3128-lvds-v1-0-09543f8e1e9f@gmail.com>
To: Sandy Huang <hjc@rock-chips.com>, 
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>, Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
 Damon Ding <damon.ding@rock-chips.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 Albert Esteve <aesteve@redhat.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, 
 =?utf-8?q?Moln=C3=A1r_M=C3=A1t=C3=A9?= <matemolnar88@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796526513; l=3139;
 i=matemolnar88@gmail.com; s=20261206; h=from:subject:message-id;
 bh=W+c+AijGARjG3a7OkdRjhZFcajKjxytreUxicQFqjkA=;
 b=PhIMrYf9DXZ4cLKKRrgTnMJNQLNywGXI5yuGI9JH2frZKBRdDhfELjO9tsgIjtrMGZvMaWYRd
 ulvYoIXXFMSBmA0dBtnBHY7Og/wp56lcFAG/HvGpAnna8uuaEoBIhI1
X-Developer-Key: i=matemolnar88@gmail.com; a=ed25519;
 pk=o0eaP3d+Tu4uOuWOIB+3z9PU2PVp44IJx39jgd4q4F4=
X-Endpoint-Received: by B4 Relay for matemolnar88@gmail.com/20261206 with
 auth_id=1759
X-Original-From: =?utf-8?q?Moln=C3=A1r_M=C3=A1t=C3=A9?=
 <matemolnar88@gmail.com>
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
Reply-To: matemolnar88@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Molnár Máté <matemolnar88@gmail.com>

rockchip_lvds_bind() wraps the panel in a panel bridge and then replaces
that bridge's funcs, ops and driver_private with its own, which only
implement get_modes() through lvds->panel. Since commit b71a623598d3
("drm/panel: of_drm_find_panel() return a counted reference"), lvds->panel
is cleared right after the panel bridge is created, so:

 - the panel bridge's own pre_enable/enable/disable/post_disable are
   gone, and nothing calls the panel's prepare/enable any more;
 - the drm_panel_prepare()/drm_panel_enable() calls left in the RK3288
   and PX30 encoder hooks now get a NULL panel and do nothing.

The panel supply is never enabled and the panel stays dark. On an RK3126
board with a panel-lvds panel, vcc_lcd is switched off by the regulator
core's unused-regulator cleanup while the CRTC is active.

The panel bridge already provides modes, atomic state handling and the
panel power sequence, so drop the override and the now unused
rockchip_lvds_bridge_funcs.

Fixes: b71a623598d3 ("drm/panel: of_drm_find_panel() return a counted reference")
Cc: stable@vger.kernel.org
Signed-off-by: Molnár Máté <matemolnar88@gmail.com>
---
 drivers/gpu/drm/rockchip/rockchip_lvds.c | 26 --------------------------
 1 file changed, 26 deletions(-)

diff --git a/drivers/gpu/drm/rockchip/rockchip_lvds.c b/drivers/gpu/drm/rockchip/rockchip_lvds.c
index 6b51fab44..231258974 100644
--- a/drivers/gpu/drm/rockchip/rockchip_lvds.c
+++ b/drivers/gpu/drm/rockchip/rockchip_lvds.c
@@ -60,11 +60,6 @@ struct rockchip_lvds {
 	struct dev_pin_info *pins;
 };
 
-static inline struct rockchip_lvds *brige_to_lvds(struct drm_bridge *bridge)
-{
-	return (struct rockchip_lvds *)bridge->driver_private;
-}
-
 static inline struct rockchip_lvds *encoder_to_lvds(struct drm_encoder *encoder)
 {
 	struct rockchip_encoder *rkencoder = to_rockchip_encoder(encoder);
@@ -105,23 +100,6 @@ static inline int rockchip_lvds_name_to_output(const char *s)
 	return -EINVAL;
 }
 
-static int
-rockchip_lvds_bridge_get_modes(struct drm_bridge *bridge, struct drm_connector *connector)
-{
-	struct rockchip_lvds *lvds = brige_to_lvds(bridge);
-	struct drm_panel *panel = lvds->panel;
-
-	return drm_panel_get_modes(panel, connector);
-}
-
-static const
-struct drm_bridge_funcs rockchip_lvds_bridge_funcs = {
-	.atomic_duplicate_state = drm_atomic_helper_bridge_duplicate_state,
-	.atomic_destroy_state = drm_atomic_helper_bridge_destroy_state,
-	.atomic_create_state = drm_atomic_helper_bridge_create_state,
-	.get_modes = rockchip_lvds_bridge_get_modes,
-};
-
 static int
 rockchip_lvds_encoder_atomic_check(struct drm_encoder *encoder,
 				   struct drm_crtc_state *crtc_state,
@@ -618,10 +596,6 @@ static int rockchip_lvds_bind(struct device *dev, struct device *master,
 	}
 
 	if (lvds->bridge) {
-		lvds->bridge->driver_private = lvds;
-		lvds->bridge->ops = DRM_BRIDGE_OP_MODES;
-		lvds->bridge->funcs = &rockchip_lvds_bridge_funcs;
-
 		ret = drm_bridge_attach(encoder, lvds->bridge, NULL, DRM_BRIDGE_ATTACH_NO_CONNECTOR);
 		if (ret)
 			goto err_free_bridge;

-- 
2.43.0


