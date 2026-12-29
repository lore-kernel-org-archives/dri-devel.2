Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56979606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 10:20:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aqVCCmNr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 658CB10F2F5;
	Tue, 29 Dec 2026 10:20:11 +0000 (UTC)
Received: from mail-oa1-f47.google.com (mail-oa1-f47.google.com
 [209.85.160.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F3DF210E04F
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 06:12:31 +0000 (UTC)
Received: by mail-oa1-f47.google.com with SMTP id
 586e51a60fabf-52c797a57bcso1070007fac.1
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 22:12:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798524751; x=1799129551; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=LuPWZ34OHZoVsIxxbp0Ip5APDHz+I6lj9G+rGAgfHOY=;
 b=aqVCCmNrmYll201DWtuE7+GyokTTCcGa1j/ZtEpgVspeAD5ALwZpkotUc/RL/GokvC
 /ib0UD9YEfSt+dPfp169pHxMxk1mozd7KVyDruBPcOp2dritvmtrv3bfEqsQhOIRzmp9
 iXFZB87/nqovQYsDhmri2ypIzxpA6dSUL7ujI5TRBbgdrPP5DzVXfuLsTgHV3g95Mrf1
 WoJCQa+k/i30fCnGOzQiWGoEW8NjISuCi9NzgvFVwzD9BU+9tATq2lW5fzNNLkfJ937U
 jKK+rsG683QYUNf1UM14xqsxOHFfjG3D6sn6eV7o35C0/uMPb39YzCs0ZrIwB9YAxTDu
 hgvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798524751; x=1799129551;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=LuPWZ34OHZoVsIxxbp0Ip5APDHz+I6lj9G+rGAgfHOY=;
 b=YfM9MlsuR+qK+cOC9DjwO4F8ISFagymjSuLNq+55oFoshp1uFsx7yRjfTN8qoY5P2b
 HniLHeQjKTZbi4S9d/x5xxjdkmB9z8w6+e7ebcx4KbdIIBPaBDHK6zZKUpYp492/GNq4
 IuYkpihcTQqRhMfxfgddyPovfT26KTMDhm2+N7mizlWWIfSEmeAtOScWm1UegHYjNYff
 aF6RgGKK8a25YIcwDFHPQj6RB4wm1/wStfMaNcRrT/af81G+dTccO35YdXmlrZV41aHM
 nrxrI8tDaramhKy/dfbhB0ym7vHFFpQjBRwKrVJjKkUTofSnssMgTazr8PBssmU/VwHz
 nNRA==
X-Forwarded-Encrypted: i=1;
 AL+hErGuHBW7VBYKvNKpIeSgfPOMoePB4IqncsIupobufwzFJjI3hWZVfH2j+n9yE5t2L3Fqwbr0E4u4KBM=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHRzh1VKixTBEMplIHf5MFxUsGTEjj9QJcoXwZAXjfILFDhnTTx
 xoGonwGxitJm5i9ppafh6xQQ1EqvW8r3dRJ1a8BvMY4yKhBgmfuSPYH9
X-Gm-Gg: AZFdTZcf83I3lOX4HXqybdYbJ2AjpO/jJoY5e+zTemwrf+ZP5KSWy41xrIq84+14kLh
 KyoBv3n9Dg5pdJDzgPqVb/rq5F0zhqJYekDWPJ11r1wdUdD5CEpaseHiZpR530HuoGx+Rlc0uNl
 DfxQGlI0yZeRCVWCMKQRpFK4z6lSRdB0jPVcVCpp8wsXsWjK9lUBHQ1TTwCfaEg3Ixdr+0ou4ME
 4O58BSgRE3dvHKXdR2UWU5yI3to6HxKfdMbOMMjIB9k+XgUQeZklNGNvwjC558ACC50LDOSHIq7
 2bnq791auF+3BmpGi08RZG9QPOGEmuOLEwpLMqRWWdgaKIMnPQ4Twj5z9fUGkM5wpT/QeHORYX2
 aR1pnHbbyrXnhMcNmvkBlNf+tbmAsnewn2hoAhF1lOmCEwUx/GNdqwtQA6wp01370e4dnZGTsRT
 5ONmdzcrcUhn2mkgXqR60UPgbmSDSnYbPSL5X5h3JYfXUXeGYvjGt6PiNYSDTjo3lj5oiUatwwI
 f4domZcrcdTtZr7WgVmol7FHe8v4MfwGDJBEpPACzJBhvvKnqR9HYElPBSosPS2dQ9FKQS6v1Qp
 vTz4eVqUC+E5HsXeumJOq046MHI4IGnUljPJTDIjyaaRlpWiOXpjRgpAf/zrdVzAzyRior1DmOm
 A5A8KUrmECHxF8aRIf5VEjoaS/R1AW5qSXmm8VYuq7sNwlkEW38zqwPhwV1WcPcsljHaQCRLfV9
 vid6PebPPbPo1U
X-Received: by 2002:a05:6808:3c47:b0:4f4:6421:5efe with SMTP id
 5614622812f47-589a2d3d392mr17465464b6e.36.1798524750861; 
 Mon, 28 Dec 2026 22:12:30 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818
 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-58565cad355sm20861218b6e.5.2026.12.28.22.12.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 22:12:30 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Kenneth Feng <kenneth.feng@amd.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rodrigo Siqueira <siqueira@igalia.com>,
 Hawking Zhang <Hawking.Zhang@amd.com>, Le Ma <le.ma@amd.com>,
 Tim Huang <tim.huang@amd.com>, "Jesse.zhang@amd.com" <Jesse.zhang@amd.com>,
 Lijo Lazar <lijo.lazar@amd.com>, Mangesh Gadre <Mangesh.Gadre@amd.com>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 0/4] drm/amdgpu: Remove sysfs files on init errors
Date: Tue, 29 Dec 2026 06:11:46 +0000
Message-ID: <20261229061219.3917775-6-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 29 Dec 2026 10:20:10 +0000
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Several init functions leave sysfs files on the PCI device, most of them
when a later step fails. After a failed probe or an unbind, the show and
store functions of these files use driver data that is gone, and the next
probe cannot create the files again.

There is no reproduction test: they need AMD GPUs, which QEMU does 
not have. All four are compile-tested only (W=1, no new warnings).

Yuho Choi (4):
  drm/amdgpu: Remove the gfx sysfs files on init errors
  drm/amdgpu: Fix the cleanup of the XGMI sysfs files on errors
  drm/amd/pm: Remove the device file when tracking it fails
  drm/amd/display: Remove the s3_debug file when unbinding

 drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c          | 10 ++++++++--
 drivers/gpu/drm/amd/amdgpu/amdgpu_xgmi.c         |  4 +++-
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c    | 16 ++++++++++++----
 drivers/gpu/drm/amd/pm/amdgpu_pm.c               |  4 +++-
 4 files changed, 26 insertions(+), 8 deletions(-)


base-commit: c912c0c963de8cfd561de2f7711a06eb3a623f6c
-- 
2.56.1

