Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B2AA606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 18:29:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=lTyCSHSf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 92DBC113988;
	Fri, 18 Dec 2026 18:29:00 +0000 (UTC)
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 110F7113991
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 18:28:54 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id CFD164E41A28;
 Fri, 18 Dec 2026 18:28:52 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 9D9116044E;
 Fri, 18 Dec 2026 18:28:52 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 11ADD103C1006; Fri, 18 Dec 2026 19:28:43 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797618530; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=1VVU48t07NRx/9APZGTFI/XtSeEqhJNKJz6uwdiL7vs=;
 b=lTyCSHSfr7vszzPC9tduJiqfIDz4J645SPwsISK7PHZ9BuCwMjjpt1dULDknrH/NlFoibW
 6+VpQmnug7G3uhIuPWWol6oPgAUHmAdMUHuvFztvwVg+NanlcVPvD9sOJQDqLKGLOUC9su
 kXWcqhX5B2wsYmnOb4pv8WRpBIUEa+4a7JlqU4Uw/GrnbvsZCHyxT+tUGanBf81KVnBNQe
 /KXthxaHZij+ZETEvK7rA3Q+Eqp6w1RQyu4Dgq10dZ6Wx+Z34A2e0bw86+tx/9RiZxGKnH
 hcLGDU3DZDnjQ2/wBpkBeQETYcCQdr6FjFWo3Z8wfxV+DA/7ZOC7r2X0xsm7MQ==
From: Louis Chauvet <louis.chauvet@bootlin.com>
Date: Fri, 18 Dec 2026 19:27:53 +0100
Subject: [PATCH v8 04/42] drm/blend: Get a rotation name from its bitfield
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-vkms-all-config-v8-4-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
In-Reply-To: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
To: Haneen Mohammed <hamohammed.sa@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Melissa Wen <melissa.srw@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, jose.exposito89@gmail.com, 
 Jonathan Corbet <corbet@lwn.net>, Oarora Etimis <oaroraetimis@gmail.com>, 
 Harry Wentland <harry.wentland@amd.com>, 
 Lucas De Marchi <demarchi@kernel.org>, 
 =?utf-8?q?Ville_Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Nick Desaulniers <ndesaulniers@google.com>, 
 Louis Chauvet <louis.chauvet@bootlin.com>, 
 Shuah Khan <skhan@linuxfoundation.org>, Miguel Ojeda <ojeda@kernel.org>, 
 Nathan Chancellor <nathan@kernel.org>, 
 Nick Desaulniers <nick.desaulniers+lkml@gmail.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>
Cc: Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Kory Maincent <kory.maincent@bootlin.com>, sebastian.wick@redhat.com, 
 victoria@system76.com, thomas.petazzoni@bootlin.com, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, markyacoub@google.com, 
 Simona Vetter <simona.vetter@ffwll.ch>, llvm@lists.linux.dev
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2004;
 i=louis.chauvet@bootlin.com; h=from:subject:message-id;
 bh=pbL1bEIHMCIXflB7IgOmfzPAXdSaJsN8AWMc9xUucXM=;
 b=owEBiQJ2/ZANAwAIASCtLsZbECziAcsmYgBrJXs2FBZ+o2RbwOdqDgf4BvmyWRZwknBQkR/DP
 80Nni2hqpOJAk8EAAEIADkWIQRPj7g/vng8MQxQWQQgrS7GWxAs4gUCayV7NhsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQIK0uxlsQLOIm2g//Ydh/UbbmktbYckzAFF04+xHOFv2415X
 Y70TuAPv8nB7Wfn82Yaf6NnEqMFCo08fizN7z/4SxXD0Cjj0ouqbZnebhv/r4+/cNp535pUt2LR
 hF3vP3meof0LApSFmliL91/oRr1xZrpADSI1T8qoPE57iexE6bAzU0u9qX6nr14cr7TDPsATI8i
 Gt8IxMCbn+S/nPJfYS1RW4rrD69Uy63nAGK1/roeKwBtALLEQbpqSrhmCZ6BnbDZwfy729OGqij
 rfG+Hyrh+kAnMi8a4aMYp5Cdl0Ape38NrUMYlBZ/0brZJ3VRsNiSZNUjIBdFLnbyVxZy7X5EXyu
 YFMpaTZlDgv5rl+gV64KQVz9ksnk6LPHyX9LVGrXHXBMsPPbawjx1kk+MfJ5U68RjHwdo98f+cK
 gmCE2Ofr+udYsyz8l7LpY5wdzLUBs3Ta/VvfOVQzpcOksUdLtICU0UK7YwYbdlC3mSiLfk8MbHE
 Q24hXO04qOrzjAvbkC8VhMZes98TMH1VhEd5JiAFVsITS0Fi4cd4pCNnNn89O6sNn0xfTcfuUMr
 NlaszFndJDgqPATeWCUs/6FMZMkmQimSsqdXmA8DptRy+N+KdMmxLiZlFCSJin3pwa0AmDs9/+b
 wioMtUdCaGeKNnZN95OLiIBKqbkMq3c1mhqKeJr+XPhJGQLH2VmY=
