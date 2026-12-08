Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15C58606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 05:30:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QoS1d3lu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 50ABE10E195;
	Tue,  8 Dec 2026 05:30:45 +0000 (UTC)
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com
 [209.85.161.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 725E210E16E
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 05:30:39 +0000 (UTC)
Received: by mail-oo1-f43.google.com with SMTP id
 006d021491bc7-6ddef424972so3609532eaf.3
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 21:30:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796707838; x=1797312638; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=3vb8RVBdg9bAbTjTs/fDx2/clpInp/XtHHRmpF/qdAI=;
 b=QoS1d3luy9EeAcMDTxABT0ZaxtzG8ytG36862FKsuoE5hAMAanQTIhI87zMUw6XRsH
 95FQAva9QwD5FWq7lZvQAH3abpBULpQpF/dRr+eOpKTFwETuQ2lcwxtYnLUQ3kezqG0S
 ZdH2u/TtD6d22QRBt3SKoq0J1zwGz9Y3DxDGH7L2COZP79fCyD42bmChAjwTetJMXdoF
 bOy7aZL6pqbkPESQYl88ii3PEuyOD1EDENTLYPYyib83C/RyviIXS3mq8go2LvWwZw0s
 gN+0JcX8BLNcJF+cXT8ud0GIHy/mu1dQYdELWvsLB5sD8PpnYjup2o0gnHlpdeoD9CuI
 5A+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796707838; x=1797312638;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3vb8RVBdg9bAbTjTs/fDx2/clpInp/XtHHRmpF/qdAI=;
 b=TckZJ42B99MJ7on2MH4wqHrgSlO3y1LE72LDSCcoRpX4B7oiTu4Vsm2MrQed1MrhYW
 JEteVf+bwnZ6tVxVQByJMfyKPiCELB81/rE1MwFEAStdAS1Nse1QKB3tpwkqkf76HksW
 vuYeQEILk3CuyLYTYCLYS0PRGmPKb7tM64+udhroCbdTuxgqdLgGyDNmEGeCtI20wGgx
 5VA0qmw2a09lSALX7ArzcixqrShED/9XUzkhcg0vun0R2AoE6ojhpvnA2Gv2wvwpFppg
 6c0SshyxgsUSlC7fyUGbxA4QuIMOBAgm2MHRvsU2hOf0GxLPLno1wVZQ45/Sym2Huy4W
 n0TA==
X-Gm-Message-State: APuU4Z9iWS/2zFqRTUME5+HVngtT2ZNSNnWIaWFMa+GKDXCkbimtQccl
 NbVRe5kY/jNrGRUxwuU5ib9JUZ/5RuD9Brqbh/9FL7gGWtqUeRQhJabKe/nGdCql
X-Gm-Gg: AZFdTZc1Nzwxyy9IPc5ZsuR1rfJCudKmpCeZvTVhczA8hk2lQ8Uet9jLHz93s9ElY81
 QDtOljv8y4aKw1OfVkHtyz9FYzJMpM35hrJcuby/ALT0TSj19x2B9sc26oQ4UNGeLKr3H9HLIbB
 kn5aBSVq2TM7XngK9M9yNbCakFD0qYDUsVdfDJnV3yCclFcQK8MXAbjRGk9S1FEKBqSStwI+UP7
 Lwwh0JCtv0NpLJ8Lgp7B3i7CGBmPOsuJMT0rzGJB5tGPXVzweAVYnNJuoAr3hsDpBCOg0UkqBW4
 FozGmdeQHsRIKY82KzD3poNRl1RKTliynezXIr1VQYJJHBwR+SsFJlNd94NVTcFkf8y4PLdXslP
 4K6qHVebEfM0O55GAP4gH++xkZ8iBRTThe/Y0mlGEhmHyS845ZFOlXbp+x7i77eMqrhJHD18qe2
 zKBlQuE48gSeMe52KVgVFolgmUGyVVCMygpC0vV3RacllK6LUwu12pANgTIO6SdTVTckjdks9iW
 /BShGATpVn5JKLgQHmDPkE89yLKZCKrIB200zXSQgeU4A2PtLnsWiIuQPCg8gYt1FJvPHYsj6NQ
 JZFS3gi9OJczYhSxI6h9l0bsdS5jljdIBoU2pqJUm2EEiNfKK4k0iELBAYtOiopFncvt1hk6tYa
 BhWvXQ8DKDA==
X-Received: by 2002:a05:6820:a506:10b0:71a:e96b:d51a with SMTP id
 006d021491bc7-71bf2072bcemr6994317eaf.21.1796707838555; 
 Mon, 07 Dec 2026 21:30:38 -0800 (PST)
Received: from localhost.localdomain ([72.12.197.23])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71beef0644asm11429916eaf.1.2026.12.07.21.30.37
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 07 Dec 2026 21:30:37 -0800 (PST)
From: Aditya Tipre <tipreaditya@gmail.com>
To: dri-devel@lists.freedesktop.org
Cc: virtualization@lists.linux.dev, airlied@redhat.com, kraxel@redhat.com,
 dmitry.osipenko@collabora.com, gurchetansingh@chromium.org,
 olvaffe@gmail.com, tipreaditya@gmail.com
Subject: [RFC PATCH v2 0/2] drm/virtio: avoid full uploads for rotating dumb
 buffers
Date: Tue,  8 Dec 2026 00:30:27 -0500
Message-ID: <20261208053029.14359-1-tipreaditya@gmail.com>
X-Mailer: git-send-email 2.50.1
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On a virtio-gpu dumb framebuffer switch, the driver uploads the whole
buffer because the host copy can be several frames old. This series
uses confirmed host contents and a short history of plane damage to
compute the rectangle required when a buffer returns to scanout.

The feature is opt-in (virtio_gpu.buffer_age=1). It applies to native
linear XRGB8888 dumb buffers covering a single software 2D scanout.
I would appreciate feedback on whether the upload savings justify the
additional completion tracking in this path.

Changes since v1 [1]

- Give checked uploads private command IDs without adding a fence to
  the DMA reservation. Validate the reply length, fence flag, ID and type
  on the command that owns the upload. A matching host error, including
  INVALID_PARAMETER, retires it without confirming the contents.
  Ordinary commands retain their completion callbacks and wakeups.
  Publish ordinary reservation fences only after successful queue
  insertion so a rejected command preserves an earlier pending fence.
- Invalidate a pending upload's claim when the framebuffer retires.
  Keep the buffer referenced through dequeue and defer the final array
  put to the object-release worker.
- Track explicit writers and invalidate old contents on sharing. After
  one confirmed full repair, a shared framebuffer uses the ordinary
  damage path. A failed dma-buf export keeps an unshared buffer eligible.
  A transient allocation or admission failure permits a later full
  upload to establish new history.
- Check plane eligibility before merging clips for history. Cursor
  motion alone preserves primary history. A confirmed empty upload skips
  the wait for a queue slot and the DMA sync. A binding change still
  updates scanout.
- Stop admitting checked uploads before suspend. If one remains
  outstanding after five seconds, return -EBUSY and retain its backing.
  An unidentifiable checked reply forces full uploads across the scanout
  and causes suspend to return -EBUSY until device reset.
  Invalidate history across resource recreation. Device-wide recovery
  and imported-buffer DETACH policy are outside this series.
- Extend KUnit coverage to retirement, reply ownership, sharing,
  resource recreation and suspend admission. Guard partial test setup
  during teardown and use the existing driver module license.

All 16 transfer and 30 damage KUnit cases passed on arm64.

In the companion IGT test [2], two and three dumb framebuffers rotate
over ten 640x480 frames each. With buffer age disabled, each subtest
flushes 3,072,000 pixels of rectangle area. With it enabled, the totals
are 630,784 and 943,104 pixels respectively, reductions of 79.47% and
69.30%. All 40 host captures matched the reference scene. The metric is
the sum of QEMU RESOURCE_FLUSH rectangle areas. Bandwidth and frame rate
were not measured.

The base is drm-misc-next with two external prerequisites. The vbuf
cleanup [3] is by Nguyen Ngoc Thang, revised and posted by Fei Yu.
The obj_restore_lock lifetime fix [4] is by Abhin Parekadan Jose.

OpenAI Codex assisted with design and implementation.

[1] https://lore.kernel.org/dri-devel/20261205063321.56168-1-tipreaditya@gmail.com/
[2] https://lists.freedesktop.org/archives/igt-dev/2026-December/119692.html
[3] https://lore.kernel.org/dri-devel/20261103085314.3102802-1-fei.yu@intel.com/
[4] https://lore.kernel.org/dri-devel/20260929070714.169412-1-abhinjoses@gmail.com/

base-commit: b5a1ab58fb6535064d79c26f3d53936e88769339
prerequisite-patch-id: dc35fdf21304890860494eca3f2710e345445342
prerequisite-patch-id: b68b634f992aca5311cea959a14deec672af1ca0
