Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86AC0606A336
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 06:36:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XcH1AnVc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F0B2310E0AB;
	Wed,  9 Dec 2026 06:36:53 +0000 (UTC)
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com
 [209.85.128.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C725F10E0AB
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 06:36:47 +0000 (UTC)
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4a5177d78c7so4213215e9.2
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 22:36:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796798206; x=1797403006; darn=lists.freedesktop.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=yvY3QvBXJsZ9hoCaufQo3QNHIHdgOY0WEhNtTriI3j0=;
 b=XcH1AnVcFMUKiTFZb5kQi3xJ1pOYflhdCNveovw4PS9tIqyK3w8xNvkpK4DnHs80O+
 R/n7O29D2SANWvoZaq0xp8vPTMP+raeqHr3oRMAJ73Y0xCQXqo11yQoP8L5rg5yIHZyn
 MkOdztX06n2cKyKSDYytpEHOwjXrle/dLzOEUxtd/neM6kTknItXyUERiLqD/iYuJem9
 i3/wNgp4+yrlKmjtgfIIAoQV/pPr0t3Ytp5ttjIDUe5k4YiivubnRJxjWmqCEVGedYWB
 gx9t9VYtCiKJVDeuoslNwRnVM0SLSAlFcoHLS842n0kim+9w43j8a6iKy4BVjS4GQnks
 ViJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796798206; x=1797403006;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=yvY3QvBXJsZ9hoCaufQo3QNHIHdgOY0WEhNtTriI3j0=;
 b=FTupy2L2NGMQAfkUigUwA1I4Tw1OKeqE3uaHDOv5Z+tF1FqjVt9t8Wji7wqXZxTUXU
 SBAE6ARPvCObJ2HWTX9Afi4ZpUPVs8zXrZe2DLYTEDcDpfQP7O8KkwsXOaBJmfyQq7os
 vdRjIkUrWmsx84Gg/wkSUudDISQwRIbYmDmDdcs7llG8y0gLZRwrOuD9tm4gFpGj0syF
 e9gykJcKixtxtk08Z5d67qsyBclOLSyjCdApZtC/nQQIOh9dtbM7/QAd/58bCbLPayne
 iYQJeyErqNOWkxrmfoSeg433+RwrQEHLyfIFCVnuFOqcO6dZXVJ0nc4ZRmGCQe14kF1C
 8KSg==
X-Gm-Message-State: APuU4Z+D5t515S8ezPEExErmQ1wC1bT5Q3+2qtQtP9PT2SZaDRhtxqB0
 inkAwN9wKAmLQpcrqdEpHwQAi3G/iNYUwudZ/0sSKFLdXuxG/UWv2TRy
X-Gm-Gg: AZFdTZeTAc+ExueZuYekmHQYZeHaJmsyKn7qvvOG/np1liAt86ZIjI/1OI+W2uegw/9
 AwnDLsj0oeZnPYqxv653PNS4+/hDStJchXReOqyobKhGvDAgj17D+KBn59phsqaeDTknKTS2CNP
 CuL3GrGfzEB5LJ04Y+mJoBnY1nC1aNMV+aQM/A9HqFVD+LOp5r2I1Isiu8nxH7pjfjNmoIApTDk
 T1RgriLR2IPHfTzokD7Y1tB0B7K/m5wEAGDVN19sTMwxpiT1/jz5uZsoloye/hG235t4c0ItAec
 C9q1Pr56Hzzg9gEbJQmgF+FQIGVKt1kzMbKIP+knmEw0mOhqUKgPaByAvZenOklGJY+dUPVJSX0
 +wAM1by0Xax/BbeYTKmzUQLpILLTdRzQNjMtp61n4yYW2gksKflGp94hvHl21hTDENOE5JaB4JG
 d6TwmvU/5pVSxY8XNTYy2ez2/RrsnSJJUDhRJUVwgJ4Di4ej/RDF7kNvrqRk1MKG90mtJQJqxzR
 HZd5tsCh+rsax1K4JXMM3mR2xzDv2z7s273GMBZJD7gO6qs6xqBaqeRPYTifmAy9Ojl6QWoh8bi
 dPCoOQU2P6UI27FohUitxZuTSvvFUWIw7auvbw==
X-Received: by 2002:a05:600c:8285:b0:4a1:e672:5721 with SMTP id
 5b1f17b1804b1-4bc0ed2277cmr31815015e9.13.1796798205793; 
 Tue, 08 Dec 2026 22:36:45 -0800 (PST)
Received: from [192.168.66.14] ([95.179.249.152])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e029c81365sm4133837f8f.52.2026.12.08.22.36.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 22:36:45 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Subject: [PATCH RESEND v4 0/2] drm/vkms: give every composer user its own
 switch
Date: Wed, 09 Dec 2026 07:36:36 +0100
Message-Id: <20261209-composer-v4-0-ca5df3773e80@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
To: Louis Chauvet <louis.chauvet@bootlin.com>, 
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Melissa Wen <melissa.srw@gmail.com>, Oarora Etimis <oaroraetimis@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Liviu Dudau <liviu.dudau@arm.com>, 
 Rodrigo Siqueira <siqueira@igalia.com>
Cc: dri-devel@lists.freedesktop.org, linux-doc@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The composer has one switch, shared by the CRC reader and the writeback
jobs, so either of them turns it off for the other.

Split it: vkms_output keeps a count of holders, and a get() raises it while a
put() lowers it, so the vblank reference is taken by the first holder and
dropped by the last.  The CRC source takes and drops one per open()/release(),
which the core always pairs; each writeback job keeps its own record.

Patch 2 keeps the lock over the frame accounting and the queue, so the state
the timer read is still the state it queues.

---
Changes in v4:
- vkms_composer_get() returns the error from drm_crtc_vblank_get() instead of
  a bool, and vkms_set_crc_source() returns it, so a failed take no longer
  looks like a successful open followed by a put() with no matching get().
- vkms_crc_parse_source() failing now returns before the composer reference is
  touched, instead of falling through to vkms_composer_put().
- the kerneldoc of @composer_users no longer claims a READ_ONCE() that patch 2
  removes.

Link to v3: https://patch.msgid.link/20261119-composer-v3-0-dd470a820303@gmail.com
Link to v2: https://patch.msgid.link/20261119-composer-v2-0-a935e9bae6be@gmail.com
Link to v1: https://patch.msgid.link/20261111-composer-v1-1-9d5fa94656f8@gmail.com

---
Oarora Etimis (2):
      drm/vkms: count the composer users
      drm/vkms: queue the composer work under the output lock

 Documentation/gpu/vkms.rst            |  5 -----
 drivers/gpu/drm/vkms/vkms_composer.c  | 39 +++++++++++++++++++++++++++--------
 drivers/gpu/drm/vkms/vkms_crtc.c      |  5 ++---
 drivers/gpu/drm/vkms/vkms_drv.h       | 29 ++++++++++++++++++++++----
 drivers/gpu/drm/vkms/vkms_writeback.c |  7 ++++---
 5 files changed, 61 insertions(+), 24 deletions(-)
---
base-commit: 97429bac371273886238bfcf63d78e7405cacb46
change-id: 20261111-composer-cc9620515bcd

Best regards,
--
Oarora Etimis <oaroraetimis@gmail.com>
-- 
Oarora Etimis <oaroraetimis@gmail.com>