X-Developer-Key: i=louis.chauvet@bootlin.com; a=openpgp;
 fpr=8B7104AE9A272D6693F527F2EC1883F55E0B40A5
X-Last-TLS-Session-Version: TLSv1.3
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Create DRM_ROTATION_FMT()/DRM_ROTATION_FMT_ARGS() helpers to print a
human-readable rotation mask.

Signed-off-by: Louis Chauvet <louis.chauvet@bootlin.com>
---
 include/drm/drm_blend.h | 34 ++++++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/include/drm/drm_blend.h b/include/drm/drm_blend.h
index bebbb77a8f21..f000b10a16e7 100644
--- a/include/drm/drm_blend.h
+++ b/include/drm/drm_blend.h
@@ -43,6 +43,40 @@ static inline bool drm_rotation_90_or_270(unsigned int rotation)
 
 #define DRM_BLEND_ALPHA_OPAQUE		0xffff
 
+/**
+ * DRM_ROTATION_FMT - printf format string describing a rotation bitmask
+ *
+ * To be used together with DRM_ROTATION_FMT_ARGS(), e.g.:
+ *
+ *	seq_printf(m, "rotation=" DRM_ROTATION_FMT "\n",
+ *		   DRM_ROTATION_FMT_ARGS(state->rotation));
+ *
+ * The result names every set bit, separated by single spaces, and ends
+ * with the raw value in parentheses, e.g.:
+ *
+ *	rotate-90 reflect-x (0x00000012)
+ *
+ * The trailing raw value ensures the output is never empty and never
+ * ends with a space, even when no bit is set.
+ */
+#define DRM_ROTATION_FMT "%s%s%s%s%s%s(0x%08x)"
+
+/**
+ * DRM_ROTATION_FMT_ARGS - printf arguments for DRM_ROTATION_FMT
+ * @rot: rotation bitmask (DRM_MODE_ROTATE_* | DRM_MODE_REFLECT_*)
+ *
+ * Evaluates @rot several times: only pass a variable or an expression
+ * without side effects.
+ */
+#define DRM_ROTATION_FMT_ARGS(rot) \
+	((rot) & DRM_MODE_ROTATE_0)   ? "rotate-0 "   : "", \
+	((rot) & DRM_MODE_ROTATE_90)  ? "rotate-90 "  : "", \
+	((rot) & DRM_MODE_ROTATE_180) ? "rotate-180 " : "", \
+	((rot) & DRM_MODE_ROTATE_270) ? "rotate-270 " : "", \
+	((rot) & DRM_MODE_REFLECT_X)  ? "reflect-x "  : "", \
+	((rot) & DRM_MODE_REFLECT_Y)  ? "reflect-y "  : "", \
+	(rot)
+
 int drm_plane_create_alpha_property(struct drm_plane *plane);
 int drm_plane_create_rotation_property(struct drm_plane *plane,
 				       unsigned int rotation,

-- 
2.56.0

