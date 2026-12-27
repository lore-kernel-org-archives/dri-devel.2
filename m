Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CD0E606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 17:20:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oj+MB9AS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 57F8C10EA47;
	Sun, 27 Dec 2026 17:19:53 +0000 (UTC)
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com
 [209.85.221.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B87B810E7B8
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 10:28:22 +0000 (UTC)
Received: by mail-wr1-f53.google.com with SMTP id
 ffacd0b85a97d-4f16b07fb09so16387f8f.3
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 02:28:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798367301; x=1798972101; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=ltU3xWVfw/bu9TflfjIwX1uKMXtmDnEbYB6UItBikYI=;
 b=Oj+MB9ASA1pv20+y07GVIUsRVifcIctWQO0vrJFhAAwBJ96oz9zMczjibl6D7+KRz/
 lPgne9bTHXp9Vc4rPo/hfWjbNrs/Wc7wSj1GZFLfJnFEWi9Lczun/bVuXtHNXDf/Dt6G
 +nFPQYBkcxp9XdzSpExXgsulS0O7+VUmi+30uw48y4prxoA8oOQnZak3dHsREEjNEfhG
 Hl7O75vSmZ3dHBuILRrbi79y9g5kSOMmMR5Ni+F9t+Wr1DeHqBP9bu91uJXVu1gptwaC
 AmJUuBNBRgnRvJDPdTYJZzZP6HElRdDsDmRpowLvwO+NobHII69R/HAjGiFtNE4I9T9D
 THkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798367301; x=1798972101;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ltU3xWVfw/bu9TflfjIwX1uKMXtmDnEbYB6UItBikYI=;
 b=H3USSKdPh/aGORfR5aWf0mZ+FvEc6IGdaN8dHhyLuP5hyDBR3XDv+PYJvBaOXiZna9
 axjM8Numg0uHkRGMO8kJgeQ1FUI1/Fz5eV++dhyn2BnsePerc5H8KCU5cuFzPR+Svm1B
 2q9/hvQMSocVcyvLElWb63oCQN1lbd2soASD6Wkiznm21oPHniW0wVDUrm3BthXAkXaZ
 N+3m3u0t9FP/DIv1pl1yCy/aCkazOtKEgbHvmGIgqku1DPqUKKJQcnwMbOW474kXmEyH
 jxDiHzbeoB1n/89evsdmDMgd8VtN9xL38x2EZLLEEeKxUhUFn6dr8aNpgG6qtx75RSSc
 Dn/A==
X-Gm-Message-State: AB4q+uHQFPhtB/h/6sNy+Da0cwWEbcrb3rGgaBim6Hg5p0rOe/fELIUC
 Z+/99QEQ03s74ljFsrWYRMshyxeF+lVPUfXSJZ5/GGXf4+kFIv2wGfck2j+KNA==
X-Gm-Gg: AZFdTZdMbgkKRa83FNQMOXZJ1r3kpl3GH1mfA71I/x8Rtb+IQv0Q8n/DrzQPM1fcWfT
 w9wl680hROJn0iv2xsd8Cn4LIvHT8Dbr0O5tgXiSDMOIFSvnxu4ObtCm2gGwmXTNsWgDFoDd2HZ
 DtF5rnk3kaPogVhbDbr/2CeUkTcfqNxKOIglDV7bwVi2VUvLDINH9cRgr2hM4WhAokED3xDtAkQ
 m7VGcKV/YKMc/lVIXJqqAoZIja493zX/JIsqau0kWhvndE28wQ08+jsk3H5Jm2pIvNbrifRwH0E
 puQ+X7pfDch+n1MFaq66NVk4dMi9dwqdobnfCdM0s3uxzhO+fcA27FT0kH4fvXLt7F88i8bnBKh
 f+qzQHHx9D/YAphf2DCWmm7iypFmMZ+8b6keDad3akmBCib3wcAtcKYrNEPYePJ7stGw/bk0gBA
 FmB+pbidk4sPDs8uzz1zMqBt2LwAoZ4F2E79vl+2EElKPkUfFwL5Ld3UQSAv+AZSG90Xn/GgPo2
 Vu4zfEPel1YwK5gmJxT0JpDYlXS+qGDORAVOFjNfGO3j9RtAWslR0zzj1cL6MxTtR80NlVAyMcE
 p5KfZjsSrqCXK7olIsB/cy6KHEn4fwyyMr6Tpw==
X-Received: by 2002:a05:6000:24ca:b0:4a8:647c:f965 with SMTP id
 ffacd0b85a97d-4effe7bd1edmr25283252f8f.41.1798367301100; 
 Sun, 27 Dec 2026 02:28:21 -0800 (PST)
Received: from fedora ([2a02:587:201e:ce00:efa8:cae3:b27d:ee5])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef09175d3asm54379273f8f.40.2026.12.27.02.28.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 02:28:20 -0800 (PST)
From: George Karagounis <taterraster@gmail.com>
X-Google-Original-From: George Karagounis <mail@taterr.org>
To: dri-devel@lists.freedesktop.org, Lyude Paul <lyude.paul@maintainer.cc>,
 Danilo Krummrich <dakr@kernel.org>, Inki Dae <inki.dae@samsung.com>
Cc: nouveau@lists.freedesktop.org, linux-samsung-soc@vger.kernel.org,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 mail@taterr.org
Subject: [PATCH v2 0/2] drm: Replace deprecated create_singlethread_workqueue
Date: Sun, 27 Dec 2026 12:28:05 +0200
Message-ID: <20261227102805.8134-1-mail@taterr.org>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sun, 27 Dec 2026 17:19:51 +0000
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

v2:
- Preserve WQ_MEM_RECLAIM in both drivers. create_singlethread_workqueue()
  passes it, so dropping it was a behavioural change, not a conversion.
  Sashiko review flagged the nouveau case: disp->super.wq is on the modeset
  fence path and removing the rescuer risks deadlock under memory pressure.
- Correct the nouveau commit message: disp->super.wq runs modeset supervisor
  handlers, not hotplug (hotplug uses drm->hpd_work).

No functional change intended in either patch.

George Karagounis (2):
  drm/nouveau: Replace create_singlethread_workqueue with
    alloc_ordered_workqueue
  drm/exynos: g2d: Replace create_singlethread_workqueue with
    alloc_ordered_workqueue

 drivers/gpu/drm/exynos/exynos_drm_g2d.c         | 2 +-
 drivers/gpu/drm/nouveau/nvkm/engine/disp/base.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

-- 
2.98.0

