Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43447606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 14:28:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=M5Rkeu2u
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8CB5610FF9C;
	Tue, 15 Dec 2026 14:28:50 +0000 (UTC)
Received: from out203-205-221-239.mail.qq.com (out203-205-221-239.mail.qq.com
 [203.205.221.239])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 27C0010FF93;
 Tue, 15 Dec 2026 14:28:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1797344922; bh=y3iqHFf1A26lD017OBMfv/hNDBEvm6ntHEnQumqgpIM=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=M5Rkeu2uBADCS3n2d1btQHoRLCwhKtqSh8zF7DJsFfRkKfLfcmmRzpq/eXHzHszpE
 kT0rZqIyUFBBwrIkeFVjtrsXaQ72eQGKVhwv+w60I9kQ7jHxCIBMNo3BtK5Y3CYuHM
 tq2+yOO8qB3GbwIlstjyco98tUK839GF/wtAiJbM=
Received: from ThinkPad-T14 ([180.212.159.248])
 by newxmesmtplogicsvrszb51-0.qq.com (NewEsmtp) with SMTP
 id 725B1C43; Tue, 15 Dec 2026 22:28:37 +0800
X-QQ-mid: xmsmtpt1797344920t80e2qcny
Message-ID: <tencent_790F4CB0227A9E15EE92BCC32C8B932CD209@qq.com>
X-QQ-XMAILINFO: MEx+xBdGVwfV7mZ1wPWnOtL3S4XFSR9QbCNVvKUh5qpL5KGkm9frkGvcj40L5+
 3eQTSKMt+J/iLQ7UFTWnLNSCMxqhDt4zJUjP7PygDtQxEoG/zmY0j+oinsZT1OyyuQ5Uu7kK7mgH
 ulvCiAmmpiolV6R2CcfKWlnrD7Vfd7wdYRLRo48niR6qQuZS8iCte+GZ4KUkMzWoG6Sllh+ghQXu
 dw/Ey1ukoB4O5EiBGMzNGJlb2eDYr8MoghnruaCOqWziVw+Fjoa3wrDNsCH6O2XpPh2oiBcs/x0m
 tH08TjyTYxHA/xVwLT3xLsKbEFeE4hkFk3tvqkTZ3BNznOl5ENO5156QnflOUTIxEGEfFp0NQpYl
 Qq9YhsFcXXQ/SnLYOdSdKO2XOEEVNPntBG9ldsJyYY3PYkNYYNLa8VJ4vUEicaTYXWDCTjdVEz+l
 tYLJMbn5HpC/wW5tsMtcaS2W+QWBTb2FFSfgUAoqr1BC8GBaLYwzLiEYYVBAInw8BZu0ClWYGGVD
 ZnfvBxEpS2VlKd1cATjxsfXZLeUq8Ij9fUoipd1SEWRRPuzwUTNaxTNiT6gj8t0wQInJmBvQehC8
 VYe1VDauvEFEMv6k6b93TvOfzyK47wdNMwxTa5nLD48kf2FnAePog/THLo4AkQv0zRMcgwm4Dt5A
 WvS/HTEc+TxqVRHbZ0dtXmg4KUKq/90fapr3E006jer7Q1jOM01PA2+rke8oB36x5ybQE3+dt69n
 XKfx+g/QySACx0FiorJ8RYbdAeG2muCGOQQui7EYFCVcl0GEdFtleXNMmRPQiwY+2ZrLeGhCY8vN
 gu5l4gICHV6jFhp2DGaSoyKC5SFjEFnxrmAH8qMy5HSmCtq1teeJsIkHIlZMUFzHLK1YIFT2URMB
 aZ0sX1LJ5HLx5PLBLtQqXmOKV69DwqGCL2dLylyu1hKcb1m51O/nGT6vWdPqGUtIYj7VknbZA/kq
 06D+MgCN6k7EBBRf5X38/YdnxOXgxdvHihqdOV6NGswCCA4LXRf/PfM3snDWhwCD/h7rAcVyYocp
 n1c8+lwK+ji2q9ublaOw6d13y3USOIxxiGu0p7CQ==
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
From: Yitian Shao <fighters390@qq.com>
To: intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
Subject: [PATCH v7 4/5] drm/i915/dp: Always write the HDR content luminance
Date: Tue, 15 Dec 2026 22:28:36 +0800
X-OQ-MSGID: <20261215142837.193378-4-fighters390@qq.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <tencent_0D88FBE79A3B406F2ACB87A487F43E93D707@qq.com>
References: <tencent_0D88FBE79A3B406F2ACB87A487F43E93D707@qq.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

intel_dp_aux_write_content_luminance() skips the DPCD write when the
encoder cannot send a gamut metadata SDP. That is backwards: the DPCD
register is what the AUX HDR interface uses on those platforms.

Drop the check instead of inverting it. INTEL_EDP_HDR_TCON_SDP_OVERRIDE_AUX
already tells the TCON whether to use the SDP or the DPCD value, so the
write is harmless where the SDP takes precedence.

Fixes: b0944c983d27 ("drm/i915/dp: Enable AUX based backlight for HDR")
Tested-by: Daniel Green <danielgreenhome@gmail.com>
Signed-off-by: Yitian Shao <fighters390@qq.com>
---
 drivers/gpu/drm/i915/display/intel_dp_aux_backlight.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_dp_aux_backlight.c b/drivers/gpu/drm/i915/display/intel_dp_aux_backlight.c
index bd21d2f..7b8e621 100644
--- a/drivers/gpu/drm/i915/display/intel_dp_aux_backlight.c
+++ b/drivers/gpu/drm/i915/display/intel_dp_aux_backlight.c
@@ -256,9 +256,6 @@ intel_dp_aux_write_content_luminance(struct intel_connector *connector,
 	int ret;
 	u8 buf[4];
 
-	if (!intel_dp_has_gamut_metadata_dip(connector->encoder))
-		return;
-
 	buf[0] = hdr_metadata->hdmi_metadata_type1.max_cll & 0xFF;
 	buf[1] = (hdr_metadata->hdmi_metadata_type1.max_cll & 0xFF00) >> 8;
 	buf[2] = hdr_metadata->hdmi_metadata_type1.max_fall & 0xFF;
-- 
2.53.0

