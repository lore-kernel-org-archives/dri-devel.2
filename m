Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4ABA606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 09:33:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=syzy2mxC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9557910E097;
	Fri, 25 Dec 2026 09:33:17 +0000 (UTC)
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com
 [209.85.221.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3D01110E123
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 03:28:11 +0000 (UTC)
Received: by mail-wr1-f53.google.com with SMTP id
 ffacd0b85a97d-4f10ba7c9beso2376973f8f.0
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 19:28:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798169289; x=1798774089; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=mq4H4FGrbG850CgOFUockdYUK1uRSIMBkHMv4XGLMPI=;
 b=syzy2mxCQYZeksQdVjPx/HytxXxGbmZsXzCAZ1a5Xu7+FeKvL1tr2Boj2NRk+Q+tzp
 D8Buvt73OpS9whdz1cWQHJEYqAXjSxQnwpeW0mZ676WyAjfr2kDMHXB+H2R2ti09/rIv
 i3LS3W4e/0UdV01YTcr5RIoRQwu23FXg8BPXIqPq31R+q7uaMkd6+3MVHOlZCI/R+khv
 X9wgfnn1PIbqRzPZhhxTSjn50hbBvDLNYwCDOlYJ1jVXhWgC57r0/DH9d8z4ZlEtTRiD
 AU8uAG7f3I3zf8Ny3084HsraD6RRxVNUJ3Cegx2300tt4gXCyWosU0Q/W3zCzuwPbUaF
 tWyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798169289; x=1798774089;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=mq4H4FGrbG850CgOFUockdYUK1uRSIMBkHMv4XGLMPI=;
 b=HWeE4D1onTlgZbo4jihzYAwEDREjnUkbTBrLnkMpyqw99dZtUjsB7wAEJziHHXp+NJ
 vRXYiovsfyY3IfQwJ1inouFCJfoLEkeNCfNKKVc+it/D4hd4ez1S31C1XKHssmkWBqfM
 X3CkztsSkzYFp0Lh0024azvsFCsIYjkZQ2JMlG/j6bfbYCXTqO6YJKsLOV9s4J1Hdo9Q
 5bOBpnU8iJ8cySU2LvR1f+ctoG6onElejSCLPFh8qGos30S7qW9ENqihbyfZ09Qp4QhX
 SHt8BQcKcJQNRmhOHcV6DY8dladhXMkOumsqAhNMVodWW4yEZ154iUuyCmKUfdJvCGdn
 dH+w==
X-Forwarded-Encrypted: i=1;
 AL+hErE+7v/lcMQCHWkWKP3K1qhdl9amDfjq+RCCrnrHQnddMflol0Oim9KzjCEB4rJhcSVrN0Yus8anurQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGnP/ECtdAGLEC5zOu+4Uk1+8c/jbRM6sZthAlWLeyc3lJfMdCC
 gzWjCgzxi08vzs4Daz2uhZOc8gfvENJzKgXSsExPBtIyKwdIWnt7Qj3J
X-Gm-Gg: AZFdTZco7c9o4b9VSs+GPeQxqcTP7cOtSmYbYJSMzwRjjirpx1Y1Jpv+Zz6Gc96ARyL
 vLCikhbr9MTC+wTsARhOUzXhJ+qeTbeesPY2FRSNS0A82ejXMGT5NMOwRbuBQ2LwQNluB/Nmwim
 7gxnWEFSqp4PEM0jEN+TQ+pnxn1yxW4yNwKC5/ZXsUR/8jKFWgmEc5QxSMY//Jmta4EhKWw5ot/
 FhDRcvG3HF/QSeSrtDFZaFrBhw6j1drmt21KONIKU9niGnQLr8qn7Zr++2XcPPkI1dCnCGSs8N7
 qGc7qmHHuIAgR4chDs1mNBM8fEzlNWWGkJDg9qv1w6HdjdkvuJ8BBg6tgy2tvT0cZ2qX+bLy3gw
 PQgw6ASNy52Oj+ahRNOoaNWt9yjqG/KCkGj/aT2WNTNvxxNdzRMdUE9vaTF91+io3YlIegYqWSQ
 6bAI0hkWMP6H+ofQVkoLA0+IZUZqUUlWYYT8DD/vzkog6NmLiw6tKe8M8MRzCM1FQnO41d8UF6W
 ObmP6TTWIn/bgYXF2p4nGJs5tSTh9+ZKIJ42olZnAkafbGdjxiCJQ3AXVYO5SQh0Koi8kZ4Ah1Y
 Wyo8LpF9o2et+SQFC7eYSucDk2wDXA6uW+9cUnozuvOUpsvsmECX1fLlHVWJBLtt7QiFqk0jYsn
 QEb8aTrbvQ3MoEFYCrRoVJjAuXPg2LP6Jjg==
X-Received: by 2002:a05:600d:82e3:b0:4bd:d38b:41fa with SMTP id
 5b1f17b1804b1-4bdd38b463dmr168900325e9.24.1798169289366; 
 Thu, 24 Dec 2026 19:28:09 -0800 (PST)
Received: from sebokgyul (20014C4E32CDF6001DBA4CC705D27875.dsl.pool.telekom.hu.
 [2001:4c4e:32cd:f600:1dba:4cc7:5d2:7875])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eff8187493sm22567515f8f.33.2026.12.24.19.28.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 19:28:09 -0800 (PST)
From: Gyula Sebok <gyula.sbk@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 Gyula Sebok <gyula.sbk@gmail.com>, stable@vger.kernel.org
Subject: [PATCH] drm/amdgpu: bring back the bo list mutex
Date: Fri, 25 Dec 2026 04:27:00 +0100
Message-ID: <20261225032700.373286-1-gyula.sbk@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Fri, 25 Dec 2026 09:33:16 +0000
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

The bo list entries still hold the hmm range of each userptr BO. When two
threads submit with the same list they overwrite and free each other's
range, and we end up with a use-after-free or a NULL pointer dereference.

Fixes: a300c90f0090 ("drm/amdgpu: Remove the bo list mutex")
Cc: stable@vger.kernel.org
Signed-off-by: Gyula Sebok <gyula.sbk@gmail.com>
---

Notes:
    Tested on an RX 6900 XT in a VM, with KASAN and lockdep. My reproducer
    crashed the unpatched kernel in all five runs, with the patch five runs
    were clean. I can send the reproducer off-list.
    
    I also forced errors in amdgpu_cs_parser_bos() and amdgpu_cs_submit(), and
    the list was still usable after each of them.
    
    Not a clean revert, amdgpu_cs_ioctl() frees the ranges on errors now and
    the unlock has to come after that.
    
    I can move the fields into the parser instead if you prefer that.

 drivers/gpu/drm/amd/amdgpu/amdgpu_bo_list.c | 2 ++
 drivers/gpu/drm/amd/amdgpu/amdgpu_bo_list.h | 3 +++
 drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c      | 5 +++++
 3 files changed, 10 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_bo_list.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_bo_list.c
index ce1d08f112a8..15b0a703fdc0 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_bo_list.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_bo_list.c
@@ -47,6 +47,7 @@ static void amdgpu_bo_list_free(struct kref *ref)
 	amdgpu_bo_list_for_each_entry(e, list)
 		amdgpu_bo_unref(&e->bo);
 
+	mutex_destroy(&list->bo_list_mutex);
 	kvfree(list);
 }
 
