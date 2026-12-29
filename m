Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7129E606A68E
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 19:43:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y9ZzmBVa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DDB4010EC10;
	Tue, 29 Dec 2026 19:43:14 +0000 (UTC)
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com
 [74.125.82.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B83A910E88F
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 19:43:08 +0000 (UTC)
Received: by mail-dy1-f179.google.com with SMTP id
 5a478bee46e88-38abd922fc3so10254390eec.0
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 11:43:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798573388; x=1799178188; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=ecyXZ97jvExbAnyJkLJE1IeCqLvCmNGqJwosf7s+Coo=;
 b=Y9ZzmBVaxkt+90ayDQfeY4bA2qK1ycpQZOOin82B1cQDmG9bsJmn8tL/36e3Z4woDV
 DPs3ftTski4saH+WkQBV5hj1KvoAwE9aoxRuW0TVNA/UIb4sXESWkr2jGQIxEXcWVH8+
 CuHSFENWWITWFD7M+sPU2F6WcybKUY5WsCOV4DfLA+nQ8yyrNLX9SnbaR86F6l8adhwA
 bOiIa9gp3boyiSaV2DE2zIVeSrgMdDPa9YlfwwChoP8Q9PugewntTs1FmwmWaTdn7jru
 oHGiUtNRmyPoWr/Blv8XpbKPo8wzUY2CaHjpJwRIGoAD7ICNOa7/SjkyLZ/0GtLufbBV
 C9xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798573388; x=1799178188;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ecyXZ97jvExbAnyJkLJE1IeCqLvCmNGqJwosf7s+Coo=;
 b=eSlnGprE5g9YNlZAAwmsIgsKPW3VshQuagaytbgN4FduRtTU1T5vTCB8Wkqec/TLOO
 jMJ5ow7S93JtkfWDsSwiQL2oyrR8JPifutJq1idvfzGL67o/Z26H/BuNEw63zxh8Tvmr
 rWWkQew/3iTq96cVaeexWpxdMvrf0VwxxYijDpS7hqKOB00+Ts3LE0NvY7AL98Eh/JYi
 r+8H96iq9xU7x3hsRg30y+vdj93Elnzla+Jh3o8qMzk9w8yHQK25RmiZmHAAm+oBtQzS
 muyDt3cUIk6UPYVbrNqDByW4luFxlYfUU/9LtGrmSfQJbEg0w1A1scB9YS2DaPs4U9ah
 0byA==
X-Forwarded-Encrypted: i=1;
 AL+hErEmr1Jp80ZiRVUjPpvbFQWdT5xOV6RTenT+wE+5ZFJCpKhy1cChfGEW49cfwQw+lUTEyojXWhH9XEk=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEPSrFGaEnO2vrLAmn/5Tp1RSqERuuJY+TNYaiiPJfRZag7l5Gv
 koWW9nePfJgGUHYoHx//Yk49c+H6vr1o/G5Il65Sro1zgL62nEEse1si
X-Gm-Gg: AZFdTZeHnUgguPrjC7afIJMARz9il6Gxdp6NOq9zQFldTidUM1OxgAtXFyqeX9oJ/JN
 d2/lC0iLUh0vrGWTe2pQ1IkV4xKKO4yq6sdFueMSm/crE79OPY4RBWIEUzHWxRTzT2MqY3C9xT9
 r5ppnZ1FMZ5iwTgYO9OgL3AFEj0g4sMxbkXL862ekVDkMhZGEVkXaSmZIosKokWcUtm2qK4ZsS9
 +udoLCUp2C5zqahossGd3ZdJ9JsGQrzrSyUR7NAPAbpzak/4ePCpVW5Kj92WVlP+6u20ZVKe+O6
 0ULO3uV2mBQtJLwMbRgJ6LamFRuT9Rt4yrxMov5+O6DCT2iOtj7aVKWlu6JvrIkBK96pnfVFRPV
 NUO6XDB8iy16G0gTdqWjUEJhsxSHCR8EnzUz51blJJVuMyOSDVqD8A2LRGeolbBOHr1iXd9qB57
 i4Xe1WROCbyS2efOqHodsce5l59+f54e9ym8PndzkytAxvVXM+wfVX7Ok0oKW/Du+V1+QNskoln
 Cn1azSnRgujRLhAuIMwgJ1tvQR/aEMF45WxB4StOrLy3uQV1kxnspNhxDTfXrNfw0KdOWfo4C7t
 wbcpRPs7310wAGQ+Y5ryLCcW89zFMYzmtkfDCizocaIiSNB7tty8QCebiWdB0pJTh06QIivPa9r
 agA6/AL4YXhj+Sw==
X-Received: by 2002:a05:7300:7312:b0:386:bc19:6a30 with SMTP id
 5a478bee46e88-38b278b98b8mr36037400eec.20.1798573387711; 
 Tue, 29 Dec 2026 11:43:07 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d38c24c0asm38169039eec.18.2026.12.29.11.43.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 11:43:07 -0800 (PST)
From: Wahid Khan <wahidzk0091@gmail.com>
To: airlied@redhat.com,
	kraxel@redhat.com,
	dmitry.osipenko@collabora.com
Cc: gurchetansingh@chromium.org, olvaffe@gmail.com,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 simona@ffwll.ch, dri-devel@lists.freedesktop.org,
 virtualization@lists.linux.dev, linux-kernel@vger.kernel.org,
 Wahid Khan <wahidzk0091@gmail.com>
Subject: [PATCH v6 0/4] drm/virtio: fix failed resume and suspend races
Date: Wed, 30 Dec 2026 01:12:55 +0530
Message-ID: <20261229194259.3341229-1-wahidzk0091@gmail.com>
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

v5: https://lore.kernel.org/r/20261229184237.3310076-1-wahidzk0091@gmail.com
v4: https://lore.kernel.org/r/20261229170049.3268035-1-wahidzk0091@gmail.com
v3: https://lore.kernel.org/r/20261229092616.2927058-1-wahidzk0091@gmail.com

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
the UUID, panic, PRIME import and dropped transfer paths are checked by
reading the code only.
