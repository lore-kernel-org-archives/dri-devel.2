Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A77E606A325
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 10:09:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Em3tc0HZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CBB8B10F736;
	Tue,  1 Dec 2026 10:09:09 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 94CE210F735
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 10:09:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4FE1940717;
 Tue,  1 Dec 2026 10:09:03 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796119742;
 b=jo4s3twNQg24KUyseGFvDDKPIZ9qtPmQ68xZGBmSqs8ivySHK9J9Zi37UN2EexpQwcc6
 bh2eAhActDbE8NxGEFYGlkIAWtGBw/clIRX6LwFzGNLBMj/YGY4JIqJCjc//rO0Fk8PY6
 xva+3y0jocS9/hq6yGyQBSg/fJVEv3oDL/DY/LcC/scd+NuDxtebybMg3OvfgWtau6R8m
 VDDvnq6Qk5qg0rdoBKSrnnD05ha1yZxvfecEDgHyNnZd55M+yMDO3vDgLNGW9c1lBL/L6
 /jbJ1NjRZITjATtti77I3YH4qaUw7F1qOZn3014Jpb3fp/ePUiqNtc9B2msLMnT5qlQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796119742;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=ACRjoOpBGyYvYeYZ39Q7FnbQqYwNBBYw8rGyaGb16MA=;
 b=O/g69JAB5KLGm+Bxtbnv51m85Uy+Ts8I1uEnFSCwf8XBQR7CAjLbV8YYJurfQJKcvDIq
 b8ptxaPBF2bIJ1tBK4U85mjUsVXnKqShRuMnYPiptuvAlkrD5FOvml7ZuRBBbV0VCbKOD
 UKoTWRfluFl1Rc8YMLuJPrJ0rcs2nmD+kqZn634ExOSKusOVzksJaoCxSbImjX6iGzzPv
 /ZnA79n3oMOkHOL4LV7fzKl7HeL5MY9AVaBffeDLFxdaZY/gpE3i+UTb6b0uegsMxPA+m
 GlQmHbHTOASSd4uTvnvn/D9EdtL6URLGj7mgPGRxmy3nHy6WjzpliLKmWP/r2GPZ0lg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id C986F1F000C1;
 Tue,  1 Dec 2026 10:08:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796119742;
 bh=ACRjoOpBGyYvYeYZ39Q7FnbQqYwNBBYw8rGyaGb16MA=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=Em3tc0HZ+aeHvekMEy82faBWgVGyDSaKQdnriA0PstmDByfUvikGXqxbrr11HGqcz
 hdlxvdZbq3kcBP4cmg/bgEjhvp+2Grf/Cl3UlHio/InHMTcqZx9ywqM2R4yueSErta
 262XZ/bErqp9Z6x2dND7H4r6RgTTa1ZbxCMlrAx/WNU6LSAU9txvjdZ6a74nMLd78a
 MP8viGQo8Z23KdP1wrD95V2lA8svD7PGkK09Y84LqUURZ7p4htSLCIop6uG/Afqj8a
 8K/Szzrrsm3Hc/iybUmBvj2zey2f5oKTdO3KGUVaofDnCIWoFT4IgDSlpz/FSM/cJH
 fC4RnBHpx6t2A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 5A08D4ECDE;
 Tue,  1 Dec 2026 10:08:51 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Tue, 01 Dec 2026 10:08:51 +0000
Subject: [PATCH] drm/edid: Don't mark DisplayID Type VII YCbCr 4:2:0
 timings preferred
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261201-displayid-t7-y420-v1-1-da4e2c15ec3f@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQqDQAxA4atI1gYy41/pVcSFzsQaKVYmtiji3
 R3t8lu8t4NyEFZ4JjsE/onKZ4owaQJuaKcXo/hosGRLYzJCLzq/2008LhVuuSWk4uGICjJ9RxC
 7OXAv6/2sm7/1243slmsEx3ECaBqXqXUAAAA=
X-Change-ID: 20261130-displayid-t7-y420-058c00501fb0
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Jani Nikula <jani.nikula@intel.com>, Yaroslav Bolyukin <iam@lach.pw>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796119731; l=2538;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=2KV0f144A8fcF1kPI9sJGsk1CGV+r8YtW1PLRrgqOgM=;
 b=zik5TBCQ2B6RcqwdIY6U+l+tSw3FndrWER8dfBNpe0ntkGFGDXXkNmohpciTd/nTJo476W+ko
 0xj9FPUUwnUCzAYtwsxvQGkkwrl+u0zny+aPJVeeYsWQtRTMS6paTYq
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
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
edid-decode reads bit 7 the same way. Local KUnit case: a Type VII
revision 2 timing with bit 7 set was preferred before and is not after;
Type I and Type VII revisions 0 and 1 are unchanged. No such display tested.

If "drm/edid: Add the modes of CTA Type VII video timing data blocks"
lands first, I will send a v2 that passes the revision there too.

Developed with Claude (Anthropic), which wrote the code and commit message; I reviewed it.
---
 drivers/gpu/drm/drm_edid.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/drm_edid.c b/drivers/gpu/drm/drm_edid.c
index b8f882a17c8f..e171d6fd8377 100644
--- a/drivers/gpu/drm/drm_edid.c
+++ b/drivers/gpu/drm/drm_edid.c
@@ -7053,7 +7053,7 @@ static void update_display_info(struct drm_connector *connector,
 
 static struct drm_display_mode *drm_mode_displayid_detailed(struct drm_device *dev,
 							    const struct displayid_detailed_timings_1 *timings,
-							    bool type_7)
+							    bool type_7, u8 block_rev)
 {
 	struct drm_display_mode *mode;
 	unsigned int pixel_clock = (timings->pixel_clock[0] |
@@ -7091,7 +7091,8 @@ static struct drm_display_mode *drm_mode_displayid_detailed(struct drm_device *d
 	mode->flags |= vsync_positive ? DRM_MODE_FLAG_PVSYNC : DRM_MODE_FLAG_NVSYNC;
 	mode->type = DRM_MODE_TYPE_DRIVER;
 
-	if (timings->flags & 0x80)
+	/* Type VII block revision 2+ uses bit 7 for YCbCr 4:2:0, not preferred */
+	if ((timings->flags & 0x80) && !(type_7 && block_rev >= 2))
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


