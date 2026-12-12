Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6006E606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 05:21:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=v7vY/HZs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C968310E475;
	Sat, 12 Dec 2026 05:20:58 +0000 (UTC)
Received: from out162-62-57-210.mail.qq.com (out162-62-57-210.mail.qq.com
 [162.62.57.210])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7A87B10E3B9;
 Sat, 12 Dec 2026 05:20:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1797052844; bh=W/v8CdSHXIPpk0OvlMwVSPe2wzyiPNg32Q73Pwo7Vzo=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=v7vY/HZsC4WjKSFnOw5WFRMmKkXC63AJB24u1tPcQp9bpc53bJETTAfH/h3rySM11
 1GVuLoevAi9Dlww84yDuduLdXdhWNQyNTOKnpxXCP+ojcdQ6iNsol4dps45k0AM2aw
 dmiic/fnSQseFQ4/G+uHahZJ98TOIULcia3tvkRc=
Received: from ThinkPad-T14.mshome.net ([36.106.249.122])
 by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
 id 5279E085; Sat, 12 Dec 2026 13:20:39 +0800
X-QQ-mid: xmsmtpt1797052843ta0m8b6ss
Message-ID: <tencent_E4D6522889281DC8E42E22E1D9F98EDF1B05@qq.com>
X-QQ-XMAILINFO: NU8eBzUWfc8FWuYwrzuiJo7Ox2DXWLCKJ6t26FLNc5lms63hmLH/Q6zNc7ucui
 68Z2doVE2zr99/2d954QtBI6zdTjBMLaClCbYUYqtIS2xYF/XyyES/imAHN5Ua+2bNNgGhsfuaEt
 bIEmhLwVjKjoHqwatkvYWkCbbSscxz7X4HxCQzx2d9PnuL63eiUHT7r4EIWLSqxJkd6yYEI6pDUG
 xM3Y1UBQ09ZclzgyOW6JgdnJDyJfIBkssudRDmT8MDsZgjCP3rMTEtyG8WJ1gy4XN89CeUs++z2D
 1wLeubbHAn/VivstFGxvoUOyD7Of7na0N8oDzk+k4VliLzee/VekxNFq+P1pxvMRWqeeER4e+do8
 7pLyzp1geL8A4Qa6IciAkpCX7jDR53ATFKmAUVf+1Om4WgqNBZTAFHxXbJVwn1wgLtW2pGDy1fDn
 63sXu+v8va8PcNqimisdQfv8DJ0dYdDrncjWGkMwGt3Zcjbi9lWkoZVrMsSSWhwvRuw2hJjzjqYZ
 swKPcRzRXPCdMiNo96aS6iXjTdSP3cZNhCm2xEq9zpBg0OCANQn6iIc93pX1eu0nlJR7erRY1ohB
 KEVRYDOHSfLnQl1L05FpBnCs8RKZpJJ1Eb59SVqwE8aDzQieI1rLvjvrO11b240K2NqViIKAeBAV
 I3fdZVAGifXm9AzZswZHzcb666SP4SQ4DKUDabw1cSXlWenXtsjq8UlpvFithCd7PhJNV/6hCxrW
 n5LPZktQXk4Jf6e1rogEn2n/5NgFfweoFXHc3g5ygfMpcdWTpyyYf7cp0FxC+z1GMn2WR1Ts7vDH
 IxnvbVhETlyOW5s/lWDj6q0fT6U8KTOBllIH1EX9gt6VYrrwmKWeeNwDKsKlsAfebkYy/hm5ezMe
 m/3bGFf7wHkIdoG2M7nYDhM3wgG+2Mtd7y/HJ7GosmK06uhggiHdZdvR7aFS8FmpouT37r6WuOBM
 nJ0MnokQDuXM8Dq7enGFeseFVMF+37jYfG+nYAT5hTU+0zL0h5o3HJ8nEF/MCk5sz/jjtVH/7r7N
 VDOvvcT9t6YiasoDSerGpdNBNSd90=
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
From: Yitian Shao <fighters390@qq.com>
To: intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
Subject: [PATCH v6 4/5] drm/i915/dp: Always write the HDR content luminance
Date: Sat, 12 Dec 2026 13:20:38 +0800
X-OQ-MSGID: <20261212052039.217059-5-fighters390@qq.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212052039.217059-1-fighters390@qq.com>
References: <20261212052039.217059-1-fighters390@qq.com>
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

Tested-by: Daniel Green <danielgreenhome@gmail.com>
Signed-off-by: Yitian Shao <fighters390@qq.com>
---
 drivers/gpu/drm/i915/display/intel_dp_aux_backlight.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_dp_aux_backlight.c b/drivers/gpu/drm/i915/display/intel_dp_aux_backlight.c
index 1d113e7..b0d71bd 100644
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

