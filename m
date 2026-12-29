Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F208E606A683
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 22:52:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AH+ZqD/U
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 536B310E649;
	Tue, 29 Dec 2026 22:51:55 +0000 (UTC)
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com
 [209.85.215.181])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DC0F810E3DF
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 22:51:48 +0000 (UTC)
Received: by mail-pg1-f181.google.com with SMTP id
 41be03b00d2f7-ce1b6a65227so2691292a12.1
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 14:51:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798584708; x=1799189508; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=g06tW1zut4aXiCwJG18lX/1+e9l0rroRUVsT5ySPY+c=;
 b=AH+ZqD/UWCaFiDI3y4eXvtXxyMU+m9SBq8PisSZPCa/FxyhOdNkQQ744hKd5O8ytWC
 icd7p4fxLO0xI+NofFGBgMfcCpmhvG24uPYij7MK6PH7oplgRZNtK97DhgoLyOjEDHAD
 QeStkkVJX9cM4parTSh2S7iEuQz5IQtGOKEZ6iZOhA79GN3TR+hIbErtaFGMwQY4DrqY
 H0trXK2TRNwrxuzA26nQpMVMJbOWLJCNudyGUmj/04fgF9/3K2A7968irDyQcIIfgJFV
 nKXazyHbrX/FI+qQPrk37zqaJydM2botgxxMyOmKePxXxWFEEXYGB6EDvO9E9Ovo2lo1
 m1Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798584708; x=1799189508;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=g06tW1zut4aXiCwJG18lX/1+e9l0rroRUVsT5ySPY+c=;
 b=Mx1WSOiSwxk6NSLHZGUkUpArHI7CGqFDMSoT+SryuopgYNx+DXRHUdRfHfNMgw6Tq1
 EMXDGQmK6jhXx4RAp33oYkWgV/kXx6eJX7T2TVfY1rlcttwzvlEMHyxYzOtG5dTQ2JE7
 GgkjGbafkpSInFIvWH0Qa6IriwYZN6ekWxCUIalQCS1wvd3C6R+NCLxiV1HR8lE4jOPo
 oD89Dt7ipgHLweC09+P/xTVQGJ1Hxq8DBg5w9wTdJ11HWxImewj8E+QP1JBD1+gD87iZ
 ke8P4zFawkIWZZhN7FW9Zr8WMQP9AOor/5D0PNZEjpEr3+2THCLKSA2swCdX6Mweeajm
 rB7w==
X-Forwarded-Encrypted: i=1;
 AL+hErHoXURS5oq3OMMLKWwSDsGmvEI48dpo7xrsh1Za9Brg/eQ6RPmUITpBSmwaLLrNQWWtWWxhRJjkfVw=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uG4u2ujm7uAmD6HtgJzXb9cgYpfaCKoHCjagQKm0H4LHVl1Puqd
 eztIGCPEl2xrPINFwedYpp67vU04rBCWQ3e6/JCxXOH5fHx7ovhsuBdV
X-Gm-Gg: AZFdTZfGIAUtl8R4y2xSgK98+1Tykf+TGssnFjF79CvFU8+09Hfd0BWFMpaHrlosR1r
 i3S0hpevt3KNF+Vr1XvzJMWuR5KTLbqW2czPkiF0yTmUIdjHD6P9QgNEPM8n26E5TzVYCwVSo8U
 jxgSkfGW9pGMzC9PyXiZRLNHGqBK8MJwRKY6mxCQ4DTz0Lxxu1QdZlDQQpKpALL700r9NDXIccu
 6UJKUxdYygvsZEaLZfOfwzRJZHDiRaIxsloFUTP5Vts3DjWLThxDKG3WXeKJwtM/ZtpEwiuSeMb
 xs6zi1d4fw/sl1IksWG3UXoDTBDp2mODH1snQyeRqiiIS/z4S20A+66VcJI9qNY1myQ7BNVBekf
 edfUM/GIzujYJMS7IMx7dUuD4eOJdDIegDuXkHUOrlTyp0BsPMaa26uweIg1BdjHsIpyBydty2r
 xfZ08Xy+gev7bRJfnxtoofcouJfPgRkh/X0IcTb+kDVcoJRUIkCY1AQocmh/yzO55juFJOU6+2X
 d/MdLkcgtPI7iunu4N0NQoODXuJ0+ZU6bTWIfvAt88SBbzOu+Fd+XVXS3M2KEzznf/+encntwMA
 S5EmlEN0oaVPSgnXQ4IUe/7l/GV40Op7lJpgjhb0gXCoq5Gv+XcstYvfeivCnkN94mVQwhQPZko
 U0Ox4eRa5JIUWESp85OMBKUPmkuyQu63iqg==
X-Received: by 2002:a17:90b:1a8b:b0:3bb:a838:3e3c with SMTP id
 98e67ed59e1d1-3bbbae4f788mr18846580a91.0.1798584708058; 
 Tue, 29 Dec 2026 14:51:48 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb9190443dsm47483088a91.3.2026.12.29.14.51.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 14:51:47 -0800 (PST)
From: Wahid Khan <wahidzk0091@gmail.com>
To: airlied@redhat.com,
	kraxel@redhat.com,
	dmitry.osipenko@collabora.com
Cc: gurchetansingh@chromium.org, olvaffe@gmail.com,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 simona@ffwll.ch, dri-devel@lists.freedesktop.org,
 virtualization@lists.linux.dev, linux-kernel@vger.kernel.org,
 Wahid Khan <wahidzk0091@gmail.com>
Subject: [PATCH v9 0/4] drm/virtio: fix failed resume and suspend races
Date: Wed, 30 Dec 2026 04:21:35 +0530
Message-ID: <20261229225139.3461470-1-wahidzk0091@gmail.com>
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

v8: https://lore.kernel.org/r/20261229215320.3412961-1-wahidzk0091@gmail.com
v7: https://lore.kernel.org/r/20261229205106.3376485-1-wahidzk0091@gmail.com
v6: https://lore.kernel.org/r/20261229194259.3341229-1-wahidzk0091@gmail.com
v5: https://lore.kernel.org/r/20261229184237.3310076-1-wahidzk0091@gmail.com
v4: https://lore.kernel.org/r/20261229170049.3268035-1-wahidzk0091@gmail.com
v3: https://lore.kernel.org/r/20261229092616.2927058-1-wahidzk0091@gmail.com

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

 - Other drivers keep the suspended state after a failed resume too. Fixing
   that in the core has to allow for a resume after unplug, and belongs in
   a separate series.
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
