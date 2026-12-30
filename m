Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BF6B606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 10:48:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z4mt+qQB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7005910E050;
	Sat,  2 Jan 2027 10:47:58 +0000 (UTC)
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5172910EC6E
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 16:06:26 +0000 (UTC)
Received: by mail-dl1-f51.google.com with SMTP id
 a92af1059eb24-1d6231bbce7so2704574c88.0
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 08:06:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798646785; x=1799251585; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=90HQJU3AqStGWvRXNvgJ4UIXTDjtXXEE1G2N25PvBFA=;
 b=Z4mt+qQBAQIgFzelgTqfbvSMOxGVXB3Mc5+1HP03K+Orp+SgjT1CVYuG7QjFZyCMgm
 gHxbR78rlRY66v0K+yuwQ7fMmOh0dNpNFOuA0HMWeYV04EbekJBDrcXL2NpTd/qIcz6w
 O6Hb04wzbsEuUD18LgysSljGr/c9XwAUAooEjTuZZ+CcJpugMKh295jBzo25ak02eSZk
 B0DADGjAR3lMi9DuxLjodQxamOBMo1AzT9/ZTKLcvaFB0UNBLUIb1vYoF9MFwv0R0vW3
 KNTqV5XGloIS3iq1j3qOhZ34a8KhwYGqqoJHZ2O5wlkMahesk7GTCyH8vM+BOegCNjjt
 o4fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798646785; x=1799251585;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=90HQJU3AqStGWvRXNvgJ4UIXTDjtXXEE1G2N25PvBFA=;
 b=MpmDaNWUDhb2sS8+ta3rAMovdrVp4hUhtBGU4sXtkZUov9YQgJB0RdVsH1a6+7o0J7
 wuCCtK9y+gfk0V37xFZy0UtcUaLNiKkrJJRm+IMLsKlpy1FjlkaQ4c0OkVRtfaJZON4y
 QjvX7kPaPnL00MxTEgiDQMWuJB26L/4V73ppbEgYULmc/92PRldMGe1Fi6+YQW1uOK80
 F2958wx4T5ILXByYoUt1uIa7OO2yJ1EdQx8PU4MUXgiDDfpFi4nacKW2Gl4Pu6jJZCjS
 3gZ0oNoVFbIVse54MXIotOiMD1NXuRK9723bxpvv+ridcKMtXx3wuK+EwfskTBtIS5lr
 EqKg==
X-Forwarded-Encrypted: i=1;
 AL+hErEXO+7dtLAJwUfN1Xn/AgpIpBpbY5ophxye+e7mc3f794ETTAqidDetnuVcIN0pzhXbvrALNWYZVWc=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHCqH8vBqJGtVjwn5U8vbm6ve377wpEHDRwWrcXt3Ng16JIHkQz
 QKwr8tAAiHPo2pIxoqrfNg2FOcf3wr9dXepfjASYU8ObeLBqQqTnUiuK
X-Gm-Gg: AZFdTZf/Gapw9RMnRqKIOrzcnAYRLRFVueXvPnee0SugupvhbKtWMXI/Ii+C+2tOzd1
 TQI4gSxZuVjdqz8uJDibLtnre28QgL9r5Y7Wz+x7hCYh08U4xeIeTtYgNsyDnQjgpGXI/i0Yd2W
 kgrRQ1GpanB+j9m6jSPeBxrd8et/UpxG+cDxaA3aIp2fEN4/goT+5zakl/8A2D+VKGsWMFbU93j
 adkJcNGlApdSv8TS73y57/URv7PGjMXs115eftbmbEgRgxpTNk4o+gJrl2AYSkoCUSN1gQASapa
 FassRQ5GSzBumlbGDhdB2hPIolh0ihrmFHqxpeDc59kvug5R0BSDkIUZuYIPKtPAq4nZpQO1WlA
 kWiVl3GQL2QL1hmTk1wqUleskVTWFIN4oPnGCIu3KRew4Mls5+F+19vKDbACRBqaVWB8epW2Dk1
 zCfwLx1bl3Huod6PlnW18N9e1fyKI8hOqe5PsxDj2cnqbobo0eLgU/3v+6hCGwX3PT7K/EBWVAf
 UqMyTvp/JnMqur3aB2yBvMqYWd931CFIu9KDhtepkZ3A0wrh85AFwj7mTgjuYnHqSR3MyVAQvBz
 4sID9c8NH/dm2FSyO96eC9AUQSxMjtMKN7lbo2Z3McVzDdj1RX0qLAGu4SGC3IdBp0sALTdRgvx
 T+Blo4unocR/NqrDqj18Ex+D2Cx4e5/XkUwIhExua
