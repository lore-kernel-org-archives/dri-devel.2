Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B761B606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 14:29:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=ozU9DekU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E805610FF90;
	Tue, 15 Dec 2026 14:28:59 +0000 (UTC)
Received: from out203-205-221-231.mail.qq.com (out203-205-221-231.mail.qq.com
 [203.205.221.231])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ACECC10FF84;
 Tue, 15 Dec 2026 14:28:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1797344921; bh=fHQFqWp6yFSnPzO++z3Pm25gUQ1SPXblnf4NyAC4uek=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=ozU9DekU0ZEuiCud/j1bT6bmo+uEYs/5vRPkVvHiVMlXccI3buzE2pCimRiNDDpvM
 rcEX5tCXnZwrNXg5sh+8SW8sDoIwoLni/wP1WJymGqMspxrN2ox0SkY8z6GYYd0puE
 NWFqxWHXtB9s71v74yl5bjfSXLfx+dDE34erua20=
Received: from ThinkPad-T14 ([180.212.159.248])
 by newxmesmtplogicsvrszb51-0.qq.com (NewEsmtp) with SMTP
 id 725B1C43; Tue, 15 Dec 2026 22:28:37 +0800
X-QQ-mid: xmsmtpt1797344919t62p7s9ny
Message-ID: <tencent_B62715A7639AFC45AC3C23DE397B33595A0A@qq.com>
X-QQ-XMAILINFO: Od8VqZhFMB3NIWF3x6b137S2ZdlPKIDihjzlyofPQZYNm9uqCxV+Fb8QlVJnt7
 JdYDxGv79a89gtL/rFbOKcym2tEtX8MPkV9rJOjvTx9IvjwOnco6S15F2mVwIM+adL1ImX1QvGo5
 pb92rB4MbyZiUpwFjyIvepcQGd5/4M/xukxAJ+ZI5FC7dzgSwgKetrQMnB4EMpweeTyhCXcx1GxV
 vFQD9iF4tCa+LzZ18P5OZiqTvdBWeiU3EZiDdEkHwC7T+4friP2Uz/MlsG/zEEsnsQzzBQY6vOm+
 me/gQfVzZlfKBRim4ur1yMsiBoNZFuv2mCGrWfHuPKxm81J3bKhlnVoo3q4eCxV1eTitzB4AN2ry
 oR+NFSuHMmDK0KBGxq6cg4xfEEtIhSyIkLBG2TlSIzZ/ETAr0v92XBWthWQ13z4vWty/3oT9klhM
 X8ODMDVnr7TtWwOHeUxmRkMvH5W20uHOS7jYxTQIK/XXJYanKmLeQeSSXJYmty7unOswbgj8ZeKy
 BMZ8QZFJ0BPFVPAP4w8dWPzjLUFsxkyvyTe6lWae37LPWekOALgcNl9W605xvTWdxxnO0nyNZtII
 Nl6fVMuU63KIJcPnUVbp4dIaaZlB3wS5djWF+yvhKOz17vzHPF4+Z/3qsBaB+BsnPa5zw1YjLXFf
 N0L8BiWo7TBZdcthc5P+XiVvEgzHWq8fAhzOUyg+8xIfISHbTn86jtDDuoGv5kKa8NhYHUunQD+v
 gY0KLNPH8rhP39XvOVtPPgOJUIa9yHRIcYsJ3ms1wUZgqlUZquy8TFBGN2kpfPchogU+Py3qAHaS
 52FF2dyye7SlVgRlwZmhrlu0pBOyEj5OR4hlcozHfolK6bfDAjaAHsWEcc9lGRLRpWM1MWr/3Ms4
 y44cQuAmoIBGqgcJn0t4p+McZx85XzaednLXOn8us2vAhgv5mIGs1iN+TSjoR5CAjU7MmTMhhFEQ
 7u+FeDdDGSHVClHgoDJGo8ryCDJLi1YI3ktaK5i+d4YfiMv1ayLcd84roridMy20JtRGJTAxnchH
 t+YO8g7/m/YZ4fQfbx
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
From: Yitian Shao <fighters390@qq.com>
To: intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
Subject: [PATCH v7 3/5] drm/i915/display: Check gamut metadata DIP support in
 LSPCON HDR detection
Date: Tue, 15 Dec 2026 22:28:35 +0800
X-OQ-MSGID: <20261215142837.193378-3-fighters390@qq.com>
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

intel_lspcon_detect_hdr_capability() asks the LSPCON whether it can do HDR,
but not whether the port can actually transmit the gamut metadata DIP. If
an LSPCON is hooked up to a port without that capability we would advertise
HDR support that cannot be delivered.

Refuse to claim HDR support in that case.

Reviewed-by: Ville Syrjälä <ville.syrjala@linux.intel.com>
Signed-off-by: Yitian Shao <fighters390@qq.com>
---
 drivers/gpu/drm/i915/display/intel_lspcon.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/gpu/drm/i915/display/intel_lspcon.c b/drivers/gpu/drm/i915/display/intel_lspcon.c
index a612245..47c0ded 100644
--- a/drivers/gpu/drm/i915/display/intel_lspcon.c
+++ b/drivers/gpu/drm/i915/display/intel_lspcon.c
@@ -137,6 +137,11 @@ bool intel_lspcon_detect_hdr_capability(struct intel_digital_port *dig_port)
 	u8 hdr_caps;
 	int ret;
 
+	if (!intel_dp_has_gamut_metadata_dip(&dig_port->base)) {
+		lspcon->hdr_supported = false;
+		return false;
+	}
+
 	ret = drm_dp_dpcd_read_byte(&intel_dp->aux, get_hdr_status_reg(lspcon), &hdr_caps);
 	if (ret < 0) {
 		drm_dbg_kms(display->drm, "HDR capability detection failed (%pe)\n",
-- 
2.53.0

