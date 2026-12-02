Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CD1C606A697
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 22:36:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KlWlD99v
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 34CA711258B;
	Wed,  2 Dec 2026 22:36:26 +0000 (UTC)
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com
 [209.85.128.180])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1D8B511258B
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 22:36:20 +0000 (UTC)
Received: by mail-yw1-f180.google.com with SMTP id
 00721157ae682-8b4fb5d96b3so5862787b3.1
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 14:36:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796250979; x=1796855779; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=NkCHri76SoLJDwXgJkKddTPs+IDzWYeVlPdUpiqz0ho=;
 b=KlWlD99vDY0HiHJWqzMPMmRx1tEdvrcudx+Kpt6StuejKGh6UbOKrBnKK2ub1wzAam
 xN+hiT4CNa2CANgL1GmoW0LHn0ynuEDQedsPCheQasbk9vmOcDpwGHPrzvY+HOE7WfAu
 nYEHeSEyruek39vAzW1KWpnvHtsoE6hmIopEVgI4dnZP6rLuZ6fvLBvWm+1IQCELGjW9
 kLYTqNj/+yDqxUfXoI7/kKe4AT0Q78kg70QGyXHGY/syH2APu8JmrO8kdU33MNvKIwCS
 VpGGaSteYbutj99JEm7vOCudM9uhcJphw+maJry4AzEKwkIhsqc3izKdiU7KAyA0FMRW
 qbgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796250979; x=1796855779;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=NkCHri76SoLJDwXgJkKddTPs+IDzWYeVlPdUpiqz0ho=;
 b=B9/Aobz2qYUKQu9ep42y6g1dcvzVI6AFSbeTxZBWxBnG7hHQ/gJ7RT9ePUYGldg8vk
 iIWtNovlnaMVc8lIdUN/ZQx9Q2uzYhlGS6gS9XvB0OAAGsaElOkWesMFvMUM122acD67
 cp8fjNm/TtqQvjztmisVJCh7FmjOTAERA5smlZdBDbKo2t8dpSGNXHS171bGeTswq4j+
 XcWXoy3KKte9EPrskFDFhzeuQY0c9dt8oH2BhqDeU9vTQWe9p8kBjlqSIUoBDKSi/Yr3
 kJx2j9muMYQ66hLwb2jJ78fT+Ps922ROLUcC3e5kgn9sIdPgZh75Y+0QlyFJsK68WziB
 XghA==
X-Forwarded-Encrypted: i=1;
 AL+hErELqtT6at6XJDqqK3djy6EFcKka+mRu5E+pUF7I8lvrK/QRlRe1QsHhnaPR12sis0GrU0KksuTychA=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9HWQrooBbzkAeNrCqiLVmOjQI2YTbyoj7O4FHDXwc+XR0KOaZq
 GV+xe5/L7gu7iO/TBmsfYd123qqoaZT7onVbG7BunK7fnaZF0MohGYH3
X-Gm-Gg: AZFdTZduYxfBCjHljy6lgR/8HxRxh5W0VpvCdS5gNOtbA1dWNrZxesbip+CAStWBdkF
 SNVTcj5gwHpkILvgH+hLPl5xs7mJYWNgjlvbvSPXYhOmBmT5Z8hL7m+wd2wEB7j+agbR4fMNQ1n
 WQjpzGtAJSfxqTV7zGjYQMvFJpKK/NxailSxCmoC7ROvlVbH/lJ9ch3c1nqevV9WQVMbicE5WTu
 DJmos//n71L/IqGm4209aDEpGIgJ9cC9DdbF1XRHHFNb03IdfHc5ISlxUoy844H6LM2p8JWBZ0k
 79/pHRNrZE+6IlAJy1wbnuiBm1IY8OIhYjfhuygh2PA0PfZYUX9svZe7b52Y6N3HOjMntGnyIZb
 sgOIpEQC/6Nr4LQgomROAnZ9bhtt6GDJ3CK9DMOE8PnAKkytk3MzJn9tM/xG5cMQHYN/3HaLYHI
 ht+HPlSwWghs9QqGJPbiDvawhMqHFRIWza556gJ501Zai5zA66iwrqPH3hIDg9sFe5B5PvUi9Yd
 u6reitEPJq8tX0+lTpOyxUTFnvsLmcFM1VrG15vG1tIBEiAuBRyMvmMp+IEhyRRY+zDZbchbSGm
 NiYLxVp2Kcc8hhZIUTcrXy/ut0pz1nsL/ZJGKMbLMAsx0kVt9qTrCKQKBPNDEJMQHi54Zg88+UC
 L2knCE+aqLrKjhzneI9bG8zE2cvoRNTbZb6MBGG2yv0DLcCoTNa2u423NA7BYeoB66RrkrXiHnj
 rPqDgu5u5uPn5Dst651HkODyNfrM/gXIIjxhI7qh6o
