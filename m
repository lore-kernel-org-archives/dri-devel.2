Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67D69606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 18:55:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Er061j2+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B228210F5CE;
	Mon,  7 Dec 2026 18:55:05 +0000 (UTC)
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 81E2410E638
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 18:54:59 +0000 (UTC)
Received: by mail-dl1-f44.google.com with SMTP id
 a92af1059eb24-1aefd1bf74aso111735c88.1
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 10:54:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796669699; x=1797274499; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zbttB2VdodsL8eVvqc0n1vNuTT35PP9xzS6dF8Z8S3c=;
 b=Er061j2+clH28eFckhXGf2qcC4DgiuKH66IvdZFAqg3ywDFP8ySR4IeYvPB8q4vQId
 Q8G5E3rKQijEZyQPhyoMZnK2dVpY9ARPb9DKIit8t7xZvoFYcoOHTALDOk0kqu4ESgi9
 znaX5F3oVZyLdFCW9taWKpHpnXsG/UZ08C6snT/WEzLQb2+Rumsq1xTRoY9pol05JIMA
 +5XcdVGoaXpuvcrDrdYx/DgK981qZLU2mHGto5VUcZlhoeIPX3kPKH5DCjlO5fUEQHpH
 sd0JacrgUjKRlsU1AwAuYkfZXAOD37KWN1SsZwpmHYzcNqUsmXgl9XxfaUMrj3wF03OU
 KS2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796669699; x=1797274499;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=zbttB2VdodsL8eVvqc0n1vNuTT35PP9xzS6dF8Z8S3c=;
 b=F1OIiSyR2bT7XNJCiXnV+C6XalmO0CTRU1gFR78fep5dYXvS3LEAi6mxhd38Hcek9B
 mCl4G8t3fAqrja91BUteSOzJSbv5FRuBfK1ePd/Gj0rIxHIlxlv3dSzMhsohBfx25RI8
 bjjv/SsIjcS6Jx2vutXXmiywGODCTsfAe0KY7KuwkxTeRLCdDSD5pYz9w/Zy3c4TPjUW
 hCzpVk3DLW5ohKthmfZ5Tn4G7E6xdgphUGYAfUq+cmgc4weGzpNQ31KyTtpI7uW+VoMu
 3lwbcXWfuzvicMKrZdjpsPfIQ8B6Tu4X75vHE3/iXGgEAzX99pfwMB7a6Aei1NedYlu4
 VINw==
X-Forwarded-Encrypted: i=1;
 AL+hErHGOxUL45DM5037yfCz1JQ849Fx8DieX3QxQe2gKAlfYUyBVTL4c2tL9TqtA1K9NzaJDs+Ry2ZNqL8=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/DWE3G8P5hxhfxljrnEKV69Ig0lIN7EeW5NjW49rkCzQS+cD4A
 /4drbPVBpIPMRlAptvXwzRcFObJA7hlaa3P2YKjdsmT4LkvFjw92EQB3
X-Gm-Gg: AZFdTZcw22Ai2HHPKBB79QnV1vOW0/GpT115MDrFI1aTsQBtR2cC/f6UPYPGMDjnHBS
 LFRgBVYguH33RP/m7KzF/f0kdIO0pdkGgNPHLdx+PZrlBuZiRhcUdBKlaE6OVjVoawJkGK6UydX
 kOIrgemeAAVYyk3IbK5T7pDGOA/ZejhgUbsOc+0sTn0/UhAn1tpVJ9kFHCupDtU8juJFXyOguqT
 Nx35MMXDCVmySXzptyDSYhmREjEUSqScMaOcK0rHTP4vFJ4eXKnWSczaJPMnbS6J2nfEgQGoYjP
 dgxvXaeFMQLlBScBqhRNzEggn+8s53mLNCnhTvUWw7wkfT0dIOf+hHghvjvM9SnBGEWSZf4jBA5
 n/kkEt53H6qOIhBd2M9kyLsX/KR7iqmIcze12/8Q4Jcn7o2XliTi6ToUzw42tfrGcNL3wa+iQ8m
 eV8gGkI0IbRtvlFse8gdV8VQiaqwmgXwW8LwqQX2kfE2IweWVqjZ66kMEVGuJ4EzDYuCqXSZbVw
 32rMbTiKPSALjz5oDy6HGzFIxvg5FAVeZTWx49s8uaIcg48fi4w0u47f99tsckYr8eeeOx6X8vq
 +u59ZE0mFZdd6VDYiVXi88khvxnN2L0i2Yj93mU=
X-Received: by 2002:a05:7023:e62:10b0:1ab:90a8:87a2 with SMTP id
 a92af1059eb24-1b5f3822d89mr295654c88.11.1796669698299; 
 Mon, 07 Dec 2026 10:54:58 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5d63d04e7sm37818840c88.1.2026.12.07.10.54.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 10:54:57 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: nouveau@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Cc: Danilo Krummrich <dakr@kernel.org>, Lyude Paul <lyude@redhat.com>,
 Dave Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Munique Feitoza <muniquefeitoz4@gmail.com>
Subject: [PATCH v13 1/2] drm/nouveau/nvif: add NVIF_HEAD_V0_STATE method for
 head timing readback
Date: Mon,  7 Dec 2026 15:54:47 -0300
Message-ID: <20261207185448.18860-2-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207185448.18860-1-muniquefeitoz4@gmail.com>
References: <20261207170313.11255-1-muniquefeitoz4@gmail.com>
 <20261207185448.18860-1-muniquefeitoz4@gmail.com>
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

Add NVIF_HEAD_V0_STATE and nvif_head_state() to expose the hardware head
timings and pixel clock already read by nvkm_head_func.state() to the
DRM client layer, together with the scanout structure (interlaced or
progressive), the sync polarities and the output pixel depth.

To make the readout usable without regressing runtime paths:
- split out a lightweight nvkm_head_func.timing() callback for
  nvkm_uhead_mthd_scanoutpos() so vblank hardirq only performs the
  existing raster timing BAR0 reads without extra clock/OR reads or
  64-bit divisions;
- widen nvkm_head_state.hz to 64 bits for Blackwell's 35-bit pixel
  clock, read the upper bits and ADJ1000DIV1001 in gb202_head_state(),
  and use div_u64() on it in nv50.c so 32-bit builds still link;
- apply ADJ1000DIV1001 only to custom pixel clocks in nv50, gf119 and
  gv100 head state, computing the clock and depth_valid in local
  variables before single stores so concurrent readers cannot race;
- decode the pixel clock MODE field (CLK_25/CLK_28/CLK_CUSTOM) on nv50
  and gf119, reporting 0 Hz for a head without a raster so that
  nv50_disp_super_2_1() keeps skipping PLL programming for it;
- read the interlaced state on all chips, and all valid PIXEL_DEPTH
  encodings and sync polarities on gf119 and later;
