Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 842BC606A322
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 11:45:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=airkyi.com header.i=@airkyi.com header.a=rsa-sha256 header.s=altu2504 header.b=NtzEyCUy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EBF3F10FD74;
	Tue, 15 Dec 2026 11:44:59 +0000 (UTC)
Received: from bg5.exmail.qq.com (bg5.exmail.qq.com [43.154.209.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ABF4510E1BD
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 11:44:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=airkyi.com;
 s=altu2504; t=1797335045;
 bh=eY1POD18mnHiQxiqEId34B4+ctPiC6WdwXUQO3KtXtw=;
 h=From:Date:Subject:MIME-Version:Message-Id:To;
 b=NtzEyCUyDCWVdpzTEmXmSsuvs6KzCeZ/HsB0qqNHbnWTVhpSCRv9TBCIY5DPM0D9c
 YjO2/AsMbqXR/C3+DZeWmovRku37IUzZHJ4XIXCSU5jWQsb26YG8y1x+CbvqmHf9Qh
 lk1HFYSVqUCundTDg8qX7+GE9B3n8JMDFuZCryJo=
X-QQ-mid: zesmtpgz8t1797335044tf54178cb
X-QQ-Originating-IP: LWuE1Z2tHoYLDxVehxuP+xy8U4TQKj0YxhiIaM6JdHU=
Received: from [127.0.1.1] ( [61.154.14.86]) by bizesmtp.qq.com (ESMTP) with 
 id ; Tue, 15 Dec 2026 19:44:01 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 11356729195631804030
From: Chaoyi Chen <kernel@airkyi.com>
Date: Tue, 15 Dec 2026 19:44:01 +0800
Subject: [PATCH] drm/rockchip: vop2: Check dclk rate in
 vop2_crtc_atomic_check()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-vop2-check-dclk-v1-1-cf6c97d13d92@rock-chips.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMyw5AMBCF4VeRWWuijUt4FbHQMWUQpKWRiHdXb
 E7yLc5/gSPL5KCKLrDk2fG6BMg4AhzapSfBXTCoROVSyUz4dVMCB8JJdDiHMWlmtC4wKQnCa7N
 k+PyKdfPbHXok3N8M3PcD8bnQSXMAAAA=
X-Change-ID: 20261215-vop2-check-dclk-df45fbb7c09e
To: Sandy Huang <hjc@rock-chips.com>, 
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>, Damon Ding <damon.ding@rock-chips.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Chaoyi Chen <chaoyi.chen@rock-chips.com>
X-Mailer: b4 0.16.0
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:airkyi.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: Mv37UJ2TlOgQr5DZxQl5pl5lwaL87+WfdCBH2OvJcqqGISdUZsPXJ9Gb
 i0dcPD6hCsoYBJF/9ViZmrjD9GGI0QnwXE8bRK6yEI3uEVHYDSCc5p+SEAjjHtLZcpdJTtW
 harmHjHQ0iha0bG7XYmERUjw8oCVg5fGgIt/wpvRsHGuoBtWhXOKyPjQ9ilswrVFA2J3vLC
 k7X0s/ZJZn/c84Eh/z7mPWFtqyNbHgDdyto19hRGrlZA5J2ew+Jm0q7F3m+ALnFghEHAyFW
 bMa4XSFS3Ulqw8KPe4oc4uHTF6lbruH37WjpTeg2gCWmv0qZzOM3iVpkW0Wjesfynx17KgU
 +qRUEsC4J2TjUyQGKpdET3KC6ysQmATMlTA3qpKDedLOJMxHR+uEN1mn9b7PFRNoFhjkYx1
 6DMAv7Ei/gCzYvKt9AzgBZ704nur2+zMvJmNcghEUFVXa9B2GVFOdGwbesrZc4C8vzXrbyr
 DYx0YlY0REgA+t9zyoc+sdFt3S0JPugxcbbPNiS04Nuiy2MyvnWJJB/YUUlV12/WJoBXBjK
 0pCvxaoBmHy1lFowzRKAqvRX/TRt5eEuexhBoyerMHDd8x4PeXdtmDFrlR51eZ9d1s1omrE
 /q3JtpTvWfsjp0HW++yKAySk+K2QiA1sNExEVqd5ZdGQRndaMMsXhbHcFrlHmZ1uUsIfyE3
 EFDj+QoCRrQoehai5qCWOr6PNf88rMCX36BsL7BWkM/XMuwdecR4GDnkXFfWwJAO8IY4kNY
 ETt3uTXGcwa7SkHf2DaCzUCa/Dg5D1Ju7nTYZeWNqtFurTWl38/eY7hXfUjRaf7RCViF+GD
 qp70Kkja5CemhxqF7qXT0AMDLl0meibGR8u/L4axShD073vCMD3gtdkX6CisD5DujxXg/J9
 sWsFz2LhH0W84tZX36w+ugpdfiSlRqGl1VpBPYpcIHMHxCW/3ooExXYVMD2t8lqQK1EgTrw
 Zuv8tF9i/xhQ4Qa/7Qf5ZgvuFBfpie8aXwIxp+evB1KincpVZ3gnExJb26EtnpssJkwSZJ3
 IP0PxBfIlKpddqMjKsdCs8PeztNvUYDB78GgYHOsP1GLfYhuJc+zpKJi8F7TvE6eqAKr71D
 Q==
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
X-QQ-RECHKSPAM: 0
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chaoyi Chen <chaoyi.chen@rock-chips.com>

HDMI and DP generally require an accurate pixel clock, otherwise it
may cause display glitches.

Let's check it in vop2_crtc_atomic_check().

Signed-off-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>
---
 drivers/gpu/drm/rockchip/rockchip_drm_vop2.c | 29 ++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
index 76d151b8bc52..16c0e4ae24d1 100644
--- a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
+++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
@@ -2053,6 +2053,31 @@ static int vop2_crtc_atomic_check_gamma(struct vop2_video_port *vp,
 	return 0;
 }
 
+static int vop2_crtc_atomic_check_dclk(struct vop2_video_port *vp,
+					struct drm_crtc *crtc,
+					struct drm_atomic_commit *state,
+					struct drm_crtc_state *crtc_state)
+{
+	struct rockchip_crtc_state *vcstate = to_rockchip_crtc_state(crtc_state);
+	unsigned long request_rate, round_rate;
+
+	if (crtc_state->active &&
+	    drm_atomic_crtc_needs_modeset(crtc_state) &&
+	    (vcstate->output_type == DRM_MODE_CONNECTOR_HDMIA ||
+	     vcstate->output_type == DRM_MODE_CONNECTOR_DisplayPort)) {
+		request_rate = crtc_state->mode.clock;
+		round_rate = clk_round_rate(vp->dclk, request_rate * 1000) / 1000;
+		if (round_rate != request_rate) {
+			drm_err(vp->vop2->drm,
+				"round rate %lu is not equal to request rate %lu\n",
+				round_rate, request_rate);
+			return -EINVAL;
+		}
+	}
+
+	return 0;
+}
+
 static int vop2_crtc_atomic_check(struct drm_crtc *crtc,
 				  struct drm_atomic_commit *state)
 {
@@ -2062,6 +2087,10 @@ static int vop2_crtc_atomic_check(struct drm_crtc *crtc,
 	struct drm_crtc_state *crtc_state = drm_atomic_get_new_crtc_state(state, crtc);
 	int ret;
 
+	ret = vop2_crtc_atomic_check_dclk(vp, crtc, state, crtc_state);
+	if (ret)
+		return ret;
+
 	ret = vop2_crtc_atomic_check_gamma(vp, crtc, state, crtc_state);
 	if (ret)
 		return ret;

---
base-commit: a9083f011185065cf8a5118ee16750175cf130a3
change-id: 20261215-vop2-check-dclk-df45fbb7c09e

Best regards,
--  
Chaoyi Chen <chaoyi.chen@rock-chips.com>

