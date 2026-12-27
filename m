Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6375606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 17:20:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NVDB4juy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1D08F10EA6A;
	Sun, 27 Dec 2026 17:19:59 +0000 (UTC)
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com
 [209.85.128.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6199510E23C
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 10:25:09 +0000 (UTC)
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4bdc46187d0so30690585e9.3
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 02:25:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798367108; x=1798971908; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=QcZeOym1XIcpMnKzeVzrkLq1n7+L+L00YMkAGwl/eMo=;
 b=NVDB4juyNLFvKhWjKe7Tfyj2UyGt8STJjdqBbwBz12wsplHSR7RSpxNVUQh/JezEVt
 cIOXtkL6qjrITe5Qo1SuFWlh/imrSs8t2+XkG2UxQPbmVGSWqHYspHf4+xhjCpzQUMdG
 K/w659G0HJmkF/K5YDjylOn8i91Bx7L/sar/cAeV9+dT5vlhXvaUuFXzPAj4dPCVYsc1
 NjMRAlmRYetcSvtOkVKeAvMyPGviRUZ+w6z8ghvPk7iJUr7j233qCqiJDo994i8pCBgu
 mHL5iZF+vromQwB/ggSF/+sMuys9Aoe7N7LNRKKhKOrczBtMmTwAzGWc2SdxNhS8GJLZ
 NSrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798367108; x=1798971908;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=QcZeOym1XIcpMnKzeVzrkLq1n7+L+L00YMkAGwl/eMo=;
 b=k9+WUNyKyERWHbDA08aoazXoVDj75OEaHhIt9/lAM3ejX48ff3EE3/6KbxUxKEc8Af
 8eSmOfDPRmddBls9hKFIX1rdF2RzIO0iM1SoNoYjcMu0vcZHeUPJc/LAsSJvvkwRAMs4
 K+3Y3jaJhRfWylrEqaZkBVpCq4lk+n4rJR/PB/3nAeucohEdztfqxeHmJnoDijYL8Vzz
 0KdqlyAruxs/Ov4Vkq44uxsUjEyDH8urAwxaZAMNk20k41D6zNyUOaZfmhY1WmrnPT5C
 lrOYFRT4P+FgsQred9JxJaVmRvVP9PoRMEZJTMt/XWrkSTFnrPjN/RLPWFJFEkCMXHi6
 Gi6A==
X-Forwarded-Encrypted: i=1;
 AL+hErHjnRvcEAaErCGe9nk1FJ6MdRWUa728qwoxbyqCgt/53W2xP9F7ypqVVhrweKJu8RrK6DDiLZnBoFM=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGJQN8amK4duYku5Tbj+9DdHQyA2V+dpsn/S88q8cESjX+1q5Ti
 1feht75LEyzuMtwQ2Tvdb9fgnf+1KHngrXsiHh518paEHNsZbSU2YHQ/nD0KjA==
X-Gm-Gg: AZFdTZfHPEfRBvW5ijk0YTKgXoyfB4ywJgIEajrtnLhgtvK0xm5mKGCJ6NvuMXCN4Co
 hLpdF7QBSqgf0efDrr9ejxCgc69BIvcLd7k/Vu+48ItAhOrCGxu9H1LXnUnBhTRioO+i6jm76jK
 RS4w7A3PFyXw7EPoR6XrGCi5ENgl85N146OjuPSyKGu9Ghhgh7BWsHl7BkZZIU/DqXyKe6BtvxH
 QsGCwMJq5y3Zx/i7ao0Lx2Ovvzz95P8L8wqDQAe1+u6LX5076/+2BKTWVksR1B4/ijs0JzyxqFg
 sicLuSB8TXxopqodhR7dJ/Vps/Mkm8rxZxcHhEwdf/KgtMT2/2OYN6DHNWVkBGJ3P6Abktx4fsp
 pr2+Orbtq6I8Y73wv+l8s1GGTVJEsLHtL9mFjj2XAG/55+Yus8so+m6u3CRuFPAITXNlvjISJI/
 SS6+XkiQgD/+pX7VzNpzotRXsr7aY+cZ65hrii8Wy9Yb6m/ICIFTMOVqZsjkLmGgPNcVVqhzTJd
 yu6GH5RxYYxCHdMfrvFt4M5JQfZzLgQjGFH6WaQeLPyFS7QnLqzhFKyNffdxUo8dyngnFwCKIAo
 lLy/l/RAXBzuRM5ONcC0oupkDkJHYz/Y8/ZWmA==
X-Received: by 2002:a05:600c:4ed3:b0:4bd:b775:74eb with SMTP id
 5b1f17b1804b1-4bdcf8b89fdmr280627225e9.29.1798367107604; 
 Sun, 27 Dec 2026 02:25:07 -0800 (PST)
Received: from fedora ([2a02:587:201e:ce00:efa8:cae3:b27d:ee5])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2e93f2sm632685115e9.5.2026.12.27.02.25.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 02:25:07 -0800 (PST)
From: George Karagounis <taterraster@gmail.com>
X-Google-Original-From: George Karagounis <mail@taterr.org>
To: Lyude Paul <lyude.paul@maintainer.cc>, Danilo Krummrich <dakr@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 nouveau@lists.freedesktop.org
Cc: mail@taterr.org
Subject: [PATCH v2 1/2] drm/nouveau: Replace create_singlethread_workqueue
 with alloc_ordered_workqueue
Date: Sun, 27 Dec 2026 12:24:53 +0200
Message-ID: <20261227102456.7865-2-mail@taterr.org>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261227102456.7865-1-mail@taterr.org>
References: <20261227102456.7865-1-mail@taterr.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sun, 27 Dec 2026 17:19:51 +0000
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,T_PDS_OTHER_BAD_TLD,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

create_singlethread_workqueue() is deprecated. Replace it with
alloc_ordered_workqueue() in nvkm_disp_new_().

create_singlethread_workqueue() passes WQ_MEM_RECLAIM, so keep it.
disp->super.wq runs the display modeset supervisor handlers
(nv50_disp_super(), gf119_disp_super(), gv100_disp_super()).
nv50_disp_atomic_commit_core() waits for the core notifier, which
hardware completes only after disp->super.work acknowledges the
interrupt; out-fences are signalled afterwards in
nv50_disp_atomic_commit_tail(). Reclaim or TTM eviction waiting on
those fences must not starve this workqueue, so the rescuer is required.

No functional change intended.

Signed-off-by: George Karagounis <mail@taterr.org>
---
 drivers/gpu/drm/nouveau/nvkm/engine/disp/base.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/base.c b/drivers/gpu/drm/nouveau/nvkm/engine/disp/base.c
index d44c4316a578..9c1d5efb1f1c 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/base.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/base.c
@@ -249,7 +249,7 @@ nvkm_disp_new_(const struct nvkm_disp_func *func, struct nvkm_device *device,
 	}
 
 	if (func->super) {
-		disp->super.wq = create_singlethread_workqueue("nvkm-disp");
+		disp->super.wq = alloc_ordered_workqueue("nvkm-disp", WQ_MEM_RECLAIM);
 		if (!disp->super.wq)
 			return -ENOMEM;
 
-- 
2.98.0

