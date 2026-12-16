Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0959606A321
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 10:48:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Bzu0E6kK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 435CC112750;
	Wed, 16 Dec 2026 10:48:43 +0000 (UTC)
Received: from out162-62-57-210.mail.qq.com (out162-62-57-210.mail.qq.com
 [162.62.57.210])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BD516112750;
 Wed, 16 Dec 2026 10:48:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1797418112; bh=e0ATN3zdnQb/VNfQ8YTF/ZuPWN5sYBZB6y9OcimSS/c=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=Bzu0E6kKiYfIWQV2VRojnzhvkIccjf5sz7qh/vkOSaMzj4BW+ZKTjgsX/VkbEeLOY
 Qna2PL9ZZUxkMXmhGdqLmlsIVuoP54dYIgDDw+YnKYqRBeK1Icqa5bUXqgkJ1Kw8/P
 l9bje/DNIX9cITN8Ecdg7Ceak1BO3LotgLfI9Jsk=
Received: from ThinkPad-T14 ([240e:428:9026:4875:3088:a20b:70cb:c5c6])
 by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
 id C1E06802; Wed, 16 Dec 2026 18:48:30 +0800
X-QQ-mid: xmsmtpt1797418110tng53d3ex
Message-ID: <tencent_93272D0F936CD26D4C32227E9EDDEF06BC09@qq.com>
X-QQ-XMAILINFO: MBCaHFeDZPbXV81kUCF8AqapWLFyFmTWP5p34lKf6s5kSF0ztvd/KV/Fe/7jf6
 nRDOoU6y7W9YY0hHUlXLiW9TwSr9AL40cjiqiepXanUYOYWiNSiJoeo39StTQVZC3UXw6GIUowGe
 tluGFz1dewnXP7MPzVinQjLFzT8Fz0bPIAgKN5F8hGse51sLfHBGmW4VTqhFLvhov7hVRaa+8JXf
 31muNk5Fw7rBGyCaRzxBn0zaqBtQWqqzppk6W69GGf2btIlVnD+SIYTxpO/7kkHYck/nnmEnfrQB
 mmk60FGHH2SanguXIVIeWzClI9g4Tsh9561KIJ9MQWlpQuGfnpdog4SB3MwrTQlNoHqq+UMvQX5Y
 ZHI8AN+DR/4k1wFjSIXQhloe5bivGeZrD9K2FhhVL3qWwXGiL0Bv4K1inr8MxIX20+AtPl81/iZ2
 PVAIxduGHuEIJ1x6flk1QckuYWs88B5vj0fQewPS+i1BzzQGi498Tb2afQNN1KGxxisjbiEQ8hrI
 /MC2qpw7TNBKLX4kD9a+UaVDz3AFMLtK5lXamUQLfHGqe75Oom3/p+2DRLV0WRbOgEp4UxsVG6qx
 O7ZlhS03u//CDWeyhUFPGeZSL0nmqWfpwggpBnsJivp/8xO+p+8y3a22KchL8fRmUu9d3Tun33CQ
 KMtg5zYcEF67rwhhxdA0P5vDI6x4uZ/XEsRYnN2IaQjO/9vpCgyExvx5hm7BwRz9wnzHkmrREW+L
 TiwC1ZHJmoYtJWLncXuP7eyxqiE48/NbsuNkgr5idkNrtSDqwk2JsFRrLnpwo/AVYVEBYXU3Dnwl
 t3WWndObhxvZWWw1ZjVb7WfOKxi+9kXSsb+xyS0mz+tf1JlZCYDtQ+fi4VCnVDSikLjxiYc0V2m4
 gCLKQbfuJSwnrwfjv+4OXULuioYuU77DjAY8kGyfuyFrHbYbpweaS55vhgxpVCqPkyYMfDY4pGes
 cct6vINsFQeBRKaRssAPKo0MA2Mjfg/15OAOvapLspJlckY3yrB8XtDa0rPTBfvaeFRATr2hlyIg
 BY9L1f4ztNszb3N1/9s1mZBXEOlVNEPH2sh56kUw==
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
From: Yitian Shao <fighters390@qq.com>
To: intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
Subject: [PATCH v8 1/5] drm/i915/dp: Drop LSPCON check from
 intel_dp_has_gamut_metadata_dip()
Date: Wed, 16 Dec 2026 18:48:25 +0800
X-OQ-MSGID: <20261216104830.68620-1-fighters390@qq.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <tencent_6D02E7B9E38ED8BBD6722DC930DDCD242605@qq.com>
References: <tencent_6D02E7B9E38ED8BBD6722DC930DDCD242605@qq.com>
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
is not what the function is asking. The gamut metadata DIP exists
regardless of whether LSPCON is in use; LSPCON just writes it through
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

