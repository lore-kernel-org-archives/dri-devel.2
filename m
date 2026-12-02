Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 868FA606A680
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 22:36:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xNDg50RP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A09AB1125A5;
	Wed,  2 Dec 2026 22:36:37 +0000 (UTC)
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com
 [209.85.128.181])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8BD401125A6
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 22:36:31 +0000 (UTC)
Received: by mail-yw1-f181.google.com with SMTP id
 00721157ae682-8b4e2ec4b42so75639447b3.0
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 14:36:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796250990; x=1796855790; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hd2+DJfMhzt9rPqZN99BQPM26bdWjsDKwlOzt9lbYBI=;
 b=xNDg50RPqSsYpmNong3j1crJZvYWgKe/E50bh+iCVFro1z38qRHLkJ4YLi2KlnwerJ
 vBS86C6jQSKG/jC+8WoXQJIoJ6TiwTxNG3nCctaoq1j2JssBx+kfEayTldyMtIfhx9vx
 IgCGVWgEWWSJpYEwe0CbjtTI6ewA5egdgPpS6MS69nI8eSVnePjdRoGMu36y8k/sEsyK
 +DlmhoJlMGJD0BAghcutpYa3+Nu2jQ23XcjsASlYpINaZhhCmS9BRV4IKV3B4//W0Vnp
 gnCGruOQMjN9BwtAhHuhtY7jujaynOQuurGffmKEpb0wF3nBh9OZApvtzDVCaZf1JXtW
 /uRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796250990; x=1796855790;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=hd2+DJfMhzt9rPqZN99BQPM26bdWjsDKwlOzt9lbYBI=;
 b=Tz+Jk8SYkEvi9pZTkhCn2hubtFby++pbGcCCAsddFU90mvuClDsnjbJN5+pJQejewc
 UQPHkZ3WuQEIc5xpMOuGy8fyfyqc0dWVv1M0Vsp4mMmCjtIQiLXLx1Z3+Q7Oedz3zlgb
 XZPJqsOrdQCqi3TpNR2Nek7x/xHkBrzUzqbtp2L/DVqzcW56MvMWdZbbHkebNDCeIRPa
 fHPL+kkncwqCTiZwR3ynT3A9NT87J1tgS/GvV3XrtNfryhx14mnlteMVJ0alpUkdaKo5
 jHBxofHw1nG22/EDyovIbMT56VfzQ7OGonn6F+tQ0Jp15iqfWimAzApHC6CTOwX9hNvB
 fyTw==
X-Forwarded-Encrypted: i=1;
 AL+hErHuEcKLnEbXVaAvEEX1swuI9JvoycP2cwy0bnUJ+OMWk2kdNZmR/ZOQF18ISQjfRjXrjQrTmS+1nj4=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8mdu8dV7AWuFFCDCT4JQk1A7EAq/LK6kCPqyWwZb0zmXW9GadU
 eRM7+VOXNmt/h6tbqnBA7HxP4qvbSnn02nW0w+c8zlMDLCeiaQyLWRE2
X-Gm-Gg: AZFdTZeVOQZEBX5IUUwfOlEE9lMjZ/aiGSnx/Lkw8Wd4GxC8qWOziC+0ZfF5O5i5FRT
 kaudUCN/jsTlKsvfaabzAHAYM9uQLNJDz/SlgeQuSqHxIm/Z6n0Z5Ie88xK7LsJ6+wsQQbx/1Wz
 Y4y1ksW7zpu1sWZVVPC/2oU4BCcZ4yirGGWVjt0yXvyHzb+dHVFugNIRbnrnwgQy0TZdNyrVO7m
 mIdq+GUI/1rnCUqSghcOSOoXJNBgM6KaHWN/CD+81u0x9ATEcVveNtSGjz/swTD70kOnIu51nd/
 hMxBFenLmfieYwViQ0Jp/+/PnvvFBY8ZyyOo1lS+GVapow69SgsNX4IwdHbG0EgCMZnlJ9dcwDG
 Eq/3oFLAWje1yPykGKWU6gCeNt8Aly9e/3F7rUi7Gu195teBq2YKU1dW4NRG4OpudQxWDwPwn8U
 0lgl1a4I63sBeaxe/CMrzknQQxcX/scCQkKJBw3cf5JdiO0SH4Y+aN8+td7K81Ghmd3iw53U76O
 zBhSgPYoVRgwdqQBuBSlkZSldcKcMKBqQ7DHwlPxa23OGDH3TrWJq3dC3oUBONXNlBqueiwd89A
 ER7yIS/X5MPlQ8wLrVCLHgLDwTIVw0e8sg6OqaFeaPJojXzX0KW0TlueT43WOVfmhxfQbGoWezs
 4U6h5KtkU7CjjscSZovk0UeIm8yiuB4khYfTFJZQGJiw1ohitwohLM7FBw0WBCyivWX3+Y3Db/g
 80doQdE1jB9LphFY4YKnolPo+BHfG5huTVdD1zy00=
X-Received: by 2002:a05:690c:7209:b0:8b3:90df:3952 with SMTP id
 00721157ae682-8b5204766bamr171958407b3.30.1796250990424; 
 Wed, 02 Dec 2026 14:36:30 -0800 (PST)
Received: from localhost (107-220-129-194.lightspeed.chrlnc.sbcglobal.net.
 [107.220.129.194]) by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b52028d89csm166566577b3.15.2026.12.02.14.36.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 14:36:29 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Wed, 02 Dec 2026 17:36:15 -0500
