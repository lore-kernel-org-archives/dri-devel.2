Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F496606A322
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 08:32:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X1EnPVnJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9C2BF10E8F8;
	Sun,  6 Dec 2026 08:32:01 +0000 (UTC)
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com
 [74.125.82.180])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 123EB10E8F8
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 08:31:55 +0000 (UTC)
Received: by mail-dy1-f180.google.com with SMTP id
 5a478bee46e88-38431138772so3363519eec.1
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 00:31:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796545914; x=1797150714; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+dsKu0y5RIfByeAorD2WY1Ny9xpIwG5gAM7SFV7RlbE=;
 b=X1EnPVnJhKFsqpj3b/hVnXVFAYGL5jObt838WXu9JRVHTu/7CrhWfIVoS7symCaQ9X
 RoCskBEzSS5+edxcb4ndHwJqwbbDaL7j7N2th78sRATVFM/AREuDjjSCaQ4A94LJM4GO
 Jk6Dt5I6Zkuw2ImwSuwAjQI54h29pKKpe2wCyeQfrK9MUNe3qTlmrCKQqP17mUv/yNmy
 nnY8QOn4eR9MT34d7bFsPc7v4dE8yk+bYQVdRziaLeHik1W36Bbe22QNw1QUgkv9vTEP
 orEotIS7jW15EzoBrTwhufWFxeA9NgD5OdYUJiZYT3+i8P7iBSPJ+4IzzekkYn1Tl17k
 xkvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796545914; x=1797150714;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=+dsKu0y5RIfByeAorD2WY1Ny9xpIwG5gAM7SFV7RlbE=;
 b=r88i0aUwjqCocHCqPKhWNKozyqacZgJcF/lacLGOJ3AZjhcFkyYxF2kkt3udVKk2MO
 XdV0h0bNd3VVrM/9x8kpPowhKWDeByGmfbMzoMBZltmYZ6O5g4exyXfMPvFkKykbg5Md
 BVdePLJ5dDcK+uUYCqWgbLiiwSzKQ+S4TMKfZ5rChw0URiSwSM4CO0GsZTq8+q3sEcNI
 oa2ydPBDAZqOQRECIvH2MipqhgNHxRw3M1JKnaZckGbXC7snAT95HjNMHgJkpFZV9jka
 BsMJQudNr/g6zN+rpG6QQp8oTqEeMMMCK1GgLR67igG4xeU0UTa1QsU59DsD/YC89o/l
 FK4w==
X-Forwarded-Encrypted: i=1;
 AL+hErEjir4+t7V612DUbB7wB0SelyNVn1OzQPfza+aBVA+CcpACj6+gmBx0YQeylcEhp9psAQefbeUKcTU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFkpVFePGeGvylU2Qmo+9LuxrlLpHSjt5/IHTDFuUEDFYL4pnmf
 u2Bfs6s1LYy8C+09xrSmVrf9LznPTkdM0UXoBiFxZp9MssLfH2KJsW3V
X-Gm-Gg: AZFdTZclArwdEObc/4Z2DbVrNHhXA47bFnQ04SNjfiq33HBVXD0YgNyf3tm0fSSktp3
 ufvBxlADVQceT9BssHt+1a49GxhY4L/F+GGO0m0g5uQEvAnAK1+4xSsiIIOZa8N225UETcpkU38
 90zfPTEjCr71eaWRe485WRVV974SA6kwOgbPcIXcDft160jnfJ5m5FwWjvDkDk+JMXnQcoDPVfQ
 If1KvieKzRw+7Ar7cAbYsL9iPwM82jIPnzIIzI78bnt/bNkldqV5ziJ53EbZrs/HACoxtpgi6h1
 kM9Q8B+jDFblveLO767fqeHniubcV11PRhVyFV4A1RVcYwWrIUwi6vWwDyNKvJAp1faLdi0mYwK
 q6SxHyfC+BKKtFvyngDVHEU96aP3ITOi2Wes3km2vgJGOWmeyjB4jGKq7hcGZ9IjWZ9nFNOfjmF
 LEN50kfeaIl0YNFwJWQhRVjmzZG2DEE0cmng+qUIinRs+mEf+YfO4l7aRIeEKaTiWJL17lK3QIL
 WCA1xntAUs1G7w2/puJbbVZ8nlvvimt99/BPsibDve2fNYzviMuLCxnQaFqKtiQMCCnF8GmoPoR
 vLgV0q2KQZnLv+iyJO6qEiw6clXI8wE0jBagId7RX0d6N+UOY4aWgzPpQ8U=
X-Received: by 2002:a05:7300:1c1b:b0:381:1926:dba3 with SMTP id
 5a478bee46e88-38751e4fc8fmr6831023eec.0.1796545914206; 
 Sun, 06 Dec 2026 00:31:54 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875226fa94sm26304932eec.29.2026.12.06.00.31.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 00:31:53 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: Lyude Paul <lyude.paul@maintainer.cc>, Danilo Krummrich <dakr@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, nouveau@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Munique Feitoza <muniquefeitoz4@gmail.com>
