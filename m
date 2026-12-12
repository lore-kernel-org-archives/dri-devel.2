Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42290606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 05:20:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=etvqa5X4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7D05A10E2EA;
	Sat, 12 Dec 2026 05:20:52 +0000 (UTC)
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 61AFC10E29C;
 Sat, 12 Dec 2026 05:20:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1797052843; bh=VvD2K0WZUhBN6koh0LAbvxtOSlHIkaq2HStlCYMCZb8=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=etvqa5X4TIYy+2uVWMjQ//tz9nliiFdL4I6iO9it1GXvGuMRnNiptFj0n+s7Znw70
 8B8cVjeb3hCUIbaAoi+nB5FJzR/7+ROZHIdGUizTGU3WR7YU/R9lN2vMlHoM103kIP
 VRcQWDVdxYerIuvuI2uTM4I2RKjPA6ZR0GJE0wAY=
Received: from ThinkPad-T14.mshome.net ([36.106.249.122])
 by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
 id 5279E085; Sat, 12 Dec 2026 13:20:39 +0800
X-QQ-mid: xmsmtpt1797052840tha09np35
Message-ID: <tencent_10E2BC032D2F921CD3B34C4022309F09EE09@qq.com>
X-QQ-XMAILINFO: MyzM/wvJS/65CfhLmsMxJ0W4LdRjY4ey5J2ELS6mBGUg4MusYizn3s1W4zDBxn
 losIQxh9L8K7LtYEDr7Qf3h6NR2GH8pdVmE8t6L17fAZTUWeKNpNho6+QvfS6eNgjy9H4pXXF9wp
 rL9aHNX4dTWuIwnBk5vjUkpcCSvr6+YVm8vWhtfy4VC6HUQAQVO+NoJkOlDD1iaKnfDzxuuZBgjj
 l09yd7iOYX8LztHPxTZkZ3jYMGuDqjBi198vgBhRpirubrs2y6yL9Sfrc/24x5qyzZWYTkxpHBVo
 tNQCUQn/J3mKkvELPvgK7/68YI8wgcbf8Pu1F6OSwURKTPtb2x32yVdBx1Rz2GxeqJABpnliqSef
 eUP8+bxxhpLC16mgoCl2K5zi3aqFLktI96wym26AIXZ6cveGsr9kmMFeskEDh5TFR3BREsuYV94n
 mnK62y0xATSbGFVAYKU75oKizCOhU5Yz8DRUqbEXyeBA70cWJRj0f7Udb/tD8seh7YFeDI3bVI6+
 r0X0W0jQxnCA/yoGK78pVpSkovCB/8iciHBk0B+NDbAuF9KQxc+v2TSwOavDe9P/f59mO8tYzaXa
 WMSvtN/jEwCB3FNlghcJk7rJ7z/My3/vXikKcHGcM1f/pBXPn+Uq2WxdIze/5/EYOWvwCxChLFeb
 fx/JQJ6h56ePD69jtSHQc9K8d8rlP/CgulYfwXtjihnlZj1Obr0nYyPbndBEvcMR/AEstt3FA8ff
 HzFbI/06wVousuYcg3o8GKlvTVJtQf582nD0eUDl1HGO3cVrIHA1N5LELFY8yu1y4eqzabeN/IML
 cuq6LdFijr0PQD/O0iO9EB1wGnN9MuDuWhy8ce/pufEFJRgbdtMyLT1W8iUlaTjTSw8sBdvLcjU8
 5q/J/QRSkwJlyJxTSJjdrRxD61Yx71/95PeLkNxaJc7ehv8sB8MLWSxYB9+BruiCpT4X9k5akLYe
 OZ78P9Trn+AqRTj9sSv73dTt9ZdKNfi0tCbeDFFp1D79D1wzGQPJaa5RXCFFH/
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
From: Yitian Shao <fighters390@qq.com>
To: intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
Subject: [PATCH v6 1/5] drm/i915/dp: Drop LSPCON check from
 intel_dp_has_gamut_metadata_dip()
Date: Sat, 12 Dec 2026 13:20:35 +0800
X-OQ-MSGID: <20261212052039.217059-2-fighters390@qq.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212052039.217059-1-fighters390@qq.com>
References: <20261212052039.217059-1-fighters390@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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

intel_dp_has_gamut_metadata_dip() returns false for LSPCON encoders, which
is not what the function is asking. The gamut metadata DIP exists regardless
of whether LSPCON is in use; LSPCON just writes it through
lspcon_write_infoframe().

The check only existed to keep intel_dp_add_properties() from attaching
HDR_OUTPUT_METADATA before intel_lspcon_detect_hdr_capability() has probed
the hardware. Move that check to intel_dp_add_properties() where the
attach decision is made.

Reviewed-by: Ville Syrjälä <ville.syrjala@linux.intel.com>
Signed-off-by: Yitian Shao <fighters390@qq.com>
---
 drivers/gpu/drm/i915/display/intel_dp.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
index bc7d86d..c58523a 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.c
+++ b/drivers/gpu/drm/i915/display/intel_dp.c
@@ -7205,9 +7205,6 @@ intel_dp_has_gamut_metadata_dip(struct intel_encoder *encoder)
 	struct intel_display *display = to_intel_display(encoder);
 	enum port port = encoder->port;
 
-	if (intel_bios_encoder_is_lspcon(encoder->devdata))
-		return false;
-
 	if (DISPLAY_VER(display) >= 11)
 		return true;
 
@@ -7248,7 +7245,9 @@ intel_dp_add_properties(struct intel_dp *intel_dp, struct drm_connector *_connec
 		intel_attach_dp_colorspace_property(&connector->base);
 	}
 
-	if (intel_dp_has_gamut_metadata_dip(&dp_to_dig_port(intel_dp)->base))
+	/* LSPCON attaches the property itself in intel_dp_connector_register() */
+	if (!intel_bios_encoder_is_lspcon(dp_to_dig_port(intel_dp)->base.devdata) &&
+	    intel_dp_has_gamut_metadata_dip(&dp_to_dig_port(intel_dp)->base))
 		drm_connector_attach_hdr_output_metadata_property(&connector->base);
 
 	if (HAS_VRR(display))
-- 
2.53.0

