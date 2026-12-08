Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FBB1606A32D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:44:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=alrfY9CG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4F70810FC08;
	Tue,  8 Dec 2026 15:44:01 +0000 (UTC)
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com
 [209.85.216.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0CC4910EA79
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 05:10:47 +0000 (UTC)
Received: by mail-pj1-f48.google.com with SMTP id
 98e67ed59e1d1-3ae691283ecso373983a91.0
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 21:10:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796706646; x=1797311446; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hYTBenfb9yVkMx8lwIrR2o2Q+alRkgbmxlPIyqfy/8A=;
 b=alrfY9CGeQj+k4VMa5hz4KTV7Y9qIYI1YKBZGz9GH0fu5WdMpHpIr6CXCxXN3jpY4y
 jWlXhxI0kTwr9xG4dxXI8xggahL8H3qNeHrNf9ZXNbMdSgyTO/YifU5AwD4hgfVYGZd8
 Gc0nOar1ZRupytGDgGGMRkdCvHqt4AdM1nvqzGv3W3xFoar/6m9xjvca0uZGQyZJ2Bg8
 YxwWBeK/Az4aMNvTnjS9qTGIEYqxhEv3N7fNWt/8BvM1oODvSmovgveyIL7/7RxpyrKo
 L923QmUf25XODkLVoKRAyezym7Jz9TglGjdh1XdyF8m7sZjkWGJVUm37LmIRB1WXuuGT
 5ucQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796706646; x=1797311446;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=hYTBenfb9yVkMx8lwIrR2o2Q+alRkgbmxlPIyqfy/8A=;
 b=mCmEvHnyorl9C6JR8HhY9+KuqSL3uKbRz6djoIeMpTALGM9y7z65x5KNWBnxihlF1T
 ksOML0QKbwACrRvOnbEl+6deyo63OYZSjDlM2IowmzxlagTlKL7pDJsnfs4CRc3iGyA2
 ejQc8rJRahT2qFDJdjR34txTqsMCt3jLp7xtJSnsVvYiydQj9zGiExCUoSFIorfsg9Ke
 hNLBSA14ijw2swqzAEhrsKbZt4ApC32qMxyuPXcuKzDaMdFpiAdceYLaggiptkRkZgPJ
 yRhXC1bEqphHxLKyKoVL7KEucgEsdOHOzCdzFqBP1dP11/ZN+v8FMPN4ft7LHnpjQT/v
 O76w==
X-Forwarded-Encrypted: i=1;
 AL+hErHTy/o1oXgG4RwgoXMIyTQTP9MDa6QWaIt7LLUIBwNH4NuE146xlBlBKaH9BXlp1WBCYXXa3ab3u10=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEbTYDmY75CO3MG/3urWeJIcNwuxvp6X0SadKwF/Z17ofV5vQxY
 /6H63JrY6HAVUAogHieBwRLodx0uzuSU0H0GMR5fded3y4KjedWvEs4=
X-Gm-Gg: AZFdTZfDbsEB20w7cmZbIMNcQ0vRb0Xiy5xEdMpm1ROWDsFjnGzlViAwDn6jBAyfmfe
 CviY0OwIhpuYqH8vZvIQ/fhi+fExh5RiNKQnDj+GSTnz/qt4kY6EKKBaz4KZw15bt5iQ7sPqGZg
 doQCnSNK0Fe9LpvbTWSbMIqMuKh00GDNlIBMrErCrihOXeQuosHC2ZRi2aA+aDjWAlWcIOd4cJx
 g76a99YroV/XfdTNP1YynYSe+FYKyhTpzJEEaa4TmonAxtBU4TQbC0sdC1E++5crpwrnapc/Bnb
 OcsbJOW5iXebTw9QKErQmFDzolhJh0MIoMCKzIb6cHuUHjXxakk5Qku9mXhcIgSfv8v6ZDMH//r
 LbqB+HLjO2vnY+CmqmZ5cREewF5j4fXgvJdzsff+1aS+WhqZP1Q74NV5d8qcF7kTzxseikaEUXC
 U3rHIvHXHVCWjhsZ/IYn5HN9/UsbM4ZUDjwAU0Umj7k2GwJJzIGtx8Cby6ZlRkdEVOXudyRR0iO
 hWbY/BI6QEORo/uyXuEMMIwTb78I0nnzV8JnlbUICj7x+JUHjxp3P6CwVyi0O2v3gMrPpwsxLkF
 CS91EpQt1fVhYyyVdOkbEJuLDD1rIVMVxpncdWoxUIkeaiBR73i0bSfwn9RsEil4CO/eyQKDj8d
 3+6wBucXuMYZV/A==
X-Received: by 2002:a17:90b:1cc8:b0:3b3:f97d:608c with SMTP id
 98e67ed59e1d1-3b84bd6303amr1062099a91.7.1796706646428; 
 Mon, 07 Dec 2026 21:10:46 -0800 (PST)
Received: from localhost.localdomain
 ([2406:3003:2002:639c:b5bd:c7a6:ab1c:a204])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f1b78f9e55sm60152075ad.12.2026.12.07.21.10.43
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 07 Dec 2026 21:10:46 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Alessio Belle <alessio.belle@imgtec.com>,
 Luigi Santivetti <luigi.santivetti@imgtec.com>
Cc: imagination@lists.freedesktop.org,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 Xuanzhe Yu <xuanzheyu6@gmail.com>, Yige Jiang <yigejiang86@gmail.com>
Subject: [PATCH 2/2] drm/imagination: Unpair jobs when geometry/fragment
 linking fails
Date: Tue,  8 Dec 2026 13:10:29 +0800
Message-ID: <20261208051029.17964-3-yigejiang86@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261208051029.17964-1-yigejiang86@gmail.com>
References: <20261208051029.17964-1-yigejiang86@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:15 +0000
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

pvr_jobs_link_geom_frag() pairs each combinable geometry and fragment
job: it sets their paired_job pointers and has the fragment job take a
reference on the geometry job, which pvr_queue_free_job() drops once the
jobs have gone through the scheduler.

If drm_sched_job_add_dependency() fails for a later pair, the function
returns without undoing the pairs already linked, and pvr_submit_jobs()
releases all the jobs with pvr_job_data_fini() without queuing them.
Each previously paired fragment job is then freed with paired_job still
set, which triggers the WARN_ON() in pvr_job_release(), and the
reference it held on its geometry job is never dropped. The geometry job
is leaked along with what it holds: its job ID, its context and HWRT
data references, and its fences.

drm_sched_job_add_dependency() only fails when it cannot allocate
memory, so this needs an allocation failure to happen.

On error, drop the geometry job references taken so far and clear the
paired_job pointers, as pvr_queue_free_job() would have done.

This was found by an LLM-assisted static analysis tool under
development. It was not reproduced, as no PowerVR hardware was
available; the change was only compile-tested.

Fixes: 4ba2abe154ef ("drm/imagination: take paired job reference")
Fixes: eaf01ee5ba28 ("drm/imagination: Implement job submission and scheduling")
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
 drivers/gpu/drm/imagination/pvr_job.c | 23 ++++++++++++++++++++---
 1 file changed, 20 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/imagination/pvr_job.c b/drivers/gpu/drm/imagination/pvr_job.c
index b8a58d817009..5f2d4b5f6a53 100644
--- a/drivers/gpu/drm/imagination/pvr_job.c
+++ b/drivers/gpu/drm/imagination/pvr_job.c
@@ -639,6 +639,8 @@ get_last_queued_job_scheduled_fence(struct pvr_queue *queue,
 static int
 pvr_jobs_link_geom_frag(struct pvr_job_data *job_data, u32 *job_count)
 {
+	int err;
+
 	for (u32 i = 0; i < *job_count - 1; i++) {
 		struct pvr_job *geom_job = job_data[i].job;
 		struct pvr_job *frag_job = job_data[i + 1].job;
@@ -657,11 +659,10 @@ pvr_jobs_link_geom_frag(struct pvr_job_data *job_data, u32 *job_count)
 		f = get_last_queued_job_scheduled_fence(frag_queue, job_data,
 							i);
 		if (f) {
-			int err = drm_sched_job_add_dependency(&geom_job->base,
-							       f);
+			err = drm_sched_job_add_dependency(&geom_job->base, f);
 			if (err) {
 				*job_count = i;
-				return err;
+				goto err_unlink_jobs;
 			}
 		}
 
@@ -686,6 +687,22 @@ pvr_jobs_link_geom_frag(struct pvr_job_data *job_data, u32 *job_count)
 	}
 
 	return 0;
+
+err_unlink_jobs:
+	/*
+	 * The jobs will be released without being queued, so undo the pairing
+	 * done so far, including the geometry job reference held by each paired
+	 * fragment job, as pvr_queue_free_job() would have done.
+	 */
+	for (u32 j = 0; j < *job_count; j++) {
+		struct pvr_job *job = job_data[j].job;
+
+		if (job->type == DRM_PVR_JOB_TYPE_FRAGMENT && job->paired_job)
+			pvr_job_put(job->paired_job);
+		job->paired_job = NULL;
+	}
+
+	return err;
 }
 
 /**
-- 
2.50.1 (Apple Git-155)