X-Received: by 2002:a05:690c:4689:b0:8b4:cbe3:292 with SMTP id
 00721157ae682-8b5f5966571mr1526867b3.4.1796250978905; 
 Wed, 02 Dec 2026 14:36:18 -0800 (PST)
Received: from localhost (107-220-129-194.lightspeed.chrlnc.sbcglobal.net.
 [107.220.129.194]) by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b520ca0cf8sm161009437b3.29.2026.12.02.14.36.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 14:36:17 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Wed, 02 Dec 2026 17:36:10 -0500
Subject: [PATCH 04/14] drm/amdgpu: take a coredump before resets done by a
 reset handler
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-amdgpu-devcoredump-v1-4-3dfa0e033b97@gmail.com>
References: <20261202-amdgpu-devcoredump-v1-0-3dfa0e033b97@gmail.com>
In-Reply-To: <20261202-amdgpu-devcoredump-v1-0-3dfa0e033b97@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Sunil Khatri <sunil.khatri@amd.com>, Trigger Huang <Trigger.Huang@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=5478; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=mtZNGJUhat+24txQOtLxn+dGkvDbfGHwqimiVYCkDag=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIF5kb8e7Pl3f3Eh5PEGOtLHmVscF5wxSOipazTu9Q6v
 yRaZ7NmxwcWBjEuhpliiixx6xVZZrXtWOpzWvoXzBxWJpAh0iINDEDAwsCXm5hXaqRjpGeqbahn
 CGToGMVD5PQYNDKLi0tTi3TTCooc8vJLEksy8/OK9fILUvMK0gv00jLTSjIy8ouKU4FG6OWllpi
 6OroZGRqYWDpamDlZOJqaODs7GTq5OTo6uzoZWZqbGDhbOpq4WpozcHEKwFxzN56R4cC6LUkza0
 Wnu7KtuVhRtD/vk6fzqX9hjx4Gl+3gF61ykWH48fyaHrcKf5uJwZWLlvb11VuDPaeXBnUs2Dt3l
 4TerTRGAA==
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With a reset handler, such as the mode2 handlers of aldebaran,
sienna_cichlid, SMU 13.0.10 and soc_v1_0, amdgpu_device_pre_asic_reset()
returns after the handler's prepare_hwcontext(), before dumping the IP
state. amdgpu_do_asic_reset() then returns after restore_hwcontext()
without calling amdgpu_device_reinit_after_reset(), where the default
reset method takes its coredump. So a recovery that is not started by a
job timeout, which takes its own coredump, produces no coredump when one
of these handlers does the reset.

Check whether a reset handler will be used, and if so dump the IP state
and take the coredump at the start of amdgpu_device_pre_asic_reset(),
before prepare_hwcontext() suspends the IP blocks and before the fences
are force completed, so that the dump still has the rings with
unsignaled fences. The VRAM lost check is not known yet, so it is
reported as skipped, as for the coredump taken on a job timeout.

Factor the handler lookup out of amdgpu_reset_prepare_hwcontext() for
the check, and use it in amdgpu_reset_perform_reset() as well, which
did not check for a get_reset_handler callback.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c | 14 +++++++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c  | 40 ++++++++++++++++++++++++------
 drivers/gpu/drm/amd/amdgpu/amdgpu_reset.h  |  3 +++
 3 files changed, 49 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