- expose sync polarities, pixel depth (with depth_valid so BPP_24_422
  and BPP_18_444NP are not confused with DEFAULT or 4:4:4), GSP-RM
  status, and a peek mode via nvif_outp_inherit_*() so callers can
  validate head/OR state before acquiring the IOR;
- guard nv50_disp_super_2_2_dp() against zero dp.nr/dp.bw and update
  ior->tmds.high_speed for single-link SCDC-capable TMDS outputs in
  nv50_disp_super_2_2() so Supervisor 2 handles inherited modes;
- drop the spurious WARN_ON(1) on valid PIXEL_DEPTH encodings that can
  be seen when reading back firmware state.

Signed-off-by: Munique Feitoza <muniquefeitoz4@gmail.com>
---
 drivers/gpu/drm/nouveau/dispnv50/disp.c       | 13 ++-
 drivers/gpu/drm/nouveau/include/nvif/head.h   | 19 +++++
 drivers/gpu/drm/nouveau/include/nvif/if0012.h |  7 ++
 drivers/gpu/drm/nouveau/include/nvif/if0013.h | 23 ++++++
 drivers/gpu/drm/nouveau/include/nvif/outp.h   | 22 +++++-
 drivers/gpu/drm/nouveau/nvif/head.c           | 30 +++++++
 drivers/gpu/drm/nouveau/nvif/outp.c           | 39 ++++++---
 .../gpu/drm/nouveau/nvkm/engine/disp/g94.c    | 11 +++
 .../gpu/drm/nouveau/nvkm/engine/disp/gb202.c  | 44 +++++++----
 .../gpu/drm/nouveau/nvkm/engine/disp/gf119.c  | 41 +++++++---
 .../gpu/drm/nouveau/nvkm/engine/disp/gv100.c  | 40 +++++++---
 .../gpu/drm/nouveau/nvkm/engine/disp/head.h   | 63 ++++++++++++++-
 .../gpu/drm/nouveau/nvkm/engine/disp/ior.h    |  5 ++
 .../gpu/drm/nouveau/nvkm/engine/disp/nv50.c   | 79 ++++++++++++++++---
 .../gpu/drm/nouveau/nvkm/engine/disp/outp.c   |  4 +-
 .../gpu/drm/nouveau/nvkm/engine/disp/outp.h   |  4 +-
 .../gpu/drm/nouveau/nvkm/engine/disp/tu102.c  |  1 +
 .../gpu/drm/nouveau/nvkm/engine/disp/uhead.c  | 36 ++++++++-
 .../gpu/drm/nouveau/nvkm/engine/disp/uoutp.c  | 18 ++++-
 .../nouveau/nvkm/subdev/gsp/rm/r535/disp.c    |  5 +-
 20 files changed, 422 insertions(+), 82 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/dispnv50/disp.c b/drivers/gpu/drm/nouveau/dispnv50/disp.c
