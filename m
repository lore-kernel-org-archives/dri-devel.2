Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51832606A68A
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 21:53:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UJLm7QLv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B614610F38E;
	Tue, 29 Dec 2026 21:53:36 +0000 (UTC)
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com
 [74.125.82.169])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E236610E387
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 21:53:29 +0000 (UTC)
Received: by mail-dy1-f169.google.com with SMTP id
 5a478bee46e88-387486ad5abso12605156eec.0
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 13:53:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798581209; x=1799186009; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=zoHLJZQLI7Af6kb4G9t3l43cUZDHjqyEauZoa/ZJt8E=;
 b=UJLm7QLvGwdWih+rpPsLw1O5ooKxLMXVYp8bDW24AID3/Bn1y2oKbi6jN0yVZ3n6gl
 6n2aLjxgFGpXJ+j5fPKgglMYWzNLwp/GITbIo03p1katL8qYJHgoz9ehXAqaFHjbzvE6
 UTTTZ909Fwo+xv/fFXLHGm9ZzOgBYqMUfb8D8Qe0PcANn8/YG85Pihb1iFHhitf3beyy
 N1mTZkMtNT+iw7BnaON6uRjtNJ2FsGgjotWErh/1Nlu7+aihnW2w28HR0KC4pg6aiXQZ
 Xrt1/skQIMXLpAfkURkQvkMQZ7rmPOUTx/qioClJIBlWaFwxKY2FKzbx9/wuoqmsF2hl
 eDTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798581209; x=1799186009;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zoHLJZQLI7Af6kb4G9t3l43cUZDHjqyEauZoa/ZJt8E=;
 b=mYp1k+qhCdRgUAlbCBwmivIZCjMQW49caFSSNd69cd7kOONykaMNDLHBJ8pZe9TWs5
 fLmkWxmrttS5cPyG7/uDIasQlXvmvkBmFAaiRJcRLnWh7yjs7U86oBdw/JyppgajLKsu
 OTh+DtfBl2DX1J0ODAaidhejpfhcE/bJO88KWYgFnSjj7loo1sE+nXeIGvLOEy/bP8EX
 CffG7hMnBOrMBmr6U7SrqNXPc8KRid4953rNfYMygF9f186b6VxIOVFVpEHAilaEIPXW
 uotLTnbYegCfWoEuPbPkGov4GpDxt1JfXpim4Fp9Ja1h/dEVkqUBQR6lscISeOVbAd3d
 EjOA==
X-Forwarded-Encrypted: i=1;
 AL+hErGO8ewcZP6jSGy5/xTMdeu7TXHhJjpvvTrPdo3UByUV6z+XgiS2fxxnmVA3Rsosz3Ye384jAyLIWYI=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEAb1wLmpLT5XNOVbPHe/BeHLVjwi7vetNTEMki3gH3Y5Yzn7tD
 cN6R4Cfazc9cuBFbHJliiEh9GoaCrRXcyOqEb5Z7+zmRk6jE5785QKxB
X-Gm-Gg: AZFdTZfzSYenWXAcs7uz4s40Jf3g03cHZKjbxnNY/EJiX4qrjgP7qG0nVeK79jV/0Lm
 ekHIcqeCakXmb5BcIyHC41xyHiNogtoFA/4sY3HqfkUMxV2S4Z2GlORs+UhtUo1Kfn1uqKSNUBk
 5kLgbQ/s1F9uPHvkKq0pxBNa7YfmJkjYO0gr4v6QcBfMcB+2TURHU5107ec47jDv1qGtLNAV+OQ
 fv8+tBn0ymKE9NJ5HD7eqYgWvzrx+qXunUKZ5xqZO5W6gQNZ3sVeZDR7pSdDck4j30O/a0tebBL
 3Lg428e1mQ+41mmYje5WRvMWD6DJjYriUiO9CLqctcMe1aSXOx2Tfloz9rLfJxk6JSF2WYNOA/n
 I3DZ1nrqadvQmnrfIkqDAjwOIaesPnVbpmmSpMOeuIjb6HFYPF4wzEEcS50oMW2UoHQVzPA0OSK
 s4+P9Hdv/KsCtgtNKgTRnuFOj/k+2RFL8xyyyLZVk65b+8JKLMd4trP1r21pSdOc9R6GXLQ4Gsz
 go8kjk1F7oUyGKQSVBsQzDbm/jMH+qhfYNDF1AKUwMblzL/9YumZxFubC1YgPiOXUV2+Jb5duDA
 2mAbbRa6GUSInEgWYzQX/NDQvOjMT6hdledyBn4mhqTwK9YYEYKcgYNZjfuWvxBXxeXGZ3WLGn1
 uRZFDZSU0fHAN