X-Received: by 2002:a05:693c:41dc:10b0:38c:6400:f717 with SMTP id
 5a478bee46e88-38c6400f907mr25783689eec.6.1798646785306; 
 Wed, 30 Dec 2026 08:06:25 -0800 (PST)
Received: from JoaoMessiasEdge.venturus.local ([2804:6b00:319:df00::4a6])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d38c24cecsm45078748eec.10.2026.12.30.08.06.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 08:06:24 -0800 (PST)
From: =?UTF-8?q?Jo=C3=A3o=20Messias=20Lima=20Pereira?=
 <jmessiaslp856@gmail.com>
To: Lyude Paul <lyude@redhat.com>,
	Danilo Krummrich <dakr@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 nouveau@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 jmessiaslp856@gmail.com
Subject: [PATCH] drm/nouveau/disp: honour the display fuse on GB20x
Date: Wed, 30 Dec 2026 13:06:06 -0300
Message-ID: <20261230160606.27636-1-jmessiaslp856@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sat, 02 Jan 2027 10:47:58 +0000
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Before GH100, the devinit subdev reads NV_FUSE_STATUS_OPT_DISPLAY and
disables the display engine when display is fused off. GB20x has no
devinit subdev, so nothing checks the fuse and the display engine is
always created.

On a GB207 laptop GPU without display outputs (10de:2db8, PCI class
0302), GSP-RM halts during r535_disp_oneinit(). Every later RPC times
out and probe fails:

  nouveau 0000:01:00.0: NVIDIA GB207 (1b7000a1)
  nouveau 0000:01:00.0: gsp: RM version: 570.144
  nouveau 0000:01:00.0: gsp: intr 00000010
  nouveau 0000:01:00.0: disp: one-time init failed, -110
  nouveau 0000:01:00.0: probe with driver nouveau failed with error -110

The same GPU probes with nouveau.modeset=2, which never initialises the
display engine.

OpenRM reads this fuse on GB202, GB203, GB205, GB206 and GB207
(gpuFuseSupportsDisplay_GB100()), and does not initialise display when
bit 0 is set. Do the same in gb202_disp_new() and return -ENODEV, which
nvkm_device_ctor() treats as an absent engine. nouveau_display_create()
already handles a GPU without one. If the register cannot be read, keep
display enabled as before.

On the affected GPU the fuse reads 0x00000001. With this check, plus a
line to print the fuse value, nouveau probes with the default modeset
setting, and the GSP halt and RPC timeouts are gone. Suspend/resume and
GB20x GPUs with display enabled have not been tested.

An AI assistant, Claude (Anthropic), was used to analyse the failure,
compare nouveau with OpenRM, and write this patch and changelog.

Fixes: 284ad706ad2f ("drm/nouveau: add support for GB20x")
Link: https://gitlab.freedesktop.org/drm/nouveau/-/work_items/538
Signed-off-by: João Messias Lima Pereira <jmessiaslp856@gmail.com>
---
 .../gpu/drm/nouveau/nvkm/engine/disp/gb202.c  | 21 +++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gb202.c b/drivers/gpu/drm/nouveau/nvkm/engine/disp/gb202.c
index d036061..3b104f8 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gb202.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/gb202.c
@@ -183,9 +183,30 @@ gb202_gsp_disp = {
 	.gsp.hdmi_infoframe_vsi = gb202_sor_hdmi_infoframe_vsi,
 };
 
+/* NV_FUSE_STATUS_OPT_DISPLAY: bit 0 is set when display is fused off. */
+#define GB202_FUSE_STATUS_OPT_DISPLAY 0x820c04
+
+static bool
+gb202_disp_fused_off(struct nvkm_device *device)
+{
+	u32 fuse = nvkm_rd32(device, GB202_FUSE_STATUS_OPT_DISPLAY);
+
+	/* A failed read says nothing about the fuse, so keep display. */
+	if (fuse == 0xffffffff || (fuse & 0xfff00000) == 0xbad00000)
+		return false;
+
+	return fuse & 0x00000001;
+}
+
 int
 gb202_disp_new(struct nvkm_device *device, enum nvkm_subdev_type type, int inst,
 	       struct nvkm_disp **pdisp)
 {
+	/* GB20x has no devinit subdev to disable a fused-off display engine. */
+	if (gb202_disp_fused_off(device)) {
+		nvdev_debug(device, "display is fused off\n");
+		return -ENODEV;
+	}
+
 	return r535_disp_new(&gb202_gsp_disp, device, type, inst, pdisp);
 }
-- 
2.98.0

