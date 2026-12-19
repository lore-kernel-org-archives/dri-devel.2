Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C944E606A32F
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 18:32:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=volbbUEM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2C8AA10E7AA;
	Sat, 19 Dec 2026 18:32:11 +0000 (UTC)
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com
 [209.85.215.176])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7A62510E7AA
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 18:32:03 +0000 (UTC)
Received: by mail-pg1-f176.google.com with SMTP id
 41be03b00d2f7-cc751eddf25so2194230a12.3
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 10:32:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797705123; x=1798309923; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kdcOdWpmBsWUb6EMW6NCH7cSbr8R4nubujLjZ4f/Dws=;
 b=volbbUEMOpHqN8r1gOkMcOxrLKcGiCDb+/ft8CdQoEIH4G0pDChX/2sug79yz6GYDT
 aJxhnl7V2xTGdKj5Zk+6YZJ7avGtx1X1/iWUmQM9qTDbJ4ZqExG6yYNa5xzPlZJOj9l+
 uNiTbHsNzJ+XzZvnv40czV60FjnGlFcgh/NipkzLCFvCzOQDwWzNStbOR253PMd55KH5
 wr4TwuKkDoQrHpJGKmC4BNYrvWENuM0XjArAJXyjfSHu34KU4zUfrpvAdiVUSJZ1ecp0
 XsAImk0Nx5vttX4C0fInTX51G6UW68DsIF63r4HCHkBAIOFkv6qmTbU909T2LTZTQPiD
 LDSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797705123; x=1798309923;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=kdcOdWpmBsWUb6EMW6NCH7cSbr8R4nubujLjZ4f/Dws=;
 b=DCrO6Q58f/6jQ4GoxJVSWIksII47n0R8O7+DjC28CV4nyTiNRP5ujphjtsjm/STQGv
 gIIyeXooop87XH7YRVDSODEUii1//cNOeMQnXVK+TSBmRyyP2tLCeiNKG7cZksPVIYd+
 EWl9XqSCev6k/EV2r4Sbdk2XNOW5PIrudJjdVI73s10t6jQzdaW4wIJJeYwrV1QjdDnl
 w4i1gqfypLAcYj3ZlEGijxdBWXMuE9yOuNLUvvkKzG6TGrEwz7N0oCuqE8QFByEMGheY
 S6jDWbKJia//huGh2AWm9oYGi1Zt++I8IYGmvy2cbEx7C5rsOLFPTAP+lMsL2mhK3HPL
 8ACw==
X-Forwarded-Encrypted: i=1;
 AL+hErEIThjt44Odc1cbNqAuDRFPCHmmAxAFiiixv39/IJlXb4jBEW5GVQmNEQqmR31C+w7fUoxb66WtUnc=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHiTGy9wzrTdg575uVU0pvRZ0EOXV45woSwrBj5EYfu/U0TohGU
 eh/M9hGHRg5TUvYFbsqgLJnhrggqDdjkZPx/m5Q/awfOKCUBHX5b+rDp
X-Gm-Gg: AZFdTZdFhNGBwIaaqr3n/HrSTAhFdk6thmleiFfI9y9Zlz+T7XbLXbtzc4v5CLtSh8C
 iQWgEwQX7X6gXoXe6tfIwRnwau2GuRRYd2p4zZTppc/XXM80REFn3zoflI2rumnLu8+rXzHnh+7
 fHkZHs9h/pcBL9ee0PULS0/jPkkVQ0QSUmcBrhs2S14MRaIthcmoyZx56hmes/f7qkcG3wqV6GT
 0AH9G0oa40N1yl7R9TSbS0fQFuhvekvO6L7SK79BIydmqnJ6Nj0HmqGuap8BCp7uWOX27VdgDsr
 tb/WH9BZDYfzU+f9w8l7VoKNGxb+o4wi+N8G6iksGeYPEJqU9DYCAyp11BFJ2ORSKilZbQJglK9
 HJ8MZxralA3WWT0erO2UVDDwXE5gmpFjhKPX5GdPW3wzlcno9WsvgJMDUMppL01kTXEY89oGAtb
 cWJSJR6iQg1LSNECJASjf7qIktB+Za2ezpWzMQnCwaoHriPpWGXWp74yTpyeawhnTqWLz2Ozv4w
 F7ElQWPcT8FqnNC0LxZF40FedKtJ6Wf7+G83GJia3nwLrhhD9ZsOULZwNXZKokAtjCutgHGcYxw
 s9KyPDFq/eAettI9DADIBc4NfqP4P3ftxi29Vlt0NxelLh9dRA7i4l7EDJHupX8RDxinYZecig=
 =
X-Received: by 2002:a17:90b:2d84:b0:3b9:5a39:fd2b with SMTP id
 98e67ed59e1d1-3b9b34b854amr1807450a91.9.1797705122802; 
 Sat, 19 Dec 2026 10:32:02 -0800 (PST)
Received: from IdeaPad.tailceb3a3.ts.net
 ([2401:4900:1c52:7e2d:ae38:cc9:dee9:6aea])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9bd24664csm1524579a91.2.2026.12.19.10.31.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 10:32:02 -0800 (PST)
From: Daksh Sahni <swizzguy76@gmail.com>
To: karol.wachowski@linux.intel.com, andrzej.kacprowski@linux.intel.com,
 ogabbay@kernel.org
Cc: lizhi.hou@amd.com, dri-devel@lists.freedesktop.org,
 linux-api@vger.kernel.org, Daksh Sahni <swizzguy76@gmail.com>
Subject: [PATCH v2 3/3] accel/ivpu: Reject imported BOs as preemption buffers
Date: Sun, 20 Dec 2026 00:00:15 +0530
Message-ID: <20261219183015.155097-4-swizzguy76@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219183015.155097-1-swizzguy76@gmail.com>
References: <20261219183015.155097-1-swizzguy76@gmail.com>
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

DRM_IOCTL_IVPU_CMDQ_SUBMIT requires a user-supplied preemption buffer
to be non-mappable and enforces it by checking DRM_IVPU_BO_MAPPABLE.
Imported BOs never carry the flag, yet they stay CPU accessible: a
dma-buf from another driver is mapped through its exporter, and a BO
from DRM_IOCTL_IVPU_BO_CREATE_FROM_USERPTR is backed by the caller's
own memory. Both pass the check.

Reject imported BOs, which include userptr BOs, as preemption buffers
so that the documented requirement holds for every BO type.

Fixes: 0bf37f45d5c4 ("accel/ivpu: Add support for user-managed preemption buffer")
Signed-off-by: Daksh Sahni <swizzguy76@gmail.com>
---
 drivers/accel/ivpu/ivpu_job.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/accel/ivpu/ivpu_job.c b/drivers/accel/ivpu/ivpu_job.c
index 3d1ba1aa7eea..8a866a5b9860 100644
--- a/drivers/accel/ivpu/ivpu_job.c
+++ b/drivers/accel/ivpu/ivpu_job.c
@@ -874,6 +874,11 @@ ivpu_job_prepare_bos_for_submit(struct drm_file *file, struct ivpu_job *job, u32
 			ivpu_dbg(vdev, IOCTL, "Preemption buffer cannot be mappable\n");
 			return -EINVAL;
 		}
+		/* Imported and userptr BOs stay CPU accessible regardless of BO flags */
+		if (drm_gem_is_imported(&preempt_bo->base.base)) {
+			ivpu_dbg(vdev, IOCTL, "Preemption buffer cannot be imported\n");
+			return -EINVAL;
+		}
 		job->primary_preempt_buf = preempt_bo;
 	}
 
-- 
2.53.0

