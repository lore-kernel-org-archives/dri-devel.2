Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C9CA606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:15:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P4xJC7+P
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0B576112090;
	Wed,  2 Dec 2026 10:15:23 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DD56F112094
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 10:15:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 938BC4074E;
 Wed,  2 Dec 2026 10:15:16 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796206516;
 b=lGXZo0e5kF9EX19j4yh7bQpBC/3KOXMrtiuDPQOP0gOhzVwV3HMRBDcJPCfu23Y6MifE
 qYzhHi9yzNd99BCV8OnwtrTkQo5mpQIbk/lgoX4nFJNiEZx6KmtmQZg9EbCnGoRx/2jks
 TCV1T+yvZ0vc8ZWzBoR1Uzh3/U0KzpZ6AQdCOclay7kSOTyQv9wC5RGDTqEGzwOv/WgSf
 ZO7bQU1UxzC839BA+itp7BtSINkTs4M/FuHkDrSqxUPGPH/Z9BcgaBw79XW3q4Q45GWaW
 Kz/7Ja+YIdqnOthVr4HltC6b28KwPcnTbr/Yaymb636XigPUMAw4cYgTWujpni6zdRQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796206516;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=qN38/tfbERZI7bGLQmYoykoqooEVLYPHYuqrQzjbju8=;
 b=PAzBljIrrXHmgXLnmcgwWNNTb9eCKdx3xdGxIleO5LCh7KTdLtzJt7nuNvMykCqTSbLd
 FRwPRDqWDnliDloWrnSSvpSbsrqHvJlt2X5JVX0aFshctfYeq6BnmZjJCPq/TQomru620
 KJe9Bn6QhNL4bL8o5MRsfl4gPI62dvACMwu5xOYPF8Ii95SBszz4HMAoLVUpx+Gxmul5g
 LGebsg5HImiW6Z1Vku5WUq17Cg0DVsQ4/Dr3Y50TiAcn5PqKh/wj67Urg6GtNHfzve4Y9
 +u8DPx1Nax+9ukjcC/eysFxndgaR/0icfqWS+Z7HSI1V+l6242o0/QHHRK5kaZnmjcQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 205501F0092F;
 Wed,  2 Dec 2026 10:15:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796206516;
 bh=qN38/tfbERZI7bGLQmYoykoqooEVLYPHYuqrQzjbju8=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=P4xJC7+PqTcZ/aV421ONIKfO4YekxdXy8qiYerF550PqeZob9AX0QnLPvbbVJF4ZI
 eTWEDLsRfnRq7WjjiKXBZyXIt2wSH6EcREosLd5j6x9Qy0uVOqsplNHPKYqKTmuC1a
 u/bLkJyv9wHfQavjnytvpdD7hyLwKqxysLe10JDCLPZ6GRActQw5lQslDZXLF7qzPr
 S18SFVuvI6oxXubC7AbiY2ZJqF42bZlfaP776nhN7jofXn9EaUI1SJlJSwUfiv75Ki
 OBhM5qRXXkCIaGG9AjgUF/G2sld7KTrrPNavrKoqJRN1ENLuy+zPffQzI5nm2zeh4b
 JxSBon6jDWKGA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 6ECE74F380;
 Wed,  2 Dec 2026 10:15:05 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Wed, 02 Dec 2026 10:15:05 +0000
Subject: [PATCH v2] drm/edid: Don't mark DisplayID Type VII YCbCr 4:2:0
 timings preferred
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261202-displayid-t7-y420-v2-1-de5f730655d2@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22NzQ6CMBCEX4Xs2ZrdAmo88R6GQykLrOEvLRIJ4
 d0tcPX4TWa+WcGzE/bwjFZwPIuXoQ+gLxHYxvQ1KykDg0Z9I4pRleLH1ixSqumulkSjwvRhEVO
 kqkAIu9FxJd/D+cpP9p/izXbaRXujET8NbjlOZ9p7p18j/fHPpEJsEtaWUrZxldWdkfZqhw7yb
 dt+fp8Xd8QAAAA=
