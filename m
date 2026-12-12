Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AF5F606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 05:21:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=JhKO6uTs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EC70A10E47F;
	Sat, 12 Dec 2026 05:20:59 +0000 (UTC)
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6421510E39A;
 Sat, 12 Dec 2026 05:20:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1797052844; bh=fHQFqWp6yFSnPzO++z3Pm25gUQ1SPXblnf4NyAC4uek=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=JhKO6uTszWVB4kLKkJCl9eSzyZjO+nmIVrNr39aA1GukUXPXB7d0rStftLg23LIRT
 wknxMdr7fuRqqeHFvaoPnsxDAehJPtN4jzqMvg2QYwk7DCq4BHNCws6kYzt6Y0w18y
 XTW+bVRXOvWuQC9aAf+yjGxEwsBmZt9ER0igD8ms=
Received: from ThinkPad-T14.mshome.net ([36.106.249.122])
 by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
 id 5279E085; Sat, 12 Dec 2026 13:20:39 +0800
X-QQ-mid: xmsmtpt1797052842t0dshx4ek
Message-ID: <tencent_5FBFDE1D7AAF5B762415A75F999845B83D0A@qq.com>
X-QQ-XMAILINFO: MqswyhUqVe0CiSQYXYPIKd9MyOUCo593f6dgozwHKY42022AsKakHmOhRBoJhl
 wEwkvaZopDKGgiDNmW6ZzUN0I6KsoZxo3rR+yALCfLmhTqrBJBXzvP0Gi87zkmNW5bA6EeLcVV3L
 2XhbthV8m4fJqmufPsR6b7hBs6zXiNkjneg3XIn7lqBudqoBwAc1IdE3/H264Ao+48p7ETXx4tdT
 84A2qwE16gh+uV6CiXbpHUhxtInyFUwnM3yAmZeNC/SFNvlaGDT9LatnAhwUclVT/z29NE/hZnjd
 eIxc/VdIbOzVqZB5AE6uqGBq19wC5mi2vN+OxQXwyFeGE31S5Ql8q4XRBd5H1aTD+okBA1dozja4
 Iv3L1lCKye4tFi39p94QbjDNnPR+I4gqwYa+PKSsVQ42NW2e84EZqVfCNgDheJLsR3wWXtDDWGq4
 qQhr0WI0bBrIhRbsaMAzWjpZRLOgu5UICqYXmMj+TQw4E2sOnrbyIEMnuQKGBHcqdG/Fu3by9+9e
 Bncd0SI+YK8doj+I4A2CpK/tPti3yMume8aHc4ehzl8dQ3TSzFpdDxsOgGUsCNzaRkuQ5vHQSeN/
 B7ZUilWNxe24UQDg77vEcx9T9op4+ka1xrqOmbghjc+esX0ejFEaCLnb81Z7hfWhqL717g4aJZGy
 leM5Svjhv6Tcdorggj1nWBkGaBmhSyxQG8zk3lTsOeUVvrSihgotrqqPu5KmOd8/UV1lIhEXIuQE
 2int65fANuLnF6Zkin9NFqvexosH9KBB9IYzw11BebabvnRwxhkx9CD3eBDz+lSJQIA0VwMv+vgm
 OamSbRkAm/ws/hMjh0zxBPuqh0K39PGWeBGMxq79rEPT6r3xWCqB1wNfdQHv3dlSax1ed6vEsz2M
 7A3rI7MO1aej3EVs03Rt/IaknqMbJzYVGQNyxz1W4YtRRHdiEuNLn8jdE/sH0zabMwmP51DVPMoj
 eK0jzP0szYnxpFVyGz7NucUW7hKUVrvVrx7UguNALUQQSZVsiWRdHfT8Jbl8jBWjJIfGYpKlI=
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
From: Yitian Shao <fighters390@qq.com>
To: intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
Subject: [PATCH v6 3/5] drm/i915/display: Check gamut metadata DIP support in
 LSPCON HDR detection
Date: Sat, 12 Dec 2026 13:20:37 +0800
X-OQ-MSGID: <20261212052039.217059-4-fighters390@qq.com>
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

