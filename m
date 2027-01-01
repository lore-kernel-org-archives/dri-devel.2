Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45C29606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 10:51:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KetaypDS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3C60F10EC19;
	Sat,  2 Jan 2027 10:51:32 +0000 (UTC)
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com
 [209.85.128.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C5D9610E940
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 00:19:00 +0000 (UTC)
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4bf4c2d96e1so2341655e9.3
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 16:19:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798762739; x=1799367539; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=61JTjAZQY+TAlRPmWFvU/rHl5+e2YdqFnK2GUQVWQhA=;
 b=KetaypDSMzmRZ5r43Rtv4W6Tw767ruD4DrBrh7XS57FAgOJXxHDaPCXpXBWLr6wwct
 Ro2/Hr7q9kf5zsyAuGuATY7zp0fuzu9yRG16SZTu013g9HkcNcTF+A/Sve0/Bce2bXr8
 26rT90s6WSAtuaIxUtwkHJPpKGhqgFktahYvVNv7EyYbRhEEj48io9un+nnRAFQTeBOb
 sIqkNvl5feKL777Vkee8+nBnXzSXhaqJrolr76ZPkxAYRtkQvlODNwDmKnG8AQ8xTM8s
 g3ySETBLLIbF3kibExUdU66j0YaiUkN2VMAkkRrQYxdKJDPUvCnt19EO9HBiUyhryhGv
 Y7lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798762739; x=1799367539;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=61JTjAZQY+TAlRPmWFvU/rHl5+e2YdqFnK2GUQVWQhA=;
 b=H2TnpR+SpvId6OUsF3L5xGOUoLZ94pR7eoELZGvE57370WTdixXXbMafIO4Xxqx60+
 qc2ivhxkKBfzxdeVBZVC4xRmWr6fFjBnkU1G9Eit1CovXbvsD+zBbpAkDz1n+modacIT
 m+8pMMv7s9aAMO8/rsii9SvrBnBCHKyS+nE9dqyZWDcFELT7CPb54vyJA2bNjWrR1Z/y
 RJrm7ah6NaK352iyAg9AtPmy6WqARHxarnp0AmG/QZXROYgS5ilBIsimE6m+DRG2Cx0O
 dlbb5ocIgTYczdATa7iUKB5CuHQrj1yky8/jBZlsvswK7M4GG0dSqjHACcHm9ZvRALzP
 2YIg==
X-Forwarded-Encrypted: i=1;
 AL+hErH5w6PPAMf2Q/ygRbXc33+1UYwGaExrh0/I3CgdaVcOx7Qm79Nngwjf24uKeUpz8rGZ+M0sAC+r5rs=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uESemnirFnimmLsfQ4VxvQpsx/q+7VP0DE/BbpcHtTu0r/cl728
 mGgFp7Rw1Eylfjrshcpti2sFf8G7CEHECPLSEjpIGPMU7BDYhiRRo98q
X-Gm-Gg: AZFdTZdqQh/eZcKJR/AfwgcThy4Fe71/MVq+ZbLqMCDjIoK0cej+tyWdW/nm2TK94To
 9JUXBLBAaoFXxViNt0wQIY24m93fkse/Q20xA+pgHXTzf4mbejLEcPSsDwk+gTRkKcg7naNx0Vt
 tQukkthqqU3eW3fBfmylWHgKYMELVp1E6ZHEkzRDhzMj3lXe8AOmiJwn/i97gVfm1lxk143A2ru
 G3Uvzl49zMyy6p/cPfDeLnK0708YjDRTOa2QtoQnGt7nEHxGuVpMJy+PF5F2RjvPzkVP9F62DQr
 jq+eo4QajMRqPD1+XkKuvYMlK/X9/3iux9Ga/3F3+vJpCvz4ajVUFtQL/tj/05HiIa5HdGZTBpq
 eSnYjYAhunJOCAq7pKheSRARWe8SYLDjGAQKoSc8AJ6xyeZoNb9fkgjfenkwFKU4po+J7Wa5lwH
 7YqHjdZH6z86d7xZ7a4rWPttvAa3XMi2wbD8q/+3HYi7eQ6EpkyxRqXrunvI7ppcw2KF601TxZ/
 ctHsmvOrGW3/47CEejYoeSmOaerq3ZZAdJSbIwFH1NaOdwGhjJ4QNuWYj2Cs8GrsT7dB0up7smu
 YGoV3OpNDq7Rx3qAYTXjfo4GV9VJuIbi8lpvPcdK5ZypGYWmRzA4PfTPWQ==
X-Received: by 2002:a05:600c:8b41:b0:4bf:379e:e89b with SMTP id
 5b1f17b1804b1-4bf379eeb06mr220496175e9.12.1798762739095; 
 Thu, 31 Dec 2026 16:18:59 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb101d0a1sm975646145e9.5.2026.12.31.16.18.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 16:18:58 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:18:51 +0300
Subject: [PATCH 1/2] drm/v3d: Reject imported BOs in CPU jobs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20270101-v3d-cpu-job-vmap-v1-1-e7332258d572@gmail.com>
References: <20270101-v3d-cpu-job-vmap-v1-0-e7332258d572@gmail.com>
In-Reply-To: <20270101-v3d-cpu-job-vmap-v1-0-e7332258d572@gmail.com>
To: Melissa Wen <mwen@igalia.com>, 
 =?utf-8?q?Ma=C3=ADra_Canal?= <mcanal@igalia.com>
Cc: Michael Bommarito <michael.bommarito@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762736; l=2575;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=yV5HpCxzsGPuwCXX91cVxKL5eIk0YA9YBZkRSl0zk64=;
 b=vUpZhOmb3g421TGjCLfJsKglkti+qBE0qtji5mQMS3U+1W+Mkts5NTLbqHexAwoufVNDBm9Tg
 lDpVFMoICr0AJuOd/DPkVvbGzq+ib8KvWJrfP6WmGTHJQacennvfB5I
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=
X-Mailman-Approved-At: Sat, 02 Jan 2027 10:47:57 +0000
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

The CPU job executors in v3d_sched.c map their BOs through
v3d_get_bo_vaddr(), which calls vmap() on bo->base.pages. A BO imported
from another device through PRIME is created by
drm_gem_shmem_prime_import_sg_table(). It only has the exporter's
sg_table, and its pages array stays NULL. drm_gem_shmem_get_pages_sgt()
in v3d_bo_create_finish() returns that sg_table early and never fills
the pages.

The CPU job ioctl accepts any GEM handle. A render node client can import
a dma-buf from another device and pass it as a timestamp, copy or
indirect CSD buffer. When the job runs, vmap() walks the NULL pages array
and the kernel oopses in the scheduler work item.

Check the job's BOs, including the indirect CSD BO, at submit time and
reject imported ones with -EINVAL. These jobs crash today, so no working
userspace depends on them.

Fixes: 18b8413b25b7 ("drm/v3d: Create a CPU job extension for a indirect CSD job")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
 drivers/gpu/drm/v3d/v3d_submit.c | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/drivers/gpu/drm/v3d/v3d_submit.c b/drivers/gpu/drm/v3d/v3d_submit.c
index e45f781a6c..7c37b226fa 100644
--- a/drivers/gpu/drm/v3d/v3d_submit.c
+++ b/drivers/gpu/drm/v3d/v3d_submit.c
@@ -1494,6 +1494,32 @@ v3d_cpu_job_bounds_check(struct v3d_cpu_job *job)
 	return -EINVAL;
 }
 
