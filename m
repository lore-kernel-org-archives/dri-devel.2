Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7A4A606A683
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 18:42:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lX3u2iho
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 42F6610EBFF;
	Tue, 29 Dec 2026 18:42:54 +0000 (UTC)
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com
 [74.125.82.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3B70910E983
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 18:42:48 +0000 (UTC)
Received: by mail-dy1-f174.google.com with SMTP id
 5a478bee46e88-38a3a7cb097so12210762eec.0
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 10:42:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798569767; x=1799174567; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=c9yRGLGp7d5tzozr5I6+AmXKrh2Z0U/0vIZsqE6q8EQ=;
 b=lX3u2ihoN+yvBxtMG6zUgXp2nR06Lys77VK3+l44SLxKUWTh/05ODVs0BwpJ8QHvAl
 aOaZXg+XiDSjv2NSm4rWUV9ckrXVTso+8ZVLLB+GhzyRlkFiSxyA0vmR08V2PHyLNgsc
 D2R3/4+4eC9o6++QLIoX1g4Q+KulSHPY2NCrbJEcqBBghSGTKhwxHeEbceE4HtVyw8Ci
 9/mfWtKo362vVN0hyTJkPrxpoxxi6Lo07wt29bWghviZSEPXY8STpWHG32woU5RgUCHf
 kdfo8zjB/tLsnKikvJKLD0b82E7IXwd9Fw0AQP0szgvThdEn4GSQX3lLPFalonNXP6Kf
 gZWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798569767; x=1799174567;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=c9yRGLGp7d5tzozr5I6+AmXKrh2Z0U/0vIZsqE6q8EQ=;
 b=gvvBF+mo89tHxoyOi9ncDk4Hv0j2TCHXXcnulFSiRqQMVVSYtB0nh80yl2WuesXSUI
 RVL0FtNwdj3R+YlOGT2yojtZgMMnvEd+BZjagXHjiL30DYcazSsRppgHvYAUp0g/DMeI
 sY3WWq0pG9/PH+7JUpls8wPNRy+k2tDr2u5oXoP4/VhWMO+q3N+LYj1XboipMOFMFym5
 v+Sb9d1aIfDeC9sP96QSOflOe0pBvuMjjxifi2IVO0WGPma5i4RJ7NRyQj9QAltZn1zI
 2mDkR2IZAiA4s8k0iZbIqZE/qrTJ2Cy7f8QDeSxsiV6yEXiFMRDIoDcaJ4gIHhCghgBI
 rfKg==
X-Forwarded-Encrypted: i=1;
 AL+hErHCO9xxRKFYfWo3ZMPsSPvoGuoqgIZ+dp8rdo7iAHQjix1wfgpbNoSv9XzGhQhSSdSKSjl/BhpotQE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFL3u6tTvrDhxbBtw1DiOEHIzIzSIQSH+ENukpTxt0gIEWRbLsf
 3OdXv+xwhk0PzWwisoxQgCYRuOYhJmizGeJbcAmZ5yeoCNqlPv7wFqt9
X-Gm-Gg: AZFdTZcWei5UG18kKt0HywuP17jDilL0LjCcc+kc3X5kBNF9fGg5dPT33IlmTUqcGEm
 NGERu+UXVMMpiQeqseM7bjtOHXFVmZ5i8ghZnOsYlloni6dY75OJ1v9ayvBWXI/noZf2oJkzXfR
 CwdUhMwDm51NZoQjo26qwLHIn31jpTSHM353uI6X6J+m/TKGsLblLu5mEkd/BLuPhRrerUnx5pe
 8bK5O321jPbm9rLAiUEyk4IDy6l5LNGEQeUGd4GI+KwRuzE7Zn9akZRYeVMqmp5PSgtXzYziAGh
 iY1xaFn0+c/7Aoq8VRN0GEM/8ojM6OXlI9e9p7K4VM0NVbqkRQOh8DvphB8OjbkxZMttpOZZ8lZ
 OxNlcq0nLzd2ahwPYD4AZsmrgDo/SPrZHZmatnZ/pFpAOqiSPYtUHtD7Yo3cxxZjZsQLVtOhh5U
 Wsp+iQl7EaOry2EE1k8VbGAGXRFBLMGApV5Nj7O/pUCVzu8IB74q/h3gel3Pc0Rc2IqzXrYY5B8
 NNXbfLnXvwOD832UnpbRm+vMtODA+ggc43n6bDWy14mCF6ZJwOcmGRVaiki406r4w0f37IynPN9
 zzupfVPB9CL41WSPhxpnRjHOh2ifocdcol9/rkb2fbShpFYMhHugJj/wjEjqvvSkQHmlt/jJUT/
 AAuxp9AGW7qOC
X-Received: by 2002:a05:7300:1825:b0:38d:d54:5cea with SMTP id
 5a478bee46e88-38d0d545ebfmr27684145eec.29.1798569767184; 
 Tue, 29 Dec 2026 10:42:47 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d4f4535c9sm22381291eec.5.2026.12.29.10.42.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 10:42:45 -0800 (PST)
From: Wahid Khan <wahidzk0091@gmail.com>
To: airlied@redhat.com,
	kraxel@redhat.com,
	dmitry.osipenko@collabora.com
Cc: gurchetansingh@chromium.org, olvaffe@gmail.com,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 simona@ffwll.ch, dri-devel@lists.freedesktop.org,
 virtualization@lists.linux.dev, linux-kernel@vger.kernel.org,
 Wahid Khan <wahidzk0091@gmail.com>
Subject: [PATCH v5 0/4] drm/virtio: fix failed resume and suspend races
Date: Wed, 30 Dec 2026 00:12:33 +0530
Message-ID: <20261229184237.3310076-1-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Patch 1 is the v3 patch, extended. A resume which fails leaves the driver
bound with pointers to freed virtqueues, which an unprivileged client of
the render node can then use. Patches 2 and 3 fix older problems on the same
path which the reviews of v3 pointed out. Patch 4 makes the ioctls fail on a
device which did not come back.

v4: https://lore.kernel.org/r/20261229170049.3268035-1-wahidzk0091@gmail.com
v3: https://lore.kernel.org/r/20261229092616.2927058-1-wahidzk0091@gmail.com

Changes since v4:

 - 1/4: sync a dropped transfer through the drm_device's parent, as
   vgdev->vdev may be gone after unbind.
 - 2/4: wait for the workers before a queue is stopped. v4 could lose the
   release of a resource on a normal suspend.
 - 2/4: wait for running kicks before the device reset, not after it.
 - 2/4: drop the unlocked looks at the virtqueue pointers which a stopped
   queue covers, and make virtio_gpu_wait_queue() static.
 - 4/4: fail opening a buffer handle too.

Changes since v3:

 - 1/4: a resume which failed now stays failed. v3 let a later suspend and
   resume bring the device back, although the guest and the host no longer
   agreed about which resources and contexts existed.
 - 1/4: end the waits of dropped commands. mmap() of a blob slept forever
   and blocked the next suspend. A UUID request would do the same.
 - 1/4: do not cache a capset which can never become valid, give the pages
   of a dropped transfer back to the CPU, keep the panic handler out of the
   missing virtqueues.
 - 2/4, 3/4, 4/4: new.

Not handled here:

 - KMS updates still report success on a device which failed to resume, as
   their commands are dropped.
 - obj_restore_lock can be used after mutex_destroy() when an object is
   freed after unbind. That is older than this series and is already
   addressed by other patches on the list.
 - 3/4 could instead be done in the DRM core for every user of the suspend
   helper. I kept it in the driver.
 - Bin Luo's "fix teardown workqueue UAF and unplug BO leak" also releases
   the objects of dropped commands. I will rebase on it if it goes in first.

Tested with KASAN and lockdep in QEMU on virtio-gpu and virtio-gpu-gl, with
failslab failing virtio_gpu_find_vqs() during resume, and with hibernation
without the fault. The lost release was reproduced with a debug patch which
holds back a completion: v4 dropped RESOURCE_UNREF in 3 of 3 runs, this
series in none of 5. The other races closed by 2/4 were not reproduced, and
the UUID, panic, PRIME import and dropped transfer paths are checked by
reading the code only.
