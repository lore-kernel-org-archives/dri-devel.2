Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2CAD606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 10:50:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BMN7IFa7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BF31810EAF9;
	Sat,  2 Jan 2027 10:50:13 +0000 (UTC)
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com
 [209.85.210.175])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 19BD910E17D
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 12:28:38 +0000 (UTC)
Received: by mail-pf1-f175.google.com with SMTP id
 d2e1a72fcca58-8f242854902so5621258b3a.1
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 04:28:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798720117; x=1799324917; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=QWCKCv1AoifGVSZt5P6AjUGbMBLyDFIBuH3nRf5F+g4=;
 b=BMN7IFa7fXbww+uhPQ+hxCBzQZEAZkocoK/8qVWMriEku+TQjIMh5QKInOLgX/Zpca
 Igj84MwZrNCJExBmFnnPfaOiFOg6CiD55EqRugjq7EsosnIcYPN3t0+6NdG6XpBhM8Eb
 MRf7gwnUED9bDtWGKAQ6jlRE2lZ7/vhJ9lMb0nEnICnROd2vK++IpdjHY/xL1bukPFyd
 96fsY26CX8k1aDuiRs1JCkzJUM+69BBsvKU7SjV0DdNPSD9mfaLwoCI07W+XNMtlYrNB
 apQRK2FbfWQ62qDsAMsWo8tqf6DKH7J7eNj7eXySOHafkU8AWwpZ7H1QxJ2I1xfsMo5w
 qe1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798720117; x=1799324917;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=QWCKCv1AoifGVSZt5P6AjUGbMBLyDFIBuH3nRf5F+g4=;
 b=kU/IQH7/EGGK/DrE2ILpgL4L2TbGgsF9d9HrbgK9s8fH6IqU+lF/GvzXKWznlZac9u
 z6Pw2GhfWIhzq77MuxuhYRkPtxQelwRSHQu2lAWxvI9S+nvmACqb5pJ2als0nqiPZ7lU
 lFaxRkW6DRYa3zK/0MHvZnnvi3KizbkBxQrkCrh/LyytVaYKMpiSqHKDwXpCiY94HNRy
 krUp+W4SUIwdsj8SK/vIuCbYeXTTp4hHXLMNgemChwGNbHqxdkhY2mefEQtH1r9rEdik
 rgOsakzSOOYCotOXxH73vHNdZAce6EMHiNLaCwIjcC/qKWoa8reGfgu9hwuMBh8Gj42M
 haoQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGSgok9Yi7szcD+bYnxsAXEOL4Ep3+oCu1qPfnErKGHNYVz1/n/i+Jch9GxVMXyH0Er1zJL0riVxZA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEEPQrqFx6/eogDdxVZOKjtC5fp947SO9M/j13k5aNyjFA8Zerg
 63mf5VDegMbFA92cub/HR0OmmlgV6NhTTaaZBM+AjiL+GPhLKjWWSW/O
X-Gm-Gg: AZFdTZdGLG15k6O+udV8+b3hjvUjulpVRfUHmafPgQBPcVM5D1x240ZPYwfQJyiVKNy
 WaZxCJ2/GH009undDTiTNGK6JWElqhkPM2i/w/slStuqKanUrlUGmzZCNnJQfbnyEGjid+/oF0s
 s7/q0kqZHeS7RCwE/A4Tn4f9HbaLbQv9Coni2dvriHsu7AFLgOeqoP9B8o11HUml1z8lCGPa3rJ
 xwoRUgP0bmxRZscnNsoRu0mVaDzGvUJbACJh+nhQE2wfLmHTw0eFgqo+9YQvcUqkAud6WqVM6r0
 5SSB735/89vlRv80Hth7qv4eooun/YEe+RGR+lR8DrOgxAWURhCn1ViEaKiuCQS5vvZddvgdywJ
 Fo/MHQLAxVt/yEGLudt8PwPGvav2oVs4hACmzy2Hl9D37yP8R7PfP9sEITPWcbOgR3O/OccBwue
 bMkRWWntvylFowMbD9sLRP7D0IUqKEwxHZOK3iDNCnhwNIjC/Mx+Y8974WXWFu9thWsFgy4sisW
 ePi6bMW/HgWfxuVVP2f9DY7jBF10vHX3huNKFuZDoGLXpYEbTvBEYbFbNdvzEmKiyrWiw9hcGAT
 85q7COnJCzS8QLGfKBNL7dmOqst5E86ttyfnhSbiVB2JoikItUcvQu1U/FA1FoqAvCa8loSkB2y
 n3t4K6lrCoWT43TrVq0/bZzqCKw==
X-Received: by 2002:a17:902:ef52:b0:2f7:7005:cfd9 with SMTP id
 d9443c01a7336-2f772128cabmr232013575ad.33.1798720117490; 
 Thu, 31 Dec 2026 04:28:37 -0800 (PST)
