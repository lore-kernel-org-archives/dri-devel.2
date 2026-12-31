Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22710606A683
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 20:30:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f71A2Uv2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7651E10E4FC;
	Thu, 31 Dec 2026 20:29:56 +0000 (UTC)
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com
 [74.125.82.171])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F0E9710E4FC
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 20:29:50 +0000 (UTC)
Received: by mail-dy1-f171.google.com with SMTP id
 5a478bee46e88-38a3a7cb097so15638287eec.0
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 12:29:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798748990; x=1799353790; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=GNMdE/todrGJWSlxkd36Kz1UY2a7iKzVaQx+OQrJWys=;
 b=f71A2Uv2VN9L+YbEJPIMdSl5aAyvHbiOVXEC6Wu+b7dIioh+0owAVzcYvehGv+SQjc
 sbFJAxGNHyvMeeUQoz76p4tTT/0Pnr899M7Y4Qs5PJekHX9CpnNMYdgjskT/7HNRuVnz
 W5D8tkjvyu7bXdwfNpnxGt981Mi5IregKVlaZ+FKx00oOamI/ryB7joUGU54Be/QBao0
 F9N+CmQ9E1LqSp10fJS0uKOxXHGrdBoZ/g5zvuOj2WXyKYhNjUKkZGoG5YDIWe6+XJCu
 D8LaNgaVUCWTUV9cRYHsvb8wN5s/g3J4c/61uJcsBKoApZSa5anPglzOO6QFZeodgnnD
 BNQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798748990; x=1799353790;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GNMdE/todrGJWSlxkd36Kz1UY2a7iKzVaQx+OQrJWys=;
 b=K9rsDI6aW/KVhf7UD4U9ZFp/WSECvOvc4YqfN9N6p+bv6jxR0tIfXhgMIEKdEJgkjO
 xAMJWfAIxIjVkI3a+j5ZHSMcTEfPjU7VoIUK66zYKOqlG40pCaiBy8C+f/YGGJYzjBc8
 m5qC0FZ5BxFo4h8qtH/z/uOL8smmaFAC7lchLSgDlVU4sJIUZOSaRbgpi9xrR16XeoB7
 1k+8qM6KnZyrn1Esl6PwexJHIP9MiuYKDOqGPYSG/gyzsEXsSiNvkwx+FVHgxSEEmMP9
 30BA4vxFUtO2qE+4wqJjPSruShth8pHz05c4ehqOodp2ETnS7DXucccKkn+v+ToawfJW
 m3ZQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEa2oRWnIbcMoqZLM/UPa98Ch16JFNaagBaBQ7oGRGjccJWFyNmK+/5X9B+E3hfvpiMPODuMEH8+vM=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHHU8IUiCBOi7/S7PfiOyiZKeGgEXN2aoYJSiT231r2ZFngnfJ7
 ijKNZce4brWPUcW6s0wE/J80i4WLIZwRruuB2AVlBJA0KDJDbV8NbyyJ
X-Gm-Gg: AZFdTZdevceKj5wCSu7Cx1g8FBxSdqLn78/uHgQYh0Q2o2Y3yjiIxauPeQtU7TKHfcV
 hk7PwNsHz5ONKB48ivKYGfAd2E3oM+5YaK5S2Tnqv9QWWpPVx2TJ2Ea2lZAKpyATevwXWLtAQuk
 lfsaa6HIG7L8PFjoXRYBLigMV3B7CKEBmXAIQ2DPPYY/aPbRX/fYzyhQdtgKhxAbYcaqj5nMBpo
 r1kjTMzYV+c/7N+VnE+uWfIgBmIDAyNaQihPJMN+L0AiHBILLkV3BuZnBTQfpe4mby/jcx1GpK7
 Dv4ksASVi6gMsQ9cTCwznWAFyDkvl1G/seKQFFUk0/N1EMVNEgzsq1Om97nvesqO/IrNhygw12v
 TCejTkbtoCot9s/p42JofnKbMdWoCWlUD5+zpcViPdziAAIuMURWpzkAyFY28v1mTmpaSdvazXt
 JuzB7V/tUCvUYCoU1uzWPbBvkGMlwYw1t1u9BxWn1zVyv9Oj5TCiWHIlEEVeU5oHhhh10XanG4D
 YsEKe7c0+n2x9IAmvYxzX/G5wCSkq8c5ZmchBPWpc0Vut0p07JC7e96hk/PicIWGqeUSZoveR10
 tyGZfS7N0iLkVX0Qd5iPdrwv4CwFksjXwOW9IhRS/y2BsBFDSSmsgtR0
X-Received: by 2002:a05:7300:6da4:b0:386:959c:11ac with SMTP id
 5a478bee46e88-38b2787c0edmr42091067eec.6.1798748990094; 
 Thu, 31 Dec 2026 12:29:50 -0800 (PST)
Received: from dell ([82.117.226.23]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d10adacf8sm77037850eec.8.2026.12.31.12.29.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 12:29:49 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Matthew Brost <matthew.brost@intel.com>,
 Danilo Krummrich <dakr@kernel.org>, Philipp Stanner <phasta@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>
Cc: =?UTF-8?q?Christian=20K=C3=B6nig?= <ckoenig.leichtzumerken@gmail.com>,
 dri-devel@lists.freedesktop.org, stable@vger.kernel.org
Subject: [PATCH] drm/sched: stop workqueues after cancelling timeout work
Date: Fri,  1 Jan 2027 04:29:43 +0800
Message-ID: <20261231202943.3226501-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

drm_sched_fini() stops the scheduler workqueues and then waits for a
possibly running work_tdr with cancel_delayed_work_sync().  The running
timeout handler may call drm_sched_start(), which clears pause_submit and
re-queues work_run_job and work_free_job after drm_sched_wqueue_stop()
has already returned.

Call drm_sched_wqueue_stop() once more after cancelling work_tdr to stop
and cancel those newly queued works before the scheduler is torn down and
sched_rq is freed.

Fixes: a6149f039369 ("drm/sched: Convert drm scheduler to use a work queue rather than kthread")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/gpu/drm/scheduler/sched_main.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/scheduler/sched_main.c b/drivers/gpu/drm/scheduler/sched_main.c
index 1ebda48..0046e88 100644
--- a/drivers/gpu/drm/scheduler/sched_main.c
+++ b/drivers/gpu/drm/scheduler/sched_main.c
@@ -1220,6 +1220,7 @@ void drm_sched_fini(struct drm_gpu_scheduler *sched)
 
 	/* Confirm no work left behind accessing device structures */
 	cancel_delayed_work_sync(&sched->work_tdr);
+	drm_sched_wqueue_stop(sched);
 
 	/* Avoid memory leaks if supported by the driver. */
 	if (sched->ops->cancel_job)
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