@@ -127,6 +128,7 @@ amdgpu_bo_list_create(struct amdgpu_device *adev, struct drm_file *filp,
 
 	trace_amdgpu_cs_bo_status(list->num_entries, total_size);
 
+	mutex_init(&list->bo_list_mutex);
 	return list;
 
 error_free:
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_bo_list.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_bo_list.h
index bde912150824..53ffe3d6af6e 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_bo_list.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_bo_list.h
@@ -50,6 +50,9 @@ struct amdgpu_bo_list {
 	unsigned first_userptr;
 	unsigned num_entries;
 
+	/* protects range, user_invalidated and bo_va in the entries */
+	struct mutex bo_list_mutex;
+
 	struct amdgpu_bo_list_entry entries[] __counted_by(num_entries);
 };
 
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
index 71e2b83faa12..044b63a3e9c4 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
@@ -911,6 +911,8 @@ static int amdgpu_cs_parser_bos(struct amdgpu_cs_parser *p,
 	else
 		list = p->bo_list;
 
+	mutex_lock(&list->bo_list_mutex);
+
 	/* Get userptr backing pages. If pages are updated after registered
 	 * in amdgpu_gem_userptr_ioctl(), amdgpu_cs_list_validate() will do
 	 * amdgpu_ttm_backend_bind() to flush and invalidate new pages
@@ -1026,6 +1028,7 @@ static int amdgpu_cs_parser_bos(struct amdgpu_cs_parser *p,
 		amdgpu_hmm_range_free(e->range);
 		e->range = NULL;
 	}
+	mutex_unlock(&list->bo_list_mutex);
 	return r;
 }
 
@@ -1405,6 +1408,7 @@ static int amdgpu_cs_submit(struct amdgpu_cs_parser *p,
 	amdgpu_vm_move_to_lru_tail(p->adev, &fpriv->vm);
 
 	mutex_unlock(&p->adev->notifier_lock);
+	mutex_unlock(&p->bo_list->bo_list_mutex);
 	return 0;
 }
 
@@ -1523,6 +1527,7 @@ int amdgpu_cs_ioctl(struct drm_device *dev, void *data, struct drm_file *filp)
 		amdgpu_hmm_range_free(e->range);
 		e->range = NULL;
 	}
+	mutex_unlock(&parser.bo_list->bo_list_mutex);
 error_fini:
 	amdgpu_cs_parser_fini(&parser);
 	return r;
-- 
2.56.1