Subject: [PATCH 09/14] drm/amdgpu: record the submitting thread of the hung
 job in the coredump
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-amdgpu-devcoredump-v1-9-3dfa0e033b97@gmail.com>
References: <20261202-amdgpu-devcoredump-v1-0-3dfa0e033b97@gmail.com>
In-Reply-To: <20261202-amdgpu-devcoredump-v1-0-3dfa0e033b97@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Sunil Khatri <sunil.khatri@amd.com>, Trigger Huang <Trigger.Huang@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>, 
 Gregoire Pean <gpean@netflix.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4393; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=XESm/QI0zdwbJR1awZdxtEtCvLbUpWWtL5pa/XUAIrI=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIF5kaYsUa47WjQFW89eWX+6p82p7bV7Hkkq3sy4e2rZ
 60fTonLdXxkYRDjYpgppsgSt16RZVbbjqU+p6V/wcxhZQIZIi3SwAAELAx8uYl5pUY6Rnqm2oZ6
 hkCGjlE8RE6PQSOzuLg0tUg3raDIIS+/JLEkMz+vWC+/IDWvIL1ALy0zrSQjI7+oOBVohF5eaom
 pq6ObkaGBiaWjhZmThaOpibOzk6GTm6Ojs6uTkaW5iYGzpaOJq6U5AxenAMw1vSsZGZ5tytU8y8
 +5VnfNmTm1f2UUzzn3Hbebypqi9PDysaYHl8MY/mfreHrsmJsnrdFwf+dv/ia/zc4cmZKGKQZMR
 w5KrC6sYAQA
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

The process and thread in the devcoredump header come from the VM's
task info, which amdgpu_vm_set_task_info() updates on every submission
to record the thread that last submitted to the VM. In a multithreaded
process that is not necessarily the thread that submitted the job that
hung.

Record the submitting thread and its process in the job at CS time, as
amdgpu_vm_set_task_info() does for the VM, and print them in the
coredump header in the same layout as the VM's task info.

Suggested-by: Gregoire Pean <gpean@netflix.com>
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c           |  5 +++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c | 16 ++++++++++++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h |  4 ++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_job.h          |  6 ++++++
 4 files changed, 31 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
index 71e2b83faa12..858a723ed667 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
@@ -311,6 +311,11 @@ static int amdgpu_cs_pass1(struct amdgpu_cs_parser *p,
 				       GFP_KERNEL, &p->jobs[i]);
 		if (ret)
 			goto free_all_kdata;
+		p->jobs[i]->submit_tgid = current->tgid;
+		p->jobs[i]->submit_pid = current->pid;
+		get_task_comm(p->jobs[i]->submit_process_name,
+			      current->group_leader);
+		get_task_comm(p->jobs[i]->submit_comm, current);
 		switch (p->adev->enforce_isolation[fpriv->xcp_id]) {
 		case AMDGPU_ENFORCE_ISOLATION_DISABLE:
 		default:
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
index 033e1b94fcd7..62a0ae0aff87 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
@@ -604,6 +604,16 @@ amdgpu_devcoredump_format(char *buffer, size_t count, struct amdgpu_coredump_inf
 			   coredump->reset_task_info.task.comm,
 			   coredump->reset_task_info.task.pid);
 
+	/*
+	 * The VM's task info above is the last thread that submitted to the
+	 * VM; this is the thread that submitted the hung job.
+	 */
+	if (coredump->submit_pid)
+		drm_printf(&p,
+			   "submitter process_name: %s TGID: %d thread: %s PID: %d\n",
+			   coredump->submit_process_name, coredump->submit_tgid,
+			   coredump->submit_comm, coredump->submit_pid);
+
 	/* SOC Information */
 	drm_printf(&p, "\nSOC Information\n");
 	drm_printf(&p, "SOC Device id: %d\n", coredump->adev->pdev->device);
@@ -877,6 +887,12 @@ void amdgpu_coredump(struct amdgpu_device *adev, bool skip_vram_check,
 		}
 		coredump->pasid = job->pasid;
 		coredump->vmid = job->vmid;
+		coredump->submit_tgid = job->submit_tgid;
+		coredump->submit_pid = job->submit_pid;
+		memcpy(coredump->submit_process_name, job->submit_process_name,
+		       sizeof(coredump->submit_process_name));
+		memcpy(coredump->submit_comm, job->submit_comm,
+		       sizeof(coredump->submit_comm));
 		coredump->num_ibs = job->num_ibs;
 		for (i = 0; i < job->num_ibs; ++i) {
 			struct amdgpu_coredump_ib_info *ib = &coredump->ibs[i];
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h
index d62031369e56..c0192d0c583a 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h
@@ -81,6 +81,10 @@ struct amdgpu_coredump_info {
 
 	unsigned int			pasid;
 	unsigned int			vmid;
+	pid_t				submit_tgid;
+	pid_t				submit_pid;
+	char				submit_process_name[TASK_COMM_LEN];
+	char				submit_comm[TASK_COMM_LEN];
 	int				num_ibs;
 	struct amdgpu_coredump_ib_info	ibs[] __counted_by(num_ibs);
 };
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_job.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_job.h
index 18e788f0e790..0a6263781387 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_job.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_job.h
@@ -100,6 +100,12 @@ struct amdgpu_job {
 	bool			enforce_isolation;
 	bool			run_cleaner_shader;
 
+	/* thread that submitted the job, for the devcoredump */
+	pid_t			submit_tgid;
+	pid_t			submit_pid;
+	char			submit_process_name[TASK_COMM_LEN];
+	char			submit_comm[TASK_COMM_LEN];
+
 	uint32_t		num_ibs;
 	struct amdgpu_ib	ibs[];
 };

-- 
2.56.1

