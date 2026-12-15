Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B0EB606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 14:29:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Cnr34eH3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7DC8810FF89;
	Tue, 15 Dec 2026 14:28:54 +0000 (UTC)
Received: from out203-205-221-209.mail.qq.com (out203-205-221-209.mail.qq.com
 [203.205.221.209])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 738A410FF8E;
 Tue, 15 Dec 2026 14:28:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1797344919; bh=VvD2K0WZUhBN6koh0LAbvxtOSlHIkaq2HStlCYMCZb8=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=Cnr34eH3jEH8QgpTe/mICkaBNw4FrOtp2Fbnwxx1LU3mGclRuCkq5vnTp0ZSvtiLA
 APNmfOqrWO59h352sAWOMOP5oqM6dx/kL9orF4yxPtdX7SghbXBZq3K/WgnG9eJqF6
 Opc0FvWEFUU90rbzOADRfp76v+Cpp5mRZsDkh92U=
Received: from ThinkPad-T14 ([180.212.159.248])
 by newxmesmtplogicsvrszb51-0.qq.com (NewEsmtp) with SMTP
 id 725B1C43; Tue, 15 Dec 2026 22:28:37 +0800
X-QQ-mid: xmsmtpt1797344917tcb5l0azo
Message-ID: <tencent_C2B97AD3590A2559A4179BA045703F17DE0A@qq.com>
X-QQ-XMAILINFO: NQGwiM8jnhn4tgwEmKKtbu+5qimDftyYtcnKtF2n/REkVjtkwxZzETQLnHbqIw
 qAXa8Lqv9q04hKAUIGIRLAOUZIhc4sVIc9gBeQj0TiWNc7il4mBmHgoV5pApYp1NiSFHW3MHVV7H
 vrVNJ93JrudBkvfTyWPq+JZJfTWSiVzNU52kG58R2IYtBaEG77HjDfEKMVwZY5nWArvPbF2Nc0YQ
 de8Ee4/uWtIJPRBOCrmyveyHYKwkGtAOtYVelALnDyWFhcEuWAZF40iTtk0z2WzgXVg6IuLzbqa9
 cN8/8Q3xn3mMYsUiPoC55UTCRYHGC+Fop61k9ZhWFN6R5UuthhsSkPD6tIkNN6dxRHZu/PA3xucK
 nt6dDtwZyvXPkifwpzqsQ6dYUyKm2RWrtJXCKoTCRD4xxG1zDgLwnPCBL/7eYCUaF727iN2Xitqq
 +u35v5nOoAyL/isHGJPQeSjSM1askKOdeX0gx6QbTy8JUNGzbHRXDWIc6TN/WoOw3/VznNvsNa1y
 LuhX1jdgQOqEjXkhANi5Ym4WoH5fAKSow0Ig30tXCa7FVTgA1rkms3dE9z560gKCVOf1jaaMlK1q
 xvsSpQx1ErhDH4pQQ5pnj3MYzhBqOrkNsEjhIwIGRRcsu0aXkdAbnzp0dlEqTTy+Xj+jaYqA3BhV
 RRUzfbQxS/cHi4Sqj9O3ZAZb/bzX4zlx9RY5enVU7Oan/ToA+OALs0OneM0rMfzkfLJuVMX/CwAW
 PdxNyxl3zbAPULlhITa7WMP4HMClilqkJJJG9HeVPW3N4JnI7sSXEDA2rkAU+1mMd6WE66Anb9vS
 Z3JArP9sczHi6yxqYbHr6mUNSFCdRQqYKCXbIrW4ihP9lT+aO+CAIczQemLb3b78LZlamkgEQfrF
 7qySlpVig50o4Ig9VKtwl3MuZgG1wKziUDNVpH+ixUxiyz65M9kWmAXjZNR0Ny9/Pst/G9oaa0Xy
 VXhm+7YSi5jhrXAnY/CfU2nSsd22Qbe9erWR8Wwu8JyM7+EqQ/wRZf0BoEFh30kJjHgioS678=
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
From: Yitian Shao <fighters390@qq.com>
To: intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
Subject: [PATCH v7 1/5] drm/i915/dp: Drop LSPCON check from
 intel_dp_has_gamut_metadata_dip()
Date: Tue, 15 Dec 2026 22:28:33 +0800
X-OQ-MSGID: <20261215142837.193378-1-fighters390@qq.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <tencent_0D88FBE79A3B406F2ACB87A487F43E93D707@qq.com>
References: <tencent_0D88FBE79A3B406F2ACB87A487F43E93D707@qq.com>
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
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