index e91130f93db670..5a8dbd5c73317b 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/disp.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/disp.c
@@ -2695,22 +2695,27 @@ nv50_display_read_hw_or_state(struct drm_device *dev, struct nv50_disp *disp,
 	struct nv50_head_atom *armh;
 	const u32 encoder_mask = drm_encoder_mask(&outp->base.base);
 	bool found_conn = false, found_head = false;
+	struct nvif_outp_inherit_info info;
 	u8 proto;
 	int head_idx;
 	int ret;
 
 	switch (outp->dcb->type) {
 	case DCB_OUTPUT_TMDS:
-		ret = nvif_outp_inherit_tmds(&outp->outp, &proto);
+		ret = nvif_outp_inherit_tmds(&outp->outp, false, &info);
+		proto = info.proto;
 		break;
 	case DCB_OUTPUT_DP:
-		ret = nvif_outp_inherit_dp(&outp->outp, &proto);
+		ret = nvif_outp_inherit_dp(&outp->outp, false, &info);
+		proto = info.proto;
 		break;
 	case DCB_OUTPUT_LVDS:
-		ret = nvif_outp_inherit_lvds(&outp->outp, &proto);
+		ret = nvif_outp_inherit_lvds(&outp->outp, false, &info);
+		proto = info.proto;
 		break;
 	case DCB_OUTPUT_ANALOG:
-		ret = nvif_outp_inherit_rgb_crt(&outp->outp, &proto);
+		ret = nvif_outp_inherit_rgb_crt(&outp->outp, false, &info);
+		proto = info.proto;
 		break;
 	default:
 		drm_dbg_kms(dev, "Readback for %s not implemented yet, skipping\n",
diff --git a/drivers/gpu/drm/nouveau/include/nvif/head.h b/drivers/gpu/drm/nouveau/include/nvif/head.h
index 3ec36999e9560d..5f0ce740b88644 100644
--- a/drivers/gpu/drm/nouveau/include/nvif/head.h
+++ b/drivers/gpu/drm/nouveau/include/nvif/head.h
@@ -18,6 +18,25 @@ nvif_head_id(struct nvif_head *head)
 	return head->object.handle;
 }
 
+struct nvif_head_state {
+	u64 hz;
+	u16 htotal;
+	u16 hsynce;
+	u16 hblanke;
+	u16 hblanks;
+	u16 vtotal;
+	u16 vsynce;
+	u16 vblanke;
+	u16 vblanks;
+	bool interlaced;
+	bool sync_valid;
+	bool nhsync;
+	bool nvsync;
+	u8 depth;
+	bool depth_valid;
+};
+
+int nvif_head_state(struct nvif_head *head, struct nvif_head_state *state);
 int nvif_head_vblank_event_ctor(struct nvif_head *, const char *name, nvif_event_func, bool wait,
 				struct nvif_event *);
 #endif
diff --git a/drivers/gpu/drm/nouveau/include/nvif/if0012.h b/drivers/gpu/drm/nouveau/include/nvif/if0012.h
index bde9bfae8d11f4..3c4b32af160ed0 100644
--- a/drivers/gpu/drm/nouveau/include/nvif/if0012.h
+++ b/drivers/gpu/drm/nouveau/include/nvif/if0012.h
@@ -129,6 +129,13 @@ union nvif_outp_inherit_args {
 		__u8 or;
 		__u8 link;
 		__u8 head;
+		__u8 peek;
+		__u8 sync_valid;
+		__u8 nhsync;
+		__u8 nvsync;
+		__u8 depth;
+		__u8 depth_valid;
+		__u8 gsp;
 		union {
 			struct {
 				// TODO: Figure out padding, and whether we even want this field
diff --git a/drivers/gpu/drm/nouveau/include/nvif/if0013.h b/drivers/gpu/drm/nouveau/include/nvif/if0013.h
index 6756c7467ae4ef..7f6c319b388189 100644
--- a/drivers/gpu/drm/nouveau/include/nvif/if0013.h
+++ b/drivers/gpu/drm/nouveau/include/nvif/if0013.h
@@ -16,6 +16,7 @@ union nvif_head_event_args {
 };
 
 #define NVIF_HEAD_V0_SCANOUTPOS 0x00
+#define NVIF_HEAD_V0_STATE      0x01
 
 union nvif_head_scanoutpos_args {
 	struct nvif_head_scanoutpos_v0 {
@@ -32,4 +33,26 @@ union nvif_head_scanoutpos_args {
 		__u16 hline;
 	} v0;
 };
+
+union nvif_head_state_args {
+	struct nvif_head_state_v0 {
+		__u8  version;
+		__u8  interlaced;
+		__u8  sync_valid;
+		__u8  nhsync;
+		__u8  nvsync;
+		__u8  depth;
+		__u8  depth_valid;
+		__u8  pad07;
+		__u64 hz;
+		__u16 htotal;
+		__u16 hsynce;
+		__u16 hblanke;
+		__u16 hblanks;
+		__u16 vtotal;
+		__u16 vsynce;
+		__u16 vblanke;
+		__u16 vblanks;
+	} v0;
+};
 #endif
diff --git a/drivers/gpu/drm/nouveau/include/nvif/outp.h b/drivers/gpu/drm/nouveau/include/nvif/outp.h
index bc122a5ba7df78..5ebd4548f43224 100644
--- a/drivers/gpu/drm/nouveau/include/nvif/outp.h
+++ b/drivers/gpu/drm/nouveau/include/nvif/outp.h
@@ -71,10 +71,24 @@ int nvif_outp_load_detect(struct nvif_outp *, u32 loadval);
 int nvif_outp_acquire_dac(struct nvif_outp *);
 int nvif_outp_acquire_sor(struct nvif_outp *, bool hda);
 int nvif_outp_acquire_pior(struct nvif_outp *);
-int nvif_outp_inherit_rgb_crt(struct nvif_outp *outp, u8 *proto_out);
-int nvif_outp_inherit_lvds(struct nvif_outp *outp, u8 *proto_out);
-int nvif_outp_inherit_tmds(struct nvif_outp *outp, u8 *proto_out);
-int nvif_outp_inherit_dp(struct nvif_outp *outp, u8 *proto_out);
+struct nvif_outp_inherit_info {
+	u8 proto;
+	bool sync_valid;
+	bool nhsync;
+	bool nvsync;
+	u8 depth;
+	bool depth_valid;
+	bool gsp;
+};
+
+int nvif_outp_inherit_rgb_crt(struct nvif_outp *outp, bool peek,
+			      struct nvif_outp_inherit_info *info);
+int nvif_outp_inherit_lvds(struct nvif_outp *outp, bool peek,
+			   struct nvif_outp_inherit_info *info);
+int nvif_outp_inherit_tmds(struct nvif_outp *outp, bool peek,
+			   struct nvif_outp_inherit_info *info);
+int nvif_outp_inherit_dp(struct nvif_outp *outp, bool peek,
+			 struct nvif_outp_inherit_info *info);
 
 void nvif_outp_release(struct nvif_outp *);
 
diff --git a/drivers/gpu/drm/nouveau/nvif/head.c b/drivers/gpu/drm/nouveau/nvif/head.c
index f00e01d232db43..c2b4ca699a2eaf 100644
--- a/drivers/gpu/drm/nouveau/nvif/head.c
+++ b/drivers/gpu/drm/nouveau/nvif/head.c
@@ -26,6 +26,36 @@
 #include <nvif/class.h>
 #include <nvif/if0013.h>
 
+int
+nvif_head_state(struct nvif_head *head, struct nvif_head_state *state)
+{
+	struct nvif_head_state_v0 args;
+	int ret;
+
+	args.version = 0;
+
+	ret = nvif_object_mthd(&head->object, NVIF_HEAD_V0_STATE, &args, sizeof(args));
+	if (ret)
+		return ret;
+
+	state->hz      = args.hz;
+	state->htotal  = args.htotal;
+	state->hsynce  = args.hsynce;
+	state->hblanke = args.hblanke;
+	state->hblanks = args.hblanks;
+	state->vtotal  = args.vtotal;
+	state->vsynce  = args.vsynce;
+	state->vblanke = args.vblanke;
+	state->vblanks = args.vblanks;
+	state->interlaced = args.interlaced;
+	state->sync_valid = args.sync_valid;
+	state->nhsync = args.nhsync;
+	state->nvsync = args.nvsync;
+	state->depth = args.depth;
+	state->depth_valid = args.depth_valid;
+	return 0;
+}
+
 int
 nvif_head_vblank_event_ctor(struct nvif_head *head, const char *name, nvif_event_func func,
 			    bool wait, struct nvif_event *event)
diff --git a/drivers/gpu/drm/nouveau/nvif/outp.c b/drivers/gpu/drm/nouveau/nvif/outp.c
index 8cf4775a0a1eb5..8676bfae104382 100644
--- a/drivers/gpu/drm/nouveau/nvif/outp.c
+++ b/drivers/gpu/drm/nouveau/nvif/outp.c
@@ -352,54 +352,66 @@ nvif_outp_acquire_dac(struct nvif_outp *outp)
 
 static int
 nvif_outp_inherit(struct nvif_outp *outp,
-		  u8 proto,
+		  u8 proto, bool peek,
 		  struct nvif_outp_inherit_v0 *args,
-		  u8 *proto_out)
+		  struct nvif_outp_inherit_info *info)
 {
 	int ret;
 
 	args->version = 0;
 	args->proto = proto;
+	args->peek = peek;
 
 	ret = nvif_mthd(&outp->object, NVIF_OUTP_V0_INHERIT, args, sizeof(*args));
 	if (ret)
 		return ret;
 
-	outp->or.id = args->or;
-	outp->or.link = args->link;
-	*proto_out = args->proto;
+	if (!peek) {
+		outp->or.id = args->or;
+		outp->or.link = args->link;
+	}
+	info->proto = args->proto;
+	info->sync_valid = args->sync_valid;
+	info->nhsync = args->nhsync;
+	info->nvsync = args->nvsync;
+	info->depth = args->depth;
+	info->depth_valid = args->depth_valid;
+	info->gsp = args->gsp;
 	return 0;
 }
 
 int
-nvif_outp_inherit_lvds(struct nvif_outp *outp, u8 *proto_out)
+nvif_outp_inherit_lvds(struct nvif_outp *outp, bool peek,
+		       struct nvif_outp_inherit_info *info)
 {
 	struct nvif_outp_inherit_v0 args;
 	int ret;
 
-	ret = nvif_outp_inherit(outp, NVIF_OUTP_INHERIT_V0_LVDS, &args, proto_out);
+	ret = nvif_outp_inherit(outp, NVIF_OUTP_INHERIT_V0_LVDS, peek, &args, info);
 	NVIF_ERRON(ret && ret != -ENODEV, &outp->object, "[INHERIT proto:LVDS] ret:%d", ret);
 	return ret ?: args.head;
 }
 
 int
-nvif_outp_inherit_tmds(struct nvif_outp *outp, u8 *proto_out)
+nvif_outp_inherit_tmds(struct nvif_outp *outp, bool peek,
+		       struct nvif_outp_inherit_info *info)
 {
 	struct nvif_outp_inherit_v0 args;
 	int ret;
 
-	ret = nvif_outp_inherit(outp, NVIF_OUTP_INHERIT_V0_TMDS, &args, proto_out);
+	ret = nvif_outp_inherit(outp, NVIF_OUTP_INHERIT_V0_TMDS, peek, &args, info);
 	NVIF_ERRON(ret && ret != -ENODEV, &outp->object, "[INHERIT proto:TMDS] ret:%d", ret);
 	return ret ?: args.head;
 }
 
 int
-nvif_outp_inherit_dp(struct nvif_outp *outp, u8 *proto_out)
+nvif_outp_inherit_dp(struct nvif_outp *outp, bool peek,
+		     struct nvif_outp_inherit_info *info)
 {
 	struct nvif_outp_inherit_v0 args;
 	int ret;
 
-	ret = nvif_outp_inherit(outp, NVIF_OUTP_INHERIT_V0_DP, &args, proto_out);
+	ret = nvif_outp_inherit(outp, NVIF_OUTP_INHERIT_V0_DP, peek, &args, info);
 	NVIF_ERRON(ret && ret != -ENODEV, &outp->object, "[INHERIT proto:DP] ret:%d", ret);
 
 	// TODO: Get current link info
@@ -408,12 +420,13 @@ nvif_outp_inherit_dp(struct nvif_outp *outp, u8 *proto_out)
 }
 
 int
-nvif_outp_inherit_rgb_crt(struct nvif_outp *outp, u8 *proto_out)
+nvif_outp_inherit_rgb_crt(struct nvif_outp *outp, bool peek,
+			  struct nvif_outp_inherit_info *info)
 {
 	struct nvif_outp_inherit_v0 args;
 	int ret;
 
-	ret = nvif_outp_inherit(outp, NVIF_OUTP_INHERIT_V0_RGB_CRT, &args, proto_out);
+	ret = nvif_outp_inherit(outp, NVIF_OUTP_INHERIT_V0_RGB_CRT, peek, &args, info);
 	NVIF_ERRON(ret && ret != -ENODEV, &outp->object, "[INHERIT proto:RGB_CRT] ret:%d", ret);
 	return ret ?: args.head;
 }
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/g94.c b/drivers/gpu/drm/nouveau/nvkm/engine/disp/g94.c
index 843a2661ce9d8e..37043a7f8d787f 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/g94.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/g94.c
@@ -285,6 +285,17 @@ g94_sor_state(struct nvkm_ior *sor, struct nvkm_ior_state *state)
 	}
 
 	state->head = ctrl & 0x00000003;
+	state->sync_valid = true;
+	state->nhsync = !!(ctrl & BIT(12));
+	state->nvsync = !!(ctrl & BIT(13));
+	{
+		u8 depth;
+		bool valid;
+
+		nvkm_ior_state_depth(ctrl, &depth, &valid);
+		state->depth = depth;
+		state->depth_valid = valid;
+	}
 	nv50_pior_depth(sor, state, ctrl);
 }
 
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gb202.c b/drivers/gpu/drm/nouveau/nvkm/engine/disp/gb202.c
index d0360610f9fad3..4748e17897b0c7 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gb202.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/gb202.c
@@ -88,7 +88,7 @@ gb202_sor_hdmi_gcp(struct nvkm_ior *sor, int head, bool enable)
  * heads 0x800 apart (see NVCA7D_HEAD_SET_*(a) in clca7d.h).
  */
 static void
-gb202_head_state(struct nvkm_head *head, struct nvkm_head_state *state)
+gb202_head_timing(struct nvkm_head *head, struct nvkm_head_state *state)
 {
 	struct nvkm_device *device = head->disp->engine.subdev.device;
 	const u32 hoff = (state == &head->arm) * 0x8000 + head->id * 0x800;
@@ -106,21 +106,36 @@ gb202_head_state(struct nvkm_head *head, struct nvkm_head_state *state)
 	data = nvkm_rd32(device, 0x682070 + hoff);
 	state->vblanks = (data & 0xffff0000) >> 16;
 	state->hblanks = (data & 0x0000ffff);
-	/* Bit 31 is ADJ1000DIV1001, not a HERTZ bit. We don't have enough bits
-	 * to add the full clock in hz on Blackwell (35 bits), but state->hz
-	 * is unused and obsolete under GSP so this is fine.
-	 */
-	state->hz = nvkm_rd32(device, 0x68200c + hoff) & 0x7fffffff;
+}
+
+static void
+gb202_head_state(struct nvkm_head *head, struct nvkm_head_state *state)
+{
+	struct nvkm_device *device = head->disp->engine.subdev.device;
+	const u32 hoff = (state == &head->arm) * 0x8000 + head->id * 0x800;
+	u32 data, lo, hi;
+	u64 hz;
+
+	gb202_head_timing(head, state);
+	state->interlaced = (nvkm_rd32(device, 0x682008 + hoff) & 0x3) == 1;
+	lo = nvkm_rd32(device, 0x68200c + hoff);
+	hi = nvkm_rd32(device, 0x6820c0 + hoff);
+	hz = (u64)(hi & 0xf) << 31 | (lo & 0x7fffffff);
+	if (lo & BIT(31))
+		hz = DIV_ROUND_CLOSEST_ULL(hz * 1000, 1001);
+	state->hz = hz;
 
 	data = nvkm_rd32(device, 0x682004 + hoff);
-	switch ((data & 0x000000f0) >> 4) {
-	case 5: state->or.depth = 30; break;
-	case 4: state->or.depth = 24; break;
-	case 1: state->or.depth = 18; break;
-	default:
-		state->or.depth = 18;
-		WARN_ON(1);
-		break;
+	state->or.sync_valid = true;
+	state->or.nhsync = !!(data & 0x00000004);
+	state->or.nvsync = !!(data & 0x00000008);
+	{
+		u32 enc = (data & 0x000000f0) >> 4;
+		u8 depth = enc <= 8 ? nvkm_disp_pixel_depth(enc + 1) :
+			   enc == 9 ? 16 : enc == 10 ? 18 : 0;
+
+		state->or.depth = (enc == 3 || enc == 10) ? 0 : depth ?: 18;
+		state->or.depth_valid = !!depth;
 	}
 }
 
@@ -160,6 +175,7 @@ gb202_disp_intr(struct nvkm_inth *inth)
 
 static const struct nvkm_head_func
 gb202_gsp_head = {
+	.timing = gb202_head_timing,
 	.state = gb202_head_state,
 	.rgpos = gv100_head_rgpos,
 	.vblank_get = gb202_head_vblank_get,
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gf119.c b/drivers/gpu/drm/nouveau/nvkm/engine/disp/gf119.c
index 83a1323600ae78..7b6804ed6ca4d6 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gf119.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/gf119.c
@@ -420,7 +420,7 @@ gf119_head_rgclk(struct nvkm_head *head, int div)
 }
 
 static void
-gf119_head_state(struct nvkm_head *head, struct nvkm_head_state *state)
+gf119_head_timing(struct nvkm_head *head, struct nvkm_head_state *state)
 {
 	struct nvkm_device *device = head->disp->engine.subdev.device;
 	const u32 hoff = (state == &head->asy) * 0x20000 + head->id * 0x300;
@@ -438,23 +438,42 @@ gf119_head_state(struct nvkm_head *head, struct nvkm_head_state *state)
 	data = nvkm_rd32(device, 0x640420 + hoff);
 	state->vblanks = (data & 0xffff0000) >> 16;
 	state->hblanks = (data & 0x0000ffff);
-	state->hz = nvkm_rd32(device, 0x640450 + hoff);
+}
+
+static void
+gf119_head_state(struct nvkm_head *head, struct nvkm_head_state *state)
+{
+	struct nvkm_device *device = head->disp->engine.subdev.device;
+	const u32 hoff = (state == &head->asy) * 0x20000 + head->id * 0x300;
+	u32 data, mode;
+	u64 hz;
+
+	gf119_head_timing(head, state);
+	state->interlaced = (nvkm_rd32(device, 0x640408 + hoff) & 0x1) == 1;
+	data = nvkm_rd32(device, 0x640454 + hoff);
+	mode = (data & 0x00300000) >> 20;
+	data = nvkm_rd32(device, 0x640450 + hoff);
+	hz = data & 0x7fffffff;
+	if (data & BIT(31))
+		hz = DIV_ROUND_CLOSEST_ULL(hz * 1000, 1001);
+	state->hz = nvkm_head_clk_hz(state, mode, hz);
 
 	data = nvkm_rd32(device, 0x640404 + hoff);
-	switch ((data & 0x000003c0) >> 6) {
-	case 6: state->or.depth = 30; break;
-	case 5: state->or.depth = 24; break;
-	case 2: state->or.depth = 18; break;
-	case 0: state->or.depth = 18; break; /*XXX: "default" */
-	default:
-		state->or.depth = 18;
-		WARN_ON(1);
-		break;
+	state->or.sync_valid = true;
+	state->or.nhsync = !!(data & 0x00000008);
+	state->or.nvsync = !!(data & 0x00000010);
+	{
+		u32 enc = (data & 0x000003c0) >> 6;
+		u8 depth = nvkm_disp_pixel_depth(enc);
+
+		state->or.depth = enc == 4 ? 0 : depth ?: 18;
+		state->or.depth_valid = !!depth;
 	}
 }
 
 static const struct nvkm_head_func
 gf119_head = {
+	.timing = gf119_head_timing,
 	.state = gf119_head_state,
 	.rgpos = nv50_head_rgpos,
 	.rgclk = gf119_head_rgclk,
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gv100.c b/drivers/gpu/drm/nouveau/nvkm/engine/disp/gv100.c
index 0608266188d3ea..2a00539e6f7679 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gv100.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/gv100.c
@@ -264,7 +264,7 @@ gv100_head_rgpos(struct nvkm_head *head, u16 *hline, u16 *vline)
 }
 
 void
-gv100_head_state(struct nvkm_head *head, struct nvkm_head_state *state)
+gv100_head_timing(struct nvkm_head *head, struct nvkm_head_state *state)
 {
 	struct nvkm_device *device = head->disp->engine.subdev.device;
 	const u32 hoff = (state == &head->arm) * 0x8000 + head->id * 0x400;
@@ -282,22 +282,42 @@ gv100_head_state(struct nvkm_head *head, struct nvkm_head_state *state)
 	data = nvkm_rd32(device, 0x682070 + hoff);
 	state->vblanks = (data & 0xffff0000) >> 16;
 	state->hblanks = (data & 0x0000ffff);
-	state->hz = nvkm_rd32(device, 0x68200c + hoff);
+}
+
+void
+gv100_head_state(struct nvkm_head *head, struct nvkm_head_state *state)
+{
+	struct nvkm_device *device = head->disp->engine.subdev.device;
+	const u32 hoff = (state == &head->arm) * 0x8000 + head->id * 0x400;
+	u32 data;
+
+	gv100_head_timing(head, state);
+	state->interlaced = (nvkm_rd32(device, 0x682008 + hoff) & 0x3) == 1;
+	data = nvkm_rd32(device, 0x68200c + hoff);
+	{
+		u64 hz = data & 0x7fffffff;
+
+		if (data & BIT(31))
+			hz = DIV_ROUND_CLOSEST_ULL(hz * 1000, 1001);
+		state->hz = hz;
+	}
 
 	data = nvkm_rd32(device, 0x682004 + hoff);
-	switch ((data & 0x000000f0) >> 4) {
-	case 5: state->or.depth = 30; break;
-	case 4: state->or.depth = 24; break;
-	case 1: state->or.depth = 18; break;
-	default:
-		state->or.depth = 18;
-		WARN_ON(1);
-		break;
+	state->or.sync_valid = true;
+	state->or.nhsync = !!(data & 0x00000004);
+	state->or.nvsync = !!(data & 0x00000008);
+	{
+		u32 enc = (data & 0x000000f0) >> 4;
+		u8 depth = enc <= 8 ? nvkm_disp_pixel_depth(enc + 1) : 0;
+
+		state->or.depth = enc == 3 ? 0 : depth ?: 18;
+		state->or.depth_valid = !!depth;
 	}
 }
 
 static const struct nvkm_head_func
 gv100_head = {
+	.timing = gv100_head_timing,
 	.state = gv100_head_state,
 	.rgpos = gv100_head_rgpos,
 	.rgclk = gf119_head_rgclk,
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/head.h b/drivers/gpu/drm/nouveau/nvkm/engine/disp/head.h
index 5976498da90947..a846931e5436da 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/head.h
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/head.h
@@ -20,11 +20,18 @@ struct nvkm_head {
 		u16 vsynce;
 		u16 vblanke;
 		u16 vblanks;
-		u32 hz;
+		u64 hz;
+		bool interlaced;
 
-		/* Prior to GF119, these are set by the OR. */
+		/* Prior to GF119, these are set by the OR and are not read
+		 * back by head->func->state(); they are left zeroed.
+		 */
 		struct {
 			u8 depth;
+			bool depth_valid;
+			bool sync_valid;
+			bool nhsync;
+			bool nvsync;
 		} or;
 	} arm, asy;
 
@@ -36,6 +43,7 @@ void nvkm_head_del(struct nvkm_head **);
 struct nvkm_head *nvkm_head_find(struct nvkm_disp *, int id);
 
 struct nvkm_head_func {
+	void (*timing)(struct nvkm_head *head, struct nvkm_head_state *state);
 	void (*state)(struct nvkm_head *, struct nvkm_head_state *);
 	void (*rgpos)(struct nvkm_head *, u16 *hline, u16 *vline);
 	void (*rgclk)(struct nvkm_head *, int div);
@@ -43,6 +51,56 @@ struct nvkm_head_func {
 	void (*vblank_put)(struct nvkm_head *);
 };
 
+/* The pixel clock MODE field selects CLK_25 (0), CLK_28 (1) or CLK_CUSTOM (2).
+ * The fixed VGA presets make the FREQUENCY field meaningless.  A head without
+ * a raster (htotal or vtotal of zero) is inactive, so report 0 Hz for it
+ * rather than a preset, as nv50_disp_super_2_1() relies on that.
+ * Must be called after htotal and vtotal have been read into @state.
+ * @custom_hz is the decoded FREQUENCY field, used for CLK_CUSTOM.
+ */
+static inline u64
+nvkm_head_clk_hz(const struct nvkm_head_state *state, u32 mode, u64 custom_hz)
+{
+	const bool active = state->htotal && state->vtotal;
+
+	switch (mode) {
+	case 0:
+		return active ? 25175000 : 0;
+	case 1:
+		return active ? 28322000 : 0;
+	default:
+		return custom_hz;
+	}
+}
+
+static inline u8
+nvkm_disp_pixel_depth(u32 enc)
+{
+	static const u8 depths[] = {
+		[1] = 16,
+		[2] = 18,
+		[3] = 20,
+		[4] = 24,
+		[5] = 24,
+		[6] = 30,
+		[7] = 32,
+		[8] = 36,
+		[9] = 48,
+	};
+
+	return enc < ARRAY_SIZE(depths) ? depths[enc] : 0;
+}
+
+static inline void
+nvkm_ior_state_depth(u32 ctrl, u8 *depth_out, bool *valid_out)
+{
+	u32 enc = (ctrl & 0x000f0000) >> 16;
+	u8 depth = nvkm_disp_pixel_depth(enc);
+
+	*depth_out = enc == 4 ? 0 : depth;
+	*valid_out = !!depth || enc > 9;
+}
+
 int nv50_head_cnt(struct nvkm_disp *, unsigned long *);
 int nv50_head_new(struct nvkm_disp *, int id);
 void nv50_head_rgpos(struct nvkm_head *, u16 *, u16 *);
@@ -53,6 +111,7 @@ void gf119_head_rgclk(struct nvkm_head *, int);
 
 int gv100_head_cnt(struct nvkm_disp *, unsigned long *);
 int gv100_head_new(struct nvkm_disp *, int id);
+void gv100_head_timing(struct nvkm_head *head, struct nvkm_head_state *state);
 void gv100_head_state(struct nvkm_head *head, struct nvkm_head_state *state);
 void gv100_head_rgpos(struct nvkm_head *head, u16 *hline, u16 *vline);
 
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/ior.h b/drivers/gpu/drm/nouveau/nvkm/engine/disp/ior.h
index 5d682a774f2dd3..300c29e1568b0b 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/ior.h
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/ior.h
@@ -33,6 +33,11 @@ struct nvkm_ior {
 		} proto:3;
 		unsigned link:2;
 		unsigned head:8;
+		bool sync_valid:1;
+		bool nhsync:1;
+		bool nvsync:1;
+		bool depth_valid:1;
+		u8 depth;
 	} arm, asy;
 
 	/* Armed DP state. */
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/nv50.c b/drivers/gpu/drm/nouveau/nvkm/engine/disp/nv50.c
index 03a5f88a4b993c..9ab707c9979c9a 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/nv50.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/nv50.c
@@ -101,15 +101,15 @@ nv50_pior_depth(struct nvkm_ior *ior, struct nvkm_ior_state *state, u32 ctrl)
 
 		if (!WARN_ON(!head)) {
 			struct nvkm_head_state *state = &head->asy;
-			switch ((ctrl & 0x000f0000) >> 16) {
-			case 6: state->or.depth = 30; break;
-			case 5: state->or.depth = 24; break;
-			case 2: state->or.depth = 18; break;
-			case 0: state->or.depth = 18; break; /*XXX*/
-			default:
+			u8 depth = nvkm_disp_pixel_depth((ctrl & 0x000f0000) >> 16);
+
+			if (depth) {
+				state->or.depth = depth;
+			} else if ((ctrl & 0x000f0000) == 0) {
+				state->or.depth = 18; /*XXX*/
+			} else {
 				state->or.depth = 18;
 				WARN_ON(1);
-				break;
 			}
 		}
 	}
@@ -132,6 +132,17 @@ nv50_pior_state(struct nvkm_ior *pior, struct nvkm_ior_state *state)
 	}
 
 	state->head = ctrl & 0x00000003;
+	state->sync_valid = true;
+	state->nhsync = !!(ctrl & BIT(12));
+	state->nvsync = !!(ctrl & BIT(13));
+	{
+		u8 depth;
+		bool valid;
+
+		nvkm_ior_state_depth(ctrl, &depth, &valid);
+		state->depth = depth;
+		state->depth_valid = valid;
+	}
 	nv50_pior_depth(pior, state, ctrl);
 }
 
@@ -246,6 +257,17 @@ nv50_sor_state(struct nvkm_ior *sor, struct nvkm_ior_state *state)
 	}
 
 	state->head = ctrl & 0x00000003;
+	state->sync_valid = true;
+	state->nhsync = !!(ctrl & BIT(12));
+	state->nvsync = !!(ctrl & BIT(13));
+	{
+		u8 depth;
+		bool valid;
+
+		nvkm_ior_state_depth(ctrl, &depth, &valid);
+		state->depth = depth;
+		state->depth_valid = valid;
+	}
 }
 
 static const struct nvkm_ior_func
@@ -342,6 +364,13 @@ nv50_dac_state(struct nvkm_ior *dac, struct nvkm_ior_state *state)
 	}
 
 	state->head = ctrl & 0x00000003;
+	{
+		u32 pol = nvkm_rd32(device, 0x610bdc + coff);
+
+		state->sync_valid = true;
+		state->nhsync = !!(pol & BIT(0));
+		state->nvsync = !!(pol & BIT(1));
+	}
 }
 
 static const struct nvkm_ior_func
@@ -403,7 +432,7 @@ nv50_head_rgpos(struct nvkm_head *head, u16 *hline, u16 *vline)
 }
 
 static void