index 9b61589b891e..970669af110a 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -5140,6 +5140,20 @@ int amdgpu_device_pre_asic_reset(struct amdgpu_device *adev,
 	if (reset_context->reset_req_dev == adev)
 		job = reset_context->job;
 
+	/*
+	 * A reset handler suspends the IP blocks itself in prepare_hwcontext()
+	 * and restores them without amdgpu_device_reinit_after_reset(), which
+	 * is where the coredump is taken for the default reset method. Take
+	 * the coredump now, while the IP blocks still hold the state of the
+	 * hang and before the fences are force completed.
+	 */
+	if (!amdgpu_sriov_vf(adev) &&
+	    !test_bit(AMDGPU_SKIP_COREDUMP, &reset_context->flags) &&
+	    amdgpu_reset_has_handler(adev, reset_context)) {
+		amdgpu_coredump_dump_ip_state(adev);
+		amdgpu_coredump(adev, true, false, job);
+	}
+
 	if (amdgpu_sriov_vf(adev))
 		amdgpu_virt_pre_reset(adev);
 
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c
index c8016fa55a92..43ca25081213 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c
@@ -232,14 +232,40 @@ int amdgpu_reset_fini(struct amdgpu_device *adev)
 	return ret;
 }
 
+static struct amdgpu_reset_handler *
+amdgpu_reset_get_handler(struct amdgpu_device *adev,
+			 struct amdgpu_reset_context *reset_context)
+{
+	if (!adev->reset_cntl || !adev->reset_cntl->get_reset_handler)
+		return NULL;
+
+	return adev->reset_cntl->get_reset_handler(adev->reset_cntl,
+						   reset_context);
+}
+
+/**
+ * amdgpu_reset_has_handler - check whether a reset handler will be used
+ * @adev: amdgpu device pointer
+ * @reset_context: the reset context
+ *
+ * Like amdgpu_reset_prepare_hwcontext(), this may choose the reset method and
+ * store it in @reset_context if none was requested.
+ *
+ * Return: true if the reset described by @reset_context is done by one of the
+ * device's reset handlers rather than by the default method.
+ */
+bool amdgpu_reset_has_handler(struct amdgpu_device *adev,
+			      struct amdgpu_reset_context *reset_context)
+{
+	return amdgpu_reset_get_handler(adev, reset_context);
+}
+
 int amdgpu_reset_prepare_hwcontext(struct amdgpu_device *adev,
 				   struct amdgpu_reset_context *reset_context)
 {
-	struct amdgpu_reset_handler *reset_handler = NULL;
+	struct amdgpu_reset_handler *reset_handler;
 
-	if (adev->reset_cntl && adev->reset_cntl->get_reset_handler)
-		reset_handler = adev->reset_cntl->get_reset_handler(
-			adev->reset_cntl, reset_context);
+	reset_handler = amdgpu_reset_get_handler(adev, reset_context);
 	if (!reset_handler)
 		return -EOPNOTSUPP;
 
@@ -251,11 +277,9 @@ int amdgpu_reset_perform_reset(struct amdgpu_device *adev,
 			       struct amdgpu_reset_context *reset_context)
 {
 	int ret;
-	struct amdgpu_reset_handler *reset_handler = NULL;
+	struct amdgpu_reset_handler *reset_handler;
 
-	if (adev->reset_cntl)
-		reset_handler = adev->reset_cntl->get_reset_handler(
-			adev->reset_cntl, reset_context);
+	reset_handler = amdgpu_reset_get_handler(adev, reset_context);
 	if (!reset_handler)
 		return -EOPNOTSUPP;
 
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.h
index c9f23a8e8db8..6dac886de9a9 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.h
@@ -145,6 +145,9 @@ struct amdgpu_reset_domain {
 int amdgpu_reset_init(struct amdgpu_device *adev);
 int amdgpu_reset_fini(struct amdgpu_device *adev);
 
+bool amdgpu_reset_has_handler(struct amdgpu_device *adev,
+			      struct amdgpu_reset_context *reset_context);
+
 int amdgpu_reset_prepare_hwcontext(struct amdgpu_device *adev,
 				   struct amdgpu_reset_context *reset_context);
 

-- 
2.56.1

