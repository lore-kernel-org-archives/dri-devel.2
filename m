Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73F7A606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 15:17:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=r+aELJqn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AC46410EC49;
	Fri, 11 Dec 2026 15:17:38 +0000 (UTC)
Received: from out162-62-57-252.mail.qq.com (out162-62-57-252.mail.qq.com
 [162.62.57.252])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C1BF310EC49;
 Fri, 11 Dec 2026 15:17:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1797002243; bh=Q5ibxWsU66hf9YBDEben1d7yWvpHcaD3pRbcZ/cJyf4=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=r+aELJqnaQX8VP4k8c3cURoOgR5FxmEB4mx5IUBnQy6+riJAmdZUxXCveZX2d4vQh
 L0Eo+QHsIBcAIlRlbAYC8DSltRn2Ybt0a/kYwFW781eTptyeeRxGazX1I9wlhgypkM
 QXbDPj04th9/OQaTXW4gzcsOwBSJsL1/M88Le88Q=
Received: from ThinkPad-T14 ([240e:428:9025:7fb5:e2ec:2bb4:b99:b9cc])
 by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
 id 4523A40E; Fri, 11 Dec 2026 23:17:18 +0800
X-QQ-mid: xmsmtpt1797002241tq615gmn5
Message-ID: <tencent_D692ECD2E54DAC23829E7BEECEBD192CCF09@qq.com>
X-QQ-XMAILINFO: N42wP1VNxO3ruuyn9oREzo1Fn2HhTY75I1MTqnn5j7CQIhhIsn/sbt60ByN6iC
 wn+ZOg7TIvJvtWiCsxq7lv/zoEBz4IgAsmO+sRncY+0T/QU10lyhOXlfa0rIFd2lp3c2QtQNcoun
 xC9Sqx7eAjH8pZTp42ofDAhn2+3QEcDEvdytfjut+HEKBQHFQH2EQHidJ/bWcwLkSQVY/Ho2GScn
 xQOGLjXMfZKvOEFtS94nbdmNl02X+EVsw826PhGbqg7oKAjQQTnWXECNLvjuen9y+hwKgZZVLIMr
 njpV3Y5Ab653TRI+tGQHUC24OYLnU9DGpmrIhnCRjkgIIf/9MbLvtH6ivt+QSUJVO+h9qsnABUoN
 nxZoBND9G9L0IDGAami9ikrCWB9BGYXMzShE/5KOoFoMYRpqEe+HMTR1EpHrlCcHPvt/TMR4Tpjx
 XBz8P4gDJZwkiQcHaknlioqBSwdKMUoIcqykqKNBeMY4Ski8w+696+kFovowaUq2QrPNhWoQDS6b
 iluYPU/7FEUgQ585ErRuF1WQU/LnG/ZmqacfsJnaf8DuHRAwh/8rjNx8VXI0zRvii0JXffSdpoCi
 M/962cJZporge0EE/hGoMmX6WED27BgMkEd7yexSuy5zlLz8hM1fohsgC31eeJ6K/Y5e8Fj6bPVU
 deCJilWkPN2IAt0AnuHrNxim1GSwUTQE0OdTOvpkVYyiGOzmCq7XTpM4l0NqKofyAYxZjEIS4iUr
 XeCIMbzj68J27eNx47uzDoV53MMSJyKAEVNJhmAFxHRxmv/hnqSlDcjb8dDXqky4UmzsL/QwwAZt
 GrWTzDe8kmC3tZu/zjBbxJYj6MxUNqXWWL8A5B+2r5CUNGm9LCjc//emi1pf095WcaFZ5rYuYmLn
 EE7gWBTe15I8ree7bv8rVHJjlGgopm3/YG+cqoJkFbUZQeVceQ6Ona7rrCQDNVbdiIpQrCVR/wGd
 FnlUjpsVyfkqmWu6Fmgzt0SmrDaHfUtDCNWIqliedLyB0RbRhgW1ylb4JMQB5QcgdUrKBb6KAAjl
 3icHXQSm1jAtEfwbN9
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
From: Yitian Shao <fighters390@qq.com>
To: intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
Subject: [PATCH v5 4/5] drm/i915/dp: Always write the HDR content luminance
Date: Fri, 11 Dec 2026 23:17:16 +0800
X-OQ-MSGID: <20261211151717.178036-5-fighters390@qq.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211151717.178036-1-fighters390@qq.com>
References: <20261211151717.178036-1-fighters390@qq.com>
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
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
index 8c7fd99..6b33ba0 100644
--- a/drivers/gpu/drm/i915/display/intel_dp_aux_backlight.c
+++ b/drivers/gpu/drm/i915/display/intel_dp_aux_backlight.c
@@ -250,9 +250,6 @@ intel_dp_aux_write_content_luminance(struct intel_connector *connector,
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