X-Change-ID: 20261130-displayid-t7-y420-058c00501fb0
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Jani Nikula <jani.nikula@intel.com>, Yaroslav Bolyukin <iam@lach.pw>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796206505; l=2821;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=dV2zBzlrwIYVsrEcW/96Wl0Gn4EtXwDelyH+vezDAFA=;
 b=lmEha81BG0VyogoUdthfW2WK6on2AxZOJfnNmcWFCMFJn/wP3dIkcgT0eIJCcUY4954yx1C7i
 LQRPmBETwQqARGBCk6sIy6Cm1pfNMFXywpCq1iuK1k4pfL8122gJSKH
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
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
Reply-To: aiyengar1990@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Arun Iyengar <aiyengar1990@gmail.com>

In a DisplayID Type VII timing data block of revision 2 or later, bit 7
of the timing options means YCbCr 4:2:0 support, not preferred timing.
Only treat it as preferred in Type I and older Type VII blocks.

Fixes: 80ecb5d7c0f2 ("drm/edid: Support type 7 timings")
Cc: stable@vger.kernel.org # v5.18+
Reviewed-by: Jani Nikula <jani.nikula@intel.com>
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
edid-decode reads bit 7 the same way. Local KUnit case: a Type VII
revision 2 timing with bit 7 set was preferred before and is not after;
Type I and Type VII revisions 0 and 1 are unchanged. No such display tested.

If "drm/edid: Add the modes of CTA Type VII video timing data blocks"
lands first, I will send a new version that passes the revision there too.

Developed with Claude (Anthropic), which wrote the code and commit message; I reviewed it.
---
Changes in v2:
- int block_rev, check the revision before the flag, Cc stable (Jani)
- Link to v1: https://patch.msgid.link/20261201-displayid-t7-y420-v1-1-da4e2c15ec3f@gmail.com
---
 drivers/gpu/drm/drm_edid.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/drm_edid.c b/drivers/gpu/drm/drm_edid.c
index b8f882a17c8f..93e7b1fb8e46 100644
--- a/drivers/gpu/drm/drm_edid.c
+++ b/drivers/gpu/drm/drm_edid.c
@@ -7053,7 +7053,7 @@ static void update_display_info(struct drm_connector *connector,
 
 static struct drm_display_mode *drm_mode_displayid_detailed(struct drm_device *dev,
 							    const struct displayid_detailed_timings_1 *timings,
-							    bool type_7)
+							    bool type_7, int block_rev)
 {
 	struct drm_display_mode *mode;
 	unsigned int pixel_clock = (timings->pixel_clock[0] |
@@ -7091,7 +7091,8 @@ static struct drm_display_mode *drm_mode_displayid_detailed(struct drm_device *d
 	mode->flags |= vsync_positive ? DRM_MODE_FLAG_PVSYNC : DRM_MODE_FLAG_NVSYNC;
 	mode->type = DRM_MODE_TYPE_DRIVER;
 
-	if (timings->flags & 0x80)
+	/* Type VII block revision 2+ uses bit 7 for YCbCr 4:2:0, not preferred */
+	if ((!type_7 || block_rev < 2) && (timings->flags & 0x80))
 		mode->type |= DRM_MODE_TYPE_PREFERRED;
 	drm_mode_set_name(mode);
 
@@ -7115,7 +7116,8 @@ static int add_displayid_detailed_1_modes(struct drm_connector *connector,
 	for (i = 0; i < num_timings; i++) {
 		struct displayid_detailed_timings_1 *timings = &det->timings[i];
 
-		newmode = drm_mode_displayid_detailed(connector->dev, timings, type_7);
+		newmode = drm_mode_displayid_detailed(connector->dev, timings, type_7,
+						      block->rev & 0x7);
 		if (!newmode)
 			continue;
 

---
base-commit: c408466a4dfaee4b12587e926c5b85e68c8b3c40
change-id: 20261130-displayid-t7-y420-058c00501fb0

Best regards,
--  
Arun Iyengar <aiyengar1990@gmail.com>