Received: from mika-pc.. (n49-191-103-189.mrk1.qld.optusnet.com.au.
 [49.191.103.189]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f76c346984sm200633305ad.43.2026.12.31.04.28.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 04:28:36 -0800 (PST)
From: Michael Vowles <michaelvowles571@gmail.com>
To: boris.brezillon@collabora.com, robh@kernel.org, steven.price@arm.com,
 adrian.larumbe@collabora.com
Cc: maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch, peter.griffin@linaro.org,
 andre.draszik@linaro.org, tudor.ambarus@linaro.org,
 dri-devel@lists.freedesktop.org, linux-arm-kernel@lists.infradead.org,
 linux-samsung-soc@vger.kernel.org,
 Michael Vowles <michaelvowles571@gmail.com>
Subject: [PATCH] drm/panfrost: Add support for Mali-G78
Date: Thu, 31 Dec 2026 22:28:12 +1000
Message-ID: <20261231122812.32826-1-michaelvowles571@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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

Mali-G78 is a Valhall v9 GPU that uses the Job Manager, like the already
supported G57 and G68. It is found in the Google Tensor (gs101) SoC, among
others.

GPU_ID reads 0x9202 on this hardware. The table entry uses 0x9002, as
panfrost_model_cmp() masks out the minor architecture version and the
architecture revision before comparing IDs.

Take the list of hardware issues from Arm's GPL kbase driver, where the G78
is called tBEx. All revisions need the TTRX_2968_TTRX_3162 workaround, and
r0p0 also has TTRX_3485. Unlike G57, G78 is not affected by TTRX_3076. The
features tracked by panfrost are the same as for G57.

panfrost has no workaround for TTRX_3485 yet, so on r0p0 the flag only
records the issue. The r0p1 GPU used for testing is not affected by it.

Tested on a Google Pixel 6a (G78 r0p1, 20 cores) running a 7.0.6 kernel
with out-of-tree gs101 platform support, using the same model, feature and
issue definitions. OpenGL ES rendering works in an offscreen test and in a
Wayland desktop session. On the drm-misc-next tree, this patch was only
compiled.

This patch and its description were prepared with an AI coding assistant
(Claude), which compared the issue lists, wrote the table entries and ran
the tests on the phone.

Signed-off-by: Michael Vowles <michaelvowles571@gmail.com>
---
 drivers/gpu/drm/panfrost/panfrost_features.h |  2 ++
 drivers/gpu/drm/panfrost/panfrost_gpu.c      |  3 +++
 drivers/gpu/drm/panfrost/panfrost_issues.h   | 10 ++++++++++
 3 files changed, 15 insertions(+)

diff --git a/drivers/gpu/drm/panfrost/panfrost_features.h b/drivers/gpu/drm/panfrost/panfrost_features.h
index 34c6584..faf7c10 100644
--- a/drivers/gpu/drm/panfrost/panfrost_features.h
+++ b/drivers/gpu/drm/panfrost/panfrost_features.h
@@ -123,6 +123,8 @@ enum panfrost_hw_feature {
 
 #define hw_features_g68 hw_features_g57
 
+#define hw_features_g78 hw_features_g57
+
 static inline bool panfrost_has_hw_feature(struct panfrost_device *pfdev,
 					   enum panfrost_hw_feature feat)
 {
diff --git a/drivers/gpu/drm/panfrost/panfrost_gpu.c b/drivers/gpu/drm/panfrost/panfrost_gpu.c
index 6081b27..2c54f86 100644
--- a/drivers/gpu/drm/panfrost/panfrost_gpu.c
+++ b/drivers/gpu/drm/panfrost/panfrost_gpu.c
@@ -245,6 +245,9 @@ static const struct panfrost_model gpu_models[] = {
 
 	GPU_MODEL(g68, 0x9004,
 		  GPU_REV(g68, 1, 0), GPU_REV(g68, 1, 1)),
+
+	GPU_MODEL(g78, 0x9002,
+		  GPU_REV(g78, 0, 0), GPU_REV(g78, 0, 1), GPU_REV(g78, 1, 0)),
 	{0},
 };
 
diff --git a/drivers/gpu/drm/panfrost/panfrost_issues.h b/drivers/gpu/drm/panfrost/panfrost_issues.h
index dd39946..117a250 100644
--- a/drivers/gpu/drm/panfrost/panfrost_issues.h
+++ b/drivers/gpu/drm/panfrost/panfrost_issues.h
@@ -273,6 +273,16 @@ enum panfrost_hw_issue {
 
 #define hw_issues_g68_r1p1 0
 
+#define hw_issues_g78 (\
+	BIT_ULL(HW_ISSUE_TTRX_2968_TTRX_3162))
+
+#define hw_issues_g78_r0p0 (\
+	BIT_ULL(HW_ISSUE_TTRX_3485))
+
+#define hw_issues_g78_r0p1 0
+
+#define hw_issues_g78_r1p0 0
+
 static inline bool panfrost_has_hw_issue(const struct panfrost_device *pfdev,
 					 enum panfrost_hw_issue issue)
 {
--
2.43.0

base-commit: f29e86608869f1f784b3572221dfd01fff8a64e8
