Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D0ED606A685
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 20:51:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f8sms7eb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A930110F8EE;
	Tue, 29 Dec 2026 20:51:22 +0000 (UTC)
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com
 [74.125.82.169])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6D60010F8ED
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 20:51:16 +0000 (UTC)
Received: by mail-dy1-f169.google.com with SMTP id
 5a478bee46e88-38431138772so7847009eec.1
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 12:51:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798577476; x=1799182276; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=aIlllHnG38U3z9ntai1wQZnbXGo3oUUVM3y9WScVFS8=;
 b=f8sms7ebixA7Sop3ddIyiKdsKVa7UU3V7EsyKOKVaGSHNmrWT5YmgOBkWXldF0eEwU
 cB2WF93csCNhVSmMvHGmDUwISuguCqDngH5I61329CYCDZHA4PpO0oE/0k9LNKanI/GI
 a0xnB1E/uQ5QMsd/aHe6R8dL55PZQDTCAeUCehuUbb9j1wi8SLmitFvVs8mX2Kr33gvb
 71qTU+kpEOAN1qLBtH9lgjwuO7clxncUWG/Px77woKv6ZAlFWFXWzKzCiNHf/fPk+qbz
 ei0PGSLtmYJSyc0mwE6vg/CeXbtFv9m7nqoPBFL7asBIA+tKl6Lgoke6y2VrxR++oqq/
 ElWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798577476; x=1799182276;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=aIlllHnG38U3z9ntai1wQZnbXGo3oUUVM3y9WScVFS8=;
 b=S2loJqtMbkwLBNyhnRVACRIu/NAr7NQqX/JUMHL+0Rxiw92vBN9WtmkB6fO5Ky67Cp
 XkZVTKuQy0cGv0zVO7RbRVkoJkG4sKqCvthpezF8eq9AHrH7uWeCYCR/p94IKfk82A7+
 I+UZJ/oBO6a8zBCQN2Jnrjc89KlRrJDPY+U6m/5eQWrW8myo58woKQqxKUSJx5wjVURQ
 ilFThU5yxk+LnK/NbVLWffJJYdA7Mx20S6PMbe+oLv1PSNgbULldrAAxgOrrGFChjJ5K
 1OG2z2vJLc7QdRUliQYNeiBcO6nol0FRRpfMRFqi3XCQ6PbVI/jvKSvs/VZuD7nPZRgK
 pwoA==
X-Forwarded-Encrypted: i=1;
 AL+hErFnugNE1Noh7FUvs8OtNmZCNouPnZx3tH1QnVhroNeqgUw+UsXG6DEeWI4Ep0DRZ058z9FVisPfVQc=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGAtVEbrIO1A+ktq35fKe6iMek7Mcdl81MqO7IfRs/WFmtPhfCU
 kZwKCUastkh/OKr1nhULYUEjARhA6UpmcGafnMVCPVfIptMVN6/FaLU5
X-Gm-Gg: AZFdTZfsZShCMyp4GrSm8eW6O5lIntqaDualhJs70l69pKueAJ53kPbbH3UCzKMDIjO
 4cDqHvlHYXbJ0EN7bxTOeuSa1nCjWXCsMf+Fa5ApBYkqXl67seiNlOQTglYbYOkYKS9G0gAlE0F
 Z+gInS3cpZtr52OnyDc06js/th+W5lvGHieHOGyZg+4PFCoOBXUOSday9gDd9wJE2XKxQxSl4IV
 4YPhJiIsWRktsUsaW1gGC65XOZj0v26GAUra4Id2EkRoWc5aIk8z65B8p4V0LlT9T3DdbZB9ltT
 7vk3xKXPD9pqL8nApgA/xTIQ1yUHX6orq1JoBl8l4FrVCl5KUcQfOLZmLkReCk/Ar0S10Do0HCU
 zt7lCAUhiwsgT62XYq8L4AhC92SztLObY0bFeTNZkCHWianJ64WUPKkJbT6/2Cqz11ye4OdtdbG
 dbU7O2l4UI8u3r/S/yzcxHBRM2PsKwOoqO73MmD/6ltidGum107Q8WFvxQ129IjGJuIt+QJCTAe
 akKAqJXf8zxCi6/kyZ/6NQlhsMhwm+qEyksbT1B2I5Ggwl9xtwlQhDtvEjfCb8f95SbHffF9JN5
 0+p26WBXX6fDS0m7ODNATGNa1JNTN4Io6XUB6Rq2zKxcsXQSLf8FX9UwwO47kFUfs8+joKg160a
 IichvI9K1iaMA
X-Received: by 2002:a05:7300:80d0:b0:38d:9b2:6eb4 with SMTP id
 5a478bee46e88-38d09b2715fmr30733567eec.1.1798577475525; 
 Tue, 29 Dec 2026 12:51:15 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d3eff0d06sm33117185eec.17.2026.12.29.12.51.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 12:51:15 -0800 (PST)
From: Wahid Khan <wahidzk0091@gmail.com>
To: airlied@redhat.com,
	kraxel@redhat.com,
	dmitry.osipenko@collabora.com
Cc: gurchetansingh@chromium.org, olvaffe@gmail.com,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 simona@ffwll.ch, dri-devel@lists.freedesktop.org,
 virtualization@lists.linux.dev, linux-kernel@vger.kernel.org,
 Wahid Khan <wahidzk0091@gmail.com>
Subject: [PATCH v7 0/4] drm/virtio: fix failed resume and suspend races
Date: Wed, 30 Dec 2026 02:21:02 +0530
Message-ID: <20261229205106.3376485-1-wahidzk0091@gmail.com>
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

v6: https://lore.kernel.org/r/20261229194259.3341229-1-wahidzk0091@gmail.com
v5: https://lore.kernel.org/r/20261229184237.3310076-1-wahidzk0091@gmail.com
v4: https://lore.kernel.org/r/20261229170049.3268035-1-wahidzk0091@gmail.com
v3: https://lore.kernel.org/r/20261229092616.2927058-1-wahidzk0091@gmail.com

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
   addressed by other patches on the list.
 - Bin Luo's "fix teardown workqueue UAF and unplug BO leak" also releases
   the objects of dropped commands. I will rebase on it if it goes in first.

Tested with KASAN and lockdep in QEMU on virtio-gpu and virtio-gpu-gl, with
failslab failing virtio_gpu_find_vqs() during resume, and with hibernation
without the fault. The lost release was reproduced with a debug patch which
holds back a completion: v4 dropped RESOURCE_UNREF in 3 of 3 runs, this
series in none of 3. The other races closed by 2/4 were not reproduced, and
the UUID, panic, PRIME import, dropped transfer and dropped capset paths are
checked by reading the code only. Patch 3 was tested with virtio-gpu only.
