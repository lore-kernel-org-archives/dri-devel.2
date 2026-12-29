Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 492D5606A335
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 17:01:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WEs5Ttde
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B4A2710F31C;
	Tue, 29 Dec 2026 17:01:05 +0000 (UTC)
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com
 [209.85.215.180])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 65CA810E117
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 17:00:59 +0000 (UTC)
Received: by mail-pg1-f180.google.com with SMTP id
 41be03b00d2f7-ce1b324c772so3597403a12.2
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 09:00:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798563659; x=1799168459; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=nMgLUlopu5QiZvMWZ4dRk9Y0Q4x6Ozz/DXo/Sh6RsTQ=;
 b=WEs5TtdeCuF9pYGmbTfm0VZ5ft0ebSE8/0wO9wsT5qSGps25eZyA7hcJpn6nG1BOBW
 vfnjm7SjVCnLddd7RjURMxUWOW6opQ+TZpUKVU8m+Euen79pFBBnaUsL7uF4oJ2Cp4jP
 SfPRkZthYIBuA8lE3a5pZaDG6e+edzhYN/A2D5eptr+PqXe3e/MXcUC/la/+XePCm24V
 A/mYnVLyoISxZAaWfCNpSMwrKcb+jWtUd4g8fEvaWSJIA8e9NYGl9DRIqpKcRJD8zO+r
 dxEq10cw23V6zt+LG4YMggPewP/nqYxDKC7iO/PFQalByPUfoY3vMiaejn2zYJ76TKsJ
 WjnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798563659; x=1799168459;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=nMgLUlopu5QiZvMWZ4dRk9Y0Q4x6Ozz/DXo/Sh6RsTQ=;
 b=ItgGY2wgVuNzFFP3cxtatOhAIDtz/9AIA0iNBzOq6xsK6eq9PVB79U/K/xRUQEx+ja
 WW59Jd5VD9N6mzzBlW6o19gx5IxnAeU8BMiJV7vY3G1OzZOc6vK5BfbAEL05ZbohLYOB
 pczTuvo212VqjV3al5ujAd+Wo77VPCYd1P+JiWpgggR+bseQJrc5BUHI1Tvjzkb+YDxD
 iHhg9g8dXBNhkiphcWFBi7PRey0cGz0ICyMeqQop7M0Fap3m7+Pe98rkremuU+MKkUJ8
 r8bZmdeP783QWiO03cMAZ2AkailLF2YApkx6PTVNB5rVA6xAD8lpbzZUkyAm8zA8w2yi
 OQtQ==
X-Forwarded-Encrypted: i=1;
 AL+hErG6aJi4lYMyHGwGc3ZbRror12wwl0C6oid8+Mk+XvuR3R4jbS6t2g5ePFBCBrn/C3aQHxXY5Al6sG0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFkDXyGMj9ByrNEoTqtiE/UI00kuITlcDWQxxffG/ifI2wLpI/Q
 0VDT+HKtWCTHuN8wNfjCcOgtpZRe/52BxYKclT4Uoto3Zx+0EkG9ylFf
X-Gm-Gg: AZFdTZcdIK2LeiNKPmbYEQNKFdmEdx7UWJOCz6mqt/9sjEsfrNxKnpeZPvgecgrU5u6
 etUhDBp2L1R2qddp96mEmqUhUua5eTaJtwyCRPvrnTjVUWzl/ltWyjeN/CsHrp9zlW5lGtoXmLr
 yOBnqNb1CdHHhW7fprk+S0N+/3lKMXHmLqZ17MaaeEse+hRPaG00lNnYqXhZQ1m2otZ0pwP/ir3
 GB+6vtPbGDyegAAsy89Ploz2DIBuvNZOS83x2hiYg0G4vsHjoWVEIquKY+5IQk6HCxAOCzM0cTL
 JDxKTu2W6U3CnoogeS7MupABvX6SjKBrolC/sc34JMHDxCXvXaIWQqhqq0CTSE29GveFL4UxNxB
 gW6BkxLBSr+blUnt75NvumJCxHxFPr8tw2oiX0Cld4mR3Hwd+hj3WT7HHj46t3s8R0oC1/QmM0t
 m0wltf4tqgYgqkceW9EQQEnSG7tDuuNNtFrZAFC+/7CFFyniLMHysZYhWuYQU5ZWpZnFsKhba+k
 DfoLs3V3nNPivHAMUHzl6TBOyocD/R8cjTiEiPjHrKE8xxEZdUpQVbl3cF1rb/hfvjvmimEhImb
 dDdrPavplLmaPfJ0JU5XtQ2eUgn3bOa5d24d3ulRdi5YTonH1cU7QED/L3ipUzqI4EYvU7dqJjL
 W4R9vJKEbUxrs
X-Received: by 2002:a05:6a20:7344:b0:42f:eb44:8795 with SMTP id
 adf61e73a8af0-430dd03601emr21967590637.14.1798563658671; 
 Tue, 29 Dec 2026 09:00:58 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce41d34fc6csm22173201a12.23.2026.12.29.09.00.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 09:00:58 -0800 (PST)
From: Wahid Khan <wahidzk0091@gmail.com>
To: airlied@redhat.com,
	kraxel@redhat.com,
	dmitry.osipenko@collabora.com
Cc: gurchetansingh@chromium.org, olvaffe@gmail.com,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 simona@ffwll.ch, dri-devel@lists.freedesktop.org,
 virtualization@lists.linux.dev, linux-kernel@vger.kernel.org,
 Wahid Khan <wahidzk0091@gmail.com>
Subject: [PATCH v4 0/4] drm/virtio: fix failed resume and suspend races
Date: Tue, 29 Dec 2026 22:30:45 +0530
Message-ID: <20261229170049.3268035-1-wahidzk0091@gmail.com>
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

v3: https://lore.kernel.org/r/20261229092616.2927058-1-wahidzk0091@gmail.com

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
 - Bin Luo's "fix teardown workqueue UAF and unplug BO leak" also releases
   the objects of dropped commands. I will rebase on it if it goes in first.

Tested with KASAN and lockdep in QEMU on virtio-gpu and virtio-gpu-gl, with
failslab failing virtio_gpu_find_vqs() during resume, and with hibernation
without the fault. The races closed by patch 2 were not reproduced, and the
UUID, panic, PRIME import and dropped transfer paths are checked by reading
the code only.
