Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43D18606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 10:48:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=zose7HXl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 40F40112760;
	Wed, 16 Dec 2026 10:48:49 +0000 (UTC)
Received: from out162-62-57-87.mail.qq.com (out162-62-57-87.mail.qq.com
 [162.62.57.87])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D941C112755;
 Wed, 16 Dec 2026 10:48:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1797418114; bh=y3iqHFf1A26lD017OBMfv/hNDBEvm6ntHEnQumqgpIM=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=zose7HXlHEJs5mRvTvyk25oEZXedXumLSG3mB11TtHhRR+vyX/yc905hj3jpnfVf4
 OKnM5NrYxlSip2D0NC49UdMSyIbc0rJFBgvF/oQZfqenJKEgu8nS16eACnz2AiBLnU
 zF4hNc5D2y/9V0VibpTuMzG3EAyfJsM8TelTRedY=
Received: from ThinkPad-T14 ([240e:428:9026:4875:3088:a20b:70cb:c5c6])
 by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
 id C1E06802; Wed, 16 Dec 2026 18:48:30 +0800
X-QQ-mid: xmsmtpt1797418112tl2y9nf34
Message-ID: <tencent_79072628117CCF277729DE5D96464945E908@qq.com>
X-QQ-XMAILINFO: MqswyhUqVe0C3RiyjadbprVeDOA9qMPQ1dedoizJGGD4USp292DIpi6rmd+sV2
 +4BDdVnK6JvfGoaxuJDAkodSh6KyHg2cuVXJj+hMkUl9NAGLi0c94WlRlWATcIVhy1y+GMlntL0D
 A6oEhDHIXp6bgEE9ZfBmXA4kfWMM70l01apuTHCIKGZUqroLF8ei0RhNCDIcoEMgPOjIMlr/i+cx
 qjDdlUxJoY1lipEy7FJb2ETezKG6I/VBLBQ4laH8sEUcEDqiHvOYVcWY3C0wKobG36FWsmrnXSfl
 iYuTJ9kQM/+xspBgCwbGtDpDfphikhPg2D2XFsaamL0HqgcLeo9PD33cQoCbkgO6Dpl6KqRDXxAX
 S0pT0LjYxUYVJlwPhq1v1rTOVSJLlBrO9ZfGmOIhSmMHTMYkDCjpILANgqCMjgRvFuQM54KJUYWZ
 OYnOWObKF77k+ZcPB/Hb1LfNdh1A4kMLJVWSce5NdkHHVaaxxrKr8uZneo7jgE+d3IEnXBByFzjy
 PyOfAgn+1/MwlKqyWMmMqigUGnO0VybajcipBUnW/9yBULOagsWo4M2ipPrRIfrrPSaIHA4nA9GY
 f0zvaIoI+9rPamQF0yWJCzGUVTwMkwyfu5bcTNJXbFtK1p02DxmJpEtvQRqPT3Am3RtyHGFpt/WO
 FtRtgRNlZfnpodm1KhhY6NARRyC+f1UCn4SodOK1YyK2SwUY2X5G/vhfTiJce8IA3Nu9Q3W5qHBz
 NbhTgq3N9/lsvHKFk8dxtasrB4Nn4kQmI9cxeMHI/0DN/SsXKLK6ewptLNRjfP1lL89WwtgDvIHr
 jtWUpvH9VQl0m8yb7is4yfFD01XSlipJIl4SVcQu7pPHLYRG/hqR3DIV5Pl+9+g4gLdGf0o6TWOL
 TVWLeYzWppizb3yZOuYA130fQcd0w2eYtjNLQKsj9iLYXy9N5zRQxfcKwXnnl4QSmahl69VbxG9I
 1mMQhXQtzuUXyfzpnwG9hyqF3dmxEbFkbMdwQK0x9wgsmemFWAZcM5BQB/Oy2M5nOG+DvGr9yxEN
 vkfbzmWp3YWtgXCvZAjP49wVN7T3qOWWONbpMsE19SyCUAjG8HGzs1FUOy8TU0YAZ6thWrQg==
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
From: Yitian Shao <fighters390@qq.com>
To: intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
Subject: [PATCH v8 4/5] drm/i915/dp: Always write the HDR content luminance
Date: Wed, 16 Dec 2026 18:48:28 +0800
X-OQ-MSGID: <20261216104830.68620-4-fighters390@qq.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <tencent_6D02E7B9E38ED8BBD6722DC930DDCD242605@qq.com>
References: <tencent_6D02E7B9E38ED8BBD6722DC930DDCD242605@qq.com>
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

