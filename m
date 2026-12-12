Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E4F2606A330
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 10:12:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rDkDHIuF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4CB9C10EE47;
	Sat, 12 Dec 2026 10:12:25 +0000 (UTC)
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com
 [74.125.82.176])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7DFE610EDEB
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 10:12:16 +0000 (UTC)
Received: by mail-dy1-f176.google.com with SMTP id
 5a478bee46e88-3873d290514so98888eec.1
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 02:12:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797070336; x=1797675136; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8n/5OWcP6rOqMHjAkL8WWS2tLRgZIAuCZvVye/DAIeQ=;
 b=rDkDHIuF1o4TdR6fuLiJTkE3nQY2PWeUgM9mSGTpw3ZvBn8VqPvZ3wXzGeLfkRVes7
 4YC5wBVveAP8QfCYcWoDWLy7qSnOyly6/jP2AKRexGP0NtAjPj9RE9kSP5mBVsvEPPon
 yXBcOFajWcNas/LFdN6jV3fT9yKjuZS5ML1yvRiP5mjTF2al3RDgM3Qc7R8Ufq2BkV3O
 06MZdaT63BtmmiDUf+m84zqSaKTcr2JeOLvsytfMFWzxEPKjg36U4+eQ7TusVSRqQ36c
 QFKRd1vuESYTkoF2XazWYQ/tb1bZtB+7n3UihKg1HLps0s6LaCB/Ihjq4s0+UZRJNjAQ
 kuxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797070336; x=1797675136;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=8n/5OWcP6rOqMHjAkL8WWS2tLRgZIAuCZvVye/DAIeQ=;
 b=KMNSv+S+QiaMqEYjRepkqRWO7mOWUa6pr0wKljHi9wydtqbifKbBOuPWwlZp3+Kt5s
 w6MoAVUumlpWyXRXql4UQI5X2bwBuuvsOhkTQcXZv2b73ESeMtX8HzsH9XfhGsc+Z2b5
 0igcVy+wIPxhhskwQLn+FGA/ySyFwZG7yimeG8fvatyt8adX4DZ9uscKzHmnH6MIbiyb
 Pf+qY3ssAN9rn7M6asXOFkRNLeCvxq/vKYdj+W3OHi+u011f2thWY13ZhAAipN679Bc/
 6oeZoc/kQ2sfw1/vtYokQP8x+KS3mDTZQD/HfvggsO45dnrBtcd1a0eJcLPqL/ddXK5w
 a8TQ==
X-Forwarded-Encrypted: i=1;
 AL+hErH9ht96nA+yRcpj9S8/RsNQvsXy1CocDFWMluQuSJ9d3DCUaJvroRA/uiA0H84jxBhVLNFgogpjlZ8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGm/hp9yBvCh9EFZs6Ojt7DrhQfWg0+dOyVmCmWTZIdK+DIN0Wk
 uC+a+7uoZedptMBUGos753l2UjWl8JQhDYVwzI3DvR4oSyU2DEMff8Du
X-Gm-Gg: AZFdTZdzAoID1ab1yHasXbW5eFwEgyaGgK24r8JNOYrVLTjuH3z4qjTIAWbo4UNQf1z
 Yrd4aLwNez6t4dfED4gJXgLnXBKm8SBCwPnnz68jQyc8y3Pygl4xWu2bghqqeEa2aidqhrOUSYA
 G9JWQQQv1sUn9U015aM0qM66h0bv43B4vaO9XmI+QA5/2fh3OdhUSfeQYDZlbFKjVMOU7Jc3Er0
 OuMkMPVGsaCEXn2yI++KIZx3Z7p+h4BSv+m/2kR7BKZDQuxqWjXNsM7Ey1JOS7hAV30c1witebB
 yPtTdfZSLg7S4l2ucemfBiZuXgQ0qXBGb8DOFWpmQxSEUAubn46b4VBkZLiJQkRvklgmc6rup0k
 dnAT9Xw4qkVZ3rO0WDo0C/ETMjTXaLPwvJrTxkZNhIcgqUrUwcU1q61L6vr5oFC9+G3RFVIgp6r
 o2n3nhN0ysj+Iv+RSgBjaDo1iRWT8z0NMk/OTfboAtVAyjtUOqVW8uyjvN67mK0k8raGtz2HXNW
 ykP/Z8wHXBm41c47m1ZRuCa/SfS8IisotYzoLbIVog1u5gXq66lLwP1vsOhVQZXfTtETlUF0ri1
 2cq8SZNFVI4rbz5/26h0+IrRrcYpaW0qO01QNqMuRPcfdpEZpQ7mDzW9UXJsCJlVGWHkuV0l+ru
 VZ9Y=
