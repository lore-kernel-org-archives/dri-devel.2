Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBB56606A685
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 00:42:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lj54u+nP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0E2FC10E43C;
	Wed, 30 Dec 2026 00:41:58 +0000 (UTC)
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com
 [209.85.210.175])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C1D7F10E1CA
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 00:41:51 +0000 (UTC)
Received: by mail-pf1-f175.google.com with SMTP id
 d2e1a72fcca58-8b2382bf051so3462445b3a.3
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 16:41:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798591311; x=1799196111; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=lbcXyyEFO5hjESyjXhPGENF9T15czHnJ7GblBLXVdXc=;
 b=Lj54u+nPwFYTqKq4k9TRUSDY0Y7FbddlwHK/Xiu9FP8ksa2wOrVN9rEiRhEU3CbGv4
 L30l7w4wfOft6XPazXtDChXJD0vjiwKxWBsQJ+HvvmaxIkM+j72IHDhZbah0T8OZHoQq
 mpE0IatDUbGzEceD4ykGDx/4DFwDxOljvzVef0FVXouEtnVgMZHiYwgqtH60s41Qiloe
 hUU0VLx7A58k4I0jdbON8bwv0KaIPv3AsBFJOih8v2qGWv3GWY/YbaarGl9gYdApw6ww
 Y4zXBRoobN9o8zIDH6FTu9Zyk91poiFkSxYWcOZ6GLSVYN9ZrmxZvxFLBJJaxqtj/yc5
 BrMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798591311; x=1799196111;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=lbcXyyEFO5hjESyjXhPGENF9T15czHnJ7GblBLXVdXc=;
 b=kBER7l6Q2NbyYxEtokjqXY8zm/9KsHoSmJo1/L2WejA+6OfWNhXrcyXD9Qe7lU8GGF
 76pe/vRkJ0SfrTcBnPvr4t6k7b/EGJiKgS7YEcnJmIJmw1gLskLsg2tqk8ldVURVSf/s
 WLGxOpRaa4PyK6vq4zREAiBCQdM+cyJrm8RXmsve0Zgpo23nXLpPcdOsIvCjEbjKJ6RD
 zIpF3970WLIbsfb/Uhyga9+jKsHkcOeIkxwxwFsELyYycw39jmsGtlOJHCUiOjAHJyt1
 GhjDD7ICG9lO++BRvonzojd7SfiKMAhDnW8t7SY7PlRT9Mz5wNHJQXACaxpiMkgt0kRk
 YsWA==
X-Forwarded-Encrypted: i=1;
 AL+hErFc4FaWe76+325SJW7GmQM8uvoUJ7OFTq6jNEVc0UWFMq9P8kYpzqZ9JwTPBDZgxWQdulWh1K84dro=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEoTfckZm0m9sDKLF/ownoNdE8Ggcbo3sHSfI+Jy6qMi1UBT92K
 tePw78gBNhSbmGNTDgrWjnmQxg+bcGTYvYG6Lo7iTA4jHLH93yJjDziu
X-Gm-Gg: AZFdTZePi282Wc5ZcVYyHrbDqG0cx1EXNkl6bKb64frBkUhhsO3j1gh6/fDIW/hCWbq
 9QUgkwPxR2B2ap88ShBXL/mOVO4hiqpyQvh227mMiBgm+iPQ+htNTTvwWFau4zMAfFKDT5WPcLX
 G3XOCmISxnC6NpNcdq2D8j39rNSUi9eBQE3A2oirjzKrFhQ4Lchds0LRyl08Iw2QQwZIJv0ecUE
 RJILaXQXSNmlU07LA80WX7cR+3JFZaLCuZi2g3VTlczBLz/kBcaOtgz62hLC9cqcPifBmBHAf74
 PaM/QQCof//InQ728c7TV7dkmLJitpkZpT9+TZCFaSmjWYpJqXl6ryDWdKM96FmB5gPy+Lof4GY
 OUELqk2zHqE4pHMmflnsmpY1HoAgAd7aDFSB97Lor2nLaUMmPR4jds1axiCCdawuL3qfFbaMMfU
 7BVU+MvLJSesNYWgYMQHADyhuIb/Hp0LeymL2OGSbrjpztjhUyITnizwhYV9x15GUamHWNrbR7K
 cr6461n1QR5/GQJ4git7lyN9qrsTvdfkcx5oe3pDzAl0WpAbYJ3FujzafAEfX+icbNP5ukE2SXC
 c/zz1h39Ku34vWFXELDuvHFV+PSbswuqlGTOhS6hcOddB6B/KqtDrOgkFhbar43EX56rXuwnTge
 LlMQo3vljL+tHXYpC6ml5jNWX1Fk7sCpc5Q==
X-Received: by 2002:a17:90b:17c5:b0:3bb:f479:e25e with SMTP id
 98e67ed59e1d1-3bbf479e3camr15692232a91.4.1798591310954; 
 Tue, 29 Dec 2026 16:41:50 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce4a0993963sm2669604a12.3.2026.12.29.16.41.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 16:41:50 -0800 (PST)
From: Wahid Khan <wahidzk0091@gmail.com>
To: airlied@redhat.com,
	kraxel@redhat.com,
	dmitry.osipenko@collabora.com
Cc: gurchetansingh@chromium.org, olvaffe@gmail.com,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 simona@ffwll.ch, dri-devel@lists.freedesktop.org,
 virtualization@lists.linux.dev, linux-kernel@vger.kernel.org,
 Wahid Khan <wahidzk0091@gmail.com>
Subject: [PATCH v10 0/4] drm/virtio: fix failed resume and suspend races
Date: Wed, 30 Dec 2026 06:11:37 +0530
Message-ID: <20261230004141.3556022-1-wahidzk0091@gmail.com>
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
device which did not come back. Patch 3 is in virtio-gpu again.

v9: https://lore.kernel.org/r/20261229225139.3461470-1-wahidzk0091@gmail.com
v8: https://lore.kernel.org/r/20261229215320.3412961-1-wahidzk0091@gmail.com
v7: https://lore.kernel.org/r/20261229205106.3376485-1-wahidzk0091@gmail.com
v6: https://lore.kernel.org/r/20261229194259.3341229-1-wahidzk0091@gmail.com
v5: https://lore.kernel.org/r/20261229184237.3310076-1-wahidzk0091@gmail.com
v4: https://lore.kernel.org/r/20261229170049.3268035-1-wahidzk0091@gmail.com
v3: https://lore.kernel.org/r/20261229092616.2927058-1-wahidzk0091@gmail.com

Changes since v9:

 - 3/4: discard the state through a new DRM helper instead of reaching into
   mode_config from the driver.

Changes since v8:

 - 3/4: release the state in virtio_gpu_remove() again. The core version
   made a resume after unplug fail, which amdgpu relies on, and could warn
   after drm_dev_unregister().
 - 4/4: test ctrlq.stopped instead of the virtqueue pointer, and fail
   mmap() of VRAM blobs too.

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

 - Other drivers keep the suspended state after a failed resume too. They
   can call the helper added by 3/4, left to a separate series.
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
checked by reading the code only.