X-Received: by 2002:a05:7301:9f04:b0:385:4c54:3c8c with SMTP id
 5a478bee46e88-38b180cde9amr35751036eec.1.1798581208980; 
 Tue, 29 Dec 2026 13:53:28 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d1f6b7ad0sm66359840eec.12.2026.12.29.13.53.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 13:53:28 -0800 (PST)
From: Wahid Khan <wahidzk0091@gmail.com>
To: airlied@redhat.com,
	kraxel@redhat.com,
	dmitry.osipenko@collabora.com
Cc: gurchetansingh@chromium.org, olvaffe@gmail.com,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 simona@ffwll.ch, dri-devel@lists.freedesktop.org,
 virtualization@lists.linux.dev, linux-kernel@vger.kernel.org,
 Wahid Khan <wahidzk0091@gmail.com>
Subject: [PATCH v8 0/4] drm/virtio: fix failed resume and suspend races
Date: Wed, 30 Dec 2026 03:23:15 +0530
Message-ID: <20261229215320.3412961-1-wahidzk0091@gmail.com>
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
device which did not come back. Patch 3 is now in the DRM core.

v7: https://lore.kernel.org/r/20261229205106.3376485-1-wahidzk0091@gmail.com
v6: https://lore.kernel.org/r/20261229194259.3341229-1-wahidzk0091@gmail.com
v5: https://lore.kernel.org/r/20261229184237.3310076-1-wahidzk0091@gmail.com
v4: https://lore.kernel.org/r/20261229170049.3268035-1-wahidzk0091@gmail.com
v3: https://lore.kernel.org/r/20261229092616.2927058-1-wahidzk0091@gmail.com

Changes since v7:

 - 1/4, 2/4: clean up a dropped command before drm_dev_exit(), so that
   deinit cannot delete the virtqueues under it.
 - 3/4: take suspend_state with xchg() in both places, as not every resume
   is serialized against unregistration.

Changes since v6:

 - 1/4: if a capset request is dropped after its cache entry was added,
   return the error and stop using the entry.
 - 3/4: release the state in drm_modeset_unregister_all() instead of
   drm_atomic_helper_shutdown(), which not every driver calls. The Fixes
   tag now names the commit which added the reference. New title.
 - 4/4: fail modesets which use no plane too, and check handles opened on
   imported buffers.

Changes since v5:

 - 2/4: check for free space under RCU, not under the queue lock.
 - 3/4: release the suspended state in drm_atomic_helper_shutdown(), so
   that it is not left to each driver.
 - 4/4: fail display updates and dma-buf exports too.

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

 - obj_restore_lock can be used after mutex_destroy() when an object is
   freed after unbind. That is older than this series and is already
   addressed by other patches on the list. Such an object can also still
   kick the deleted virtqueue, which is as old.
 - Bin Luo's "fix teardown workqueue UAF and unplug BO leak" also releases
   the objects of dropped commands. I will rebase on it if it goes in first.

Tested with KASAN and lockdep in QEMU on virtio-gpu and virtio-gpu-gl, with
failslab failing virtio_gpu_find_vqs() during resume, and with hibernation
without the fault. The lost release was reproduced with a debug patch which
holds back a completion: v4 dropped RESOURCE_UNREF in 3 of 3 runs, this
series in none of 3. The other races closed by 2/4 were not reproduced, and
the UUID, panic, PRIME import, dropped transfer and dropped capset paths are
checked by reading the code only. Patch 3 was tested with virtio-gpu only.