-nv50_head_state(struct nvkm_head *head, struct nvkm_head_state *state)
+nv50_head_timing(struct nvkm_head *head, struct nvkm_head_state *state)
 {
 	struct nvkm_device *device = head->disp->engine.subdev.device;
 	const u32 hoff = head->id * 0x540 + (state == &head->arm) * 4;
@@ -421,11 +450,29 @@ nv50_head_state(struct nvkm_head *head, struct nvkm_head_state *state)
 	data = nvkm_rd32(device, 0x610b00 + hoff);
 	state->vsynce = (data & 0xffff0000) >> 16;
 	state->hsynce = (data & 0x0000ffff);
-	state->hz = (nvkm_rd32(device, 0x610ad0 + hoff) & 0x003fffff) * 1000;
+}
+
+static void
+nv50_head_state(struct nvkm_head *head, struct nvkm_head_state *state)
+{
+	struct nvkm_device *device = head->disp->engine.subdev.device;
+	const u32 hoff = head->id * 0x540 + (state == &head->arm) * 4;
+	u32 data;
+	u64 hz;
+
+	nv50_head_timing(head, state);
+	data = nvkm_rd32(device, 0x610a48 + hoff);
+	state->interlaced = ((data >> 1) & 0x3) == 1;
+	data = nvkm_rd32(device, 0x610ad0 + hoff);
+	hz = (u64)(data & 0x003fffff) * 1000;
+	if (data & BIT(24))
+		hz = DIV_ROUND_CLOSEST_ULL(hz * 1000, 1001);
+	state->hz = nvkm_head_clk_hz(state, (data & 0x00c00000) >> 22, hz);
 }
 
 static const struct nvkm_head_func
 nv50_head = {
+	.timing = nv50_head_timing,
 	.state = nv50_head_state,
 	.rgpos = nv50_head_rgpos,
 	.rgclk = nv50_head_rgclk,
@@ -1146,7 +1193,7 @@ nv50_disp_super_3_0(struct nvkm_disp *disp, struct nvkm_head *head)
 		return;
 
 	/* Execute OnInt3 IED script. */
-	nv50_disp_super_ied_on(head, ior, 1, head->asy.hz / 1000);
+	nv50_disp_super_ied_on(head, ior, 1, div_u64(head->asy.hz, 1000));
 
 	/* OR-specific handling. */
 	if (ior->func->war_3)
@@ -1157,7 +1204,7 @@ static void
 nv50_disp_super_2_2_dp(struct nvkm_head *head, struct nvkm_ior *ior)
 {
 	struct nvkm_subdev *subdev = &head->disp->engine.subdev;
-	const u32      khz = head->asy.hz / 1000;
+	const u32      khz = div_u64(head->asy.hz, 1000);
 	const u32 linkKBps = ior->dp.bw * 27000;
 	const u32   symbol = 100000;
 	int bestTU = 0, bestVTUi = 0, bestVTUf = 0, bestVTUa = 0;
@@ -1166,6 +1213,9 @@ nv50_disp_super_2_2_dp(struct nvkm_head *head, struct nvkm_ior *ior)
 	u32 best_diff = 64 * symbol;
 	u64 h, v;
 
+	if (!ior->dp.nr || !ior->dp.bw)
+		return;
+
 	/* symbols/hblank - algorithm taken from comments in tegra driver */
 	h = head->asy.hblanke + head->asy.htotal - head->asy.hblanks - 7;
 	h = h * linkKBps;
@@ -1262,7 +1312,7 @@ nv50_disp_super_2_2_dp(struct nvkm_head *head, struct nvkm_ior *ior)
 void
 nv50_disp_super_2_2(struct nvkm_disp *disp, struct nvkm_head *head)
 {
-	const u32 khz = head->asy.hz / 1000;
+	const u32 khz = div_u64(head->asy.hz, 1000);
 	struct nvkm_outp *outp;
 	struct nvkm_ior *ior;
 
@@ -1299,6 +1349,9 @@ nv50_disp_super_2_2(struct nvkm_disp *disp, struct nvkm_head *head)
 		nv50_disp_super_2_2_dp(head, ior);
 
 	/* OR-specific handling. */
+	if (ior->type == SOR && ior->asy.proto == TMDS &&
+	    ior->asy.link != 3 && ior->func->hdmi && ior->func->hdmi->scdc)
+		ior->tmds.high_speed = khz > 340000;
 	ior->func->clock(ior);
 	if (ior->func->war_2)
 		ior->func->war_2(ior);
@@ -1308,7 +1361,7 @@ void
 nv50_disp_super_2_1(struct nvkm_disp *disp, struct nvkm_head *head)
 {
 	struct nvkm_devinit *devinit = disp->engine.subdev.device->devinit;
-	const u32 khz = head->asy.hz / 1000;
+	const u32 khz = div_u64(head->asy.hz, 1000);
 	HEAD_DBG(head, "supervisor 2.1 - %d khz", khz);
 	if (khz)
 		nvkm_devinit_pll_set(devinit, PLL_VPLL0 + head->id, khz);
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/outp.c b/drivers/gpu/drm/nouveau/nvkm/engine/disp/outp.c
index 5360b4e223af8a..bcd546f3d7bfb6 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/outp.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/outp.c
@@ -288,7 +288,7 @@ nvkm_outp_acquire(struct nvkm_outp *outp, bool hda)
 }
 
 struct nvkm_ior *
-nvkm_outp_inherit(struct nvkm_outp *outp)
+nvkm_outp_inherit(struct nvkm_outp *outp, bool acquire)
 {
 	struct nvkm_disp *disp = outp->disp;
 	struct nvkm_ior *ior;
@@ -334,7 +334,7 @@ nvkm_outp_init(struct nvkm_outp *outp)
 
 	/* Find any OR from the class that is able to support this device. */
 	proto = nvkm_outp_xlat(outp, &type);
-	ior = outp->func->inherit(outp);
+	ior = outp->func->inherit(outp, true);
 	if (!ior)
 		return;
 
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/outp.h b/drivers/gpu/drm/nouveau/nvkm/engine/disp/outp.h
index ebd2f499b4b1db..46b5dae3373a3e 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/outp.h
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/outp.h
@@ -78,7 +78,7 @@ void nvkm_outp_fini(struct nvkm_outp *);
 
 int nvkm_outp_detect(struct nvkm_outp *);
 
-struct nvkm_ior *nvkm_outp_inherit(struct nvkm_outp *);
+struct nvkm_ior *nvkm_outp_inherit(struct nvkm_outp *, bool acquire);
 int nvkm_outp_acquire(struct nvkm_outp *, bool hda);
 int nvkm_outp_acquire_or(struct nvkm_outp *, u8 user, bool hda);
 int nvkm_outp_acquire_ior(struct nvkm_outp *, u8 user, struct nvkm_ior *);
@@ -96,7 +96,7 @@ struct nvkm_outp_func {
 	int (*detect)(struct nvkm_outp *);
 	int (*edid_get)(struct nvkm_outp *, u8 *data, u16 *size);
 
-	struct nvkm_ior *(*inherit)(struct nvkm_outp *);
+	struct nvkm_ior *(*inherit)(struct nvkm_outp *, bool acquire);
 	int (*acquire)(struct nvkm_outp *, bool hda);
 	void (*release)(struct nvkm_outp *);
 
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/tu102.c b/drivers/gpu/drm/nouveau/nvkm/engine/disp/tu102.c
index f6c163072ff666..a661b18088a61f 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/tu102.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/tu102.c
@@ -142,6 +142,7 @@ tu102_head_vblank_get(struct nvkm_head *head)
 
 const struct nvkm_head_func
 tu102_gsp_head = {
+	.timing = gv100_head_timing,
 	.state = gv100_head_state,
 	.rgpos = gv100_head_rgpos,
 	.vblank_get = tu102_head_vblank_get,
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/uhead.c b/drivers/gpu/drm/nouveau/nvkm/engine/disp/uhead.c
index f072cec1604028..5d19f841715ac9 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/uhead.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/uhead.c
@@ -50,7 +50,10 @@ nvkm_uhead_mthd_scanoutpos(struct nvkm_head *head, void *argv, u32 argc)
 	if (argc != sizeof(args->v0) || args->v0.version != 0)
 		return -ENOSYS;
 
-	head->func->state(head, &head->arm);
+	if (head->func->timing)
+		head->func->timing(head, &head->arm);
+	else
+		head->func->state(head, &head->arm);
 	args->v0.vtotal  = head->arm.vtotal;
 	args->v0.vblanks = head->arm.vblanks;
 	args->v0.vblanke = head->arm.vblanke;
@@ -71,6 +74,36 @@ nvkm_uhead_mthd_scanoutpos(struct nvkm_head *head, void *argv, u32 argc)
 	return 0;
 }
 
+static int
+nvkm_uhead_mthd_state(struct nvkm_head *head, void *argv, u32 argc)
+{
+	union nvif_head_state_args *args = argv;
+
+	if (argc != sizeof(args->v0) || args->v0.version != 0)
+		return -ENOSYS;
+
+	if (!head->func->state)
+		return -EOPNOTSUPP;
+
+	head->func->state(head, &head->arm);
+	args->v0.hz      = head->arm.hz;
+	args->v0.htotal  = head->arm.htotal;
+	args->v0.hsynce  = head->arm.hsynce;
+	args->v0.hblanke = head->arm.hblanke;
+	args->v0.hblanks = head->arm.hblanks;
+	args->v0.vtotal  = head->arm.vtotal;
+	args->v0.vsynce  = head->arm.vsynce;
+	args->v0.vblanke = head->arm.vblanke;
+	args->v0.vblanks = head->arm.vblanks;
+	args->v0.interlaced = head->arm.interlaced;
+	args->v0.sync_valid = head->arm.or.sync_valid;
+	args->v0.nhsync = head->arm.or.nhsync;
+	args->v0.nvsync = head->arm.or.nvsync;
+	args->v0.depth = head->arm.or.depth_valid ? head->arm.or.depth : 0;
+	args->v0.depth_valid = head->arm.or.depth_valid;
+	return 0;
+}
+
 static int
 nvkm_uhead_mthd(struct nvkm_object *object, u32 mthd, void *argv, u32 argc)
 {
@@ -78,6 +111,7 @@ nvkm_uhead_mthd(struct nvkm_object *object, u32 mthd, void *argv, u32 argc)
 
 	switch (mthd) {
 	case NVIF_HEAD_V0_SCANOUTPOS: return nvkm_uhead_mthd_scanoutpos(head, argv, argc);
+	case NVIF_HEAD_V0_STATE:      return nvkm_uhead_mthd_state(head, argv, argc);
 	default:
 		return -EINVAL;
 	}
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/uoutp.c b/drivers/gpu/drm/nouveau/nvkm/engine/disp/uoutp.c
index 9887b3898505b0..1ffc6be0b12158 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/uoutp.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/uoutp.c
@@ -383,7 +383,7 @@ nvkm_uoutp_mthd_inherit(struct nvkm_outp *outp, void *argv, u32 argc)
 		return -ENOSYS;
 
 	/* Ensure an ior is hooked up to this outp already */
-	ior = outp->func->inherit(outp);
+	ior = outp->func->inherit(outp, !args->v0.peek);
 	if (!ior || !ior->arm.head)
 		return -ENODEV;
 
@@ -423,14 +423,24 @@ nvkm_uoutp_mthd_inherit(struct nvkm_outp *outp, void *argv, u32 argc)
 		return -EBUSY;
 	}
 
-	/* Mark the outp acquired by userspace now that we've confirmed it's already active */
-	OUTP_TRACE(outp, "inherit %02x |= %02x %p", outp->acquired, NVKM_OUTP_USER, ior);
-	nvkm_outp_acquire_ior(outp, NVKM_OUTP_USER, ior);
+	if (!args->v0.peek) {
+		/* Mark the outp acquired by userspace now that we've confirmed
+		 * it's already active.
+		 */
+		OUTP_TRACE(outp, "inherit %02x |= %02x %p", outp->acquired, NVKM_OUTP_USER, ior);
+		nvkm_outp_acquire_ior(outp, NVKM_OUTP_USER, ior);
+	}
 
 	args->v0.or = ior->id;
 	args->v0.link = ior->arm.link;
 	args->v0.head = ffs(ior->arm.head) - 1;
 	args->v0.proto = ior->arm.proto_evo;
+	args->v0.sync_valid = ior->arm.sync_valid;
+	args->v0.nhsync = ior->arm.nhsync;
+	args->v0.nvsync = ior->arm.nvsync;
+	args->v0.depth = ior->arm.depth;
+	args->v0.depth_valid = ior->arm.depth_valid;
+	args->v0.gsp = !!outp->disp->rm.client.gsp;
 
 	return ret;
 }
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/disp.c b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/disp.c
index f5f22173fc2c12..bee1de05d8a472 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/disp.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/disp.c
@@ -750,7 +750,7 @@ r535_disp_get_active(struct nvkm_disp *disp, unsigned head, u32 *displayid)
 }
 
 static struct nvkm_ior *
-r535_outp_inherit(struct nvkm_outp *outp)
+r535_outp_inherit(struct nvkm_outp *outp, bool acquire)
 {
 	struct nvkm_disp *disp = outp->disp;
 	struct nvkm_head *head;
@@ -820,7 +820,8 @@ r535_outp_inherit(struct nvkm_outp *outp)
 
 			ior->arm.proto_evo = proto;
 			ior->arm.head = BIT(head->id);
-			disp->rm.assigned_sors |= BIT(ior->id);
+			if (acquire)
+				disp->rm.assigned_sors |= BIT(ior->id);
 			return ior;
 		}
 	}
-- 
2.56.1