+/*
+ * The CPU job executors map their BOs with vmap() on the shmem pages. A BO
+ * imported from another device has no shmem pages, only the exporter's
+ * sg_table, so reject it here instead of crashing in vmap() later.
+ */
+static int
+v3d_cpu_job_check_imported(struct v3d_cpu_job *job)
+{
+	u32 i;
+
+	for (i = 0; i < job->base.bo_count; i++) {
+		if (drm_gem_is_imported(job->base.bo[i]))
+			goto err_imported;
+	}
+
+	if (job->indirect_csd.indirect &&
+	    drm_gem_is_imported(job->indirect_csd.indirect))
+		goto err_imported;
+
+	return 0;
+
+err_imported:
+	drm_dbg(&job->base.v3d->drm, "CPU job BOs can't be imported dma-bufs.\n");
+	return -EINVAL;
+}
+
 /**
  * v3d_submit_cpu_ioctl() - Submits a CPU job to the V3D.
  * @dev: DRM device
@@ -1561,6 +1587,10 @@ v3d_submit_cpu_ioctl(struct drm_device *dev, void *data,
 		ret = v3d_cpu_job_bounds_check(cpu_job);
 		if (ret)
 			goto fail;
+
+		ret = v3d_cpu_job_check_imported(cpu_job);
+		if (ret)
+			goto fail;
 	}
 
 	if (cpu_job->job_type == V3D_CPU_JOB_TYPE_INDIRECT_CSD) {

-- 
2.98.0