Subject: [PATCH v2 1/2] drm/nouveau/nvif: add NVIF_HEAD_V0_STATE method for
 head timing readback
Date: Sun,  6 Dec 2026 05:31:33 -0300
Message-ID: <20261206083134.6503-2-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206083134.6503-1-muniquefeitoz4@gmail.com>
References: <20261205172532.6461-1-muniquefeitoz4@gmail.com>
 <20261206083134.6503-1-muniquefeitoz4@gmail.com>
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

Add NVIF_HEAD_V0_STATE and nvif_head_state() to expose the hardware head
timings and pixel clock already read by nvkm_head_func.state() to the
DRM client layer.

Signed-off-by: Munique Feitoza <muniquefeitoz4@gmail.com>
---
 drivers/gpu/drm/nouveau/include/nvif/head.h   | 13 ++++++++++
 drivers/gpu/drm/nouveau/include/nvif/if0013.h | 17 +++++++++++++
 drivers/gpu/drm/nouveau/nvif/head.c           | 24 ++++++++++++++++++
 .../gpu/drm/nouveau/nvkm/engine/disp/uhead.c  | 25 +++++++++++++++++++
 4 files changed, 79 insertions(+)

diff --git a/drivers/gpu/drm/nouveau/include/nvif/head.h b/drivers/gpu/drm/nouveau/include/nvif/head.h
index 3ec36999e9560d..699ac6f6c316b4 100644
--- a/drivers/gpu/drm/nouveau/include/nvif/head.h
+++ b/drivers/gpu/drm/nouveau/include/nvif/head.h
@@ -18,6 +18,19 @@ nvif_head_id(struct nvif_head *head)
 	return head->object.handle;
 }
 
+struct nvif_head_state {
+	u32 hz;
+	u16 htotal;
+	u16 hsynce;
+	u16 hblanke;
+	u16 hblanks;
+	u16 vtotal;
+	u16 vsynce;
+	u16 vblanke;
+	u16 vblanks;
+};
+
+int nvif_head_state(struct nvif_head *head, struct nvif_head_state *state);
 int nvif_head_vblank_event_ctor(struct nvif_head *, const char *name, nvif_event_func, bool wait,
 				struct nvif_event *);
 #endif
diff --git a/drivers/gpu/drm/nouveau/include/nvif/if0013.h b/drivers/gpu/drm/nouveau/include/nvif/if0013.h
index 6756c7467ae4ef..892d2347cacddd 100644
--- a/drivers/gpu/drm/nouveau/include/nvif/if0013.h
+++ b/drivers/gpu/drm/nouveau/include/nvif/if0013.h
@@ -16,6 +16,7 @@ union nvif_head_event_args {
 };
 
 #define NVIF_HEAD_V0_SCANOUTPOS 0x00
+#define NVIF_HEAD_V0_STATE      0x01
 
 union nvif_head_scanoutpos_args {
 	struct nvif_head_scanoutpos_v0 {
@@ -32,4 +33,20 @@ union nvif_head_scanoutpos_args {
 		__u16 hline;
 	} v0;
 };
+
+union nvif_head_state_args {
+	struct nvif_head_state_v0 {
+		__u8  version;
+		__u8  pad01[3];
+		__u32 hz;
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
diff --git a/drivers/gpu/drm/nouveau/nvif/head.c b/drivers/gpu/drm/nouveau/nvif/head.c
index f00e01d232db43..e751f73e56f2df 100644
--- a/drivers/gpu/drm/nouveau/nvif/head.c
+++ b/drivers/gpu/drm/nouveau/nvif/head.c
@@ -26,6 +26,30 @@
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
+	return 0;
+}
+
 int
 nvif_head_vblank_event_ctor(struct nvif_head *head, const char *name, nvif_event_func func,
 			    bool wait, struct nvif_event *event)
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/uhead.c b/drivers/gpu/drm/nouveau/nvkm/engine/disp/uhead.c
index f072cec1604028..4181713fabb6f7 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/uhead.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/uhead.c
@@ -71,6 +71,30 @@ nvkm_uhead_mthd_scanoutpos(struct nvkm_head *head, void *argv, u32 argc)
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
+	return 0;
+}
+
 static int
 nvkm_uhead_mthd(struct nvkm_object *object, u32 mthd, void *argv, u32 argc)
 {
@@ -78,6 +102,7 @@ nvkm_uhead_mthd(struct nvkm_object *object, u32 mthd, void *argv, u32 argc)
 
 	switch (mthd) {
 	case NVIF_HEAD_V0_SCANOUTPOS: return nvkm_uhead_mthd_scanoutpos(head, argv, argc);
+	case NVIF_HEAD_V0_STATE:      return nvkm_uhead_mthd_state(head, argv, argc);
 	default:
 		return -EINVAL;
 	}
-- 
2.56.1