X-Received: by 2002:a05:7300:828a:b0:36d:cd5d:d809 with SMTP id
 5a478bee46e88-389f47d1e9bmr2180342eec.1.1797070335631; 
 Sat, 12 Dec 2026 02:12:15 -0800 (PST)
Received: from DESKTOP-CJ1L666.localdomain ([211.198.99.62])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f76dcca8sm5482714eec.20.2026.12.12.02.12.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 02:12:15 -0800 (PST)
From: Jiwoo Kim <arpe1618@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>
Cc: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Anna Maniscalco <anna.maniscalco2000@gmail.com>,
 Julius Bairaktaris <julius@bairaktaris.de>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: [PATCH v8 3/5] drm/msm: Reject VM_BIND maps of _NO_SHARE objects of
 other VMs early
Date: Sat, 12 Dec 2026 19:11:50 +0900
Message-ID: <20261212101152.1472-4-arpe1618@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212101152.1472-1-arpe1618@gmail.com>
References: <20261212101152.1472-1-arpe1618@gmail.com>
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

A _NO_SHARE object shares the resv of the VM that it was created for,
and must not be mapped into another VM. It cannot be exported as a
dma-buf, but another file can still open it through a flink name. For
VM_BIND, the only check is the GEM_WARN_ON() in msm_gem_vma_new(), when
vm_bind_job_prepare() creates the VMA of the map. By then, the VMAs
that the map replaces have already been removed from the VM and their
unmaps queued on the job, so the ioctl fails with the pages of those
VMAs still mapped, and frees the job without applying the unmaps or
dropping the references to the unmapped objects. If the map was the
first op, the VM also stays usable.

Check this in vm_bind_job_lookup_ops(), along with the other checks of
the handles, before anything is changed.

The patch and its changelog were drafted with an AI coding assistant.
The issue has not been reproduced, and the change has only been
compile-tested.

Fixes: 2e6a8a1fe2b2 ("drm/msm: Add VM_BIND ioctl")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-264827@kernel.org
Signed-off-by: Jiwoo Kim <arpe1618@gmail.com>
---
New in v8, for the first issue in Sashiko's review of v7 patch 3.

msm_gem_vma_new() keeps its GEM_WARN_ON(), which no VM_BIND map should
reach anymore. Outside of VM_BIND, get_and_pin_iova_range_locked()
rejects _NO_SHARE objects altogether.

With this, msm_ioctl_vm_bind() only fails after vm_bind_job_prepare()
has queued unmaps when a memory allocation fails: in msm_gem_vma_new(),
drm_gpuvm_bo_obtain_locked(), vm_op_enqueue() or sync_file_create().

 drivers/gpu/drm/msm/msm_gem_vma.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/gpu/drm/msm/msm_gem_vma.c b/drivers/gpu/drm/msm/msm_gem_vma.c
index 27aaabf8bb83..10464b01a37e 100644
--- a/drivers/gpu/drm/msm/msm_gem_vma.c
+++ b/drivers/gpu/drm/msm/msm_gem_vma.c
@@ -1227,6 +1227,18 @@ vm_bind_job_lookup_ops(struct msm_vm_bind_job *job, struct drm_msm_vm_bind *args
 				   op->range, op->obj_offset, obj->size);
 			goto out_unlock;
 		}
+
+		/*
+		 * Check this before anything is changed, see msm_gem_vma_new().
+		 * Another file can open a _NO_SHARE object through its flink
+		 * name.
+		 */
+		if ((to_msm_bo(obj)->flags & MSM_BO_NO_SHARE) &&
+		    obj->resv != drm_gpuvm_resv(job->vm)) {
+			ret = UERR(EINVAL, dev, "_NO_SHARE handle %u of another VM at index %u\n",
+				   op->handle, i);
+			goto out_unlock;
+		}
 	}
 
 	*nr_bos = cnt;
-- 
2.43.0

