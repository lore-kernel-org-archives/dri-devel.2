Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 236C3606A322
	for <dri-devel@archiver.kernel.org>; Sat,  5 Dec 2026 00:17:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JPlJii1E
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 613BB1131F3;
	Sat,  5 Dec 2026 00:17:39 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 03DB61131F0
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 00:17:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796429851;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=2YjAAoE0Pl8xxmXqMBjh/sE60709Wz6azix2DtWE794=;
 b=JPlJii1EvfzF8aWYaNQ00RaOW4nxPLsLP/hVZs2yOoMVsnGplJBT27gDq1vM9cxe56f7FE
 Ofg4YaMZqbBPGtFCx8jniJ7hcdpvYKZAhmhVLykr2fpWvH0x3I1u9IPwcyM1aJjlj2t5ZD
 zdavUHZwfvWktjnEv4PFaSDCmYzrRgQ=
X-MC-Rep: binary re single
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-577-Rk28ewnfNNupWaSScC10iQ-1; Sat, 5 Dec 2026 00:17:29 +0000
X-MC-Unique: Rk28ewnfNNupWaSScC10iQ-1
X-Mimecast-MFC-AGG-ID: Rk28ewnfNNupWaSScC10iQ_1796429848
Received: by mail-wr1-f69.google.com with SMTP id
 ffacd0b85a97d-4bbc86e1eb0so1207447f8f.0
 for <dri-devel@lists.freedesktop.org>; Fri, 04 Dec 2026 16:17:28 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796429848; x=1797034648;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=2YjAAoE0Pl8xxmXqMBjh/sE60709Wz6azix2DtWE794=;
 b=hmXgOfJu2ODM7TBFiaFqYY6INEFLaU74AswqPvlZHqZKmsrZ8+abh7Thujob4emP2t
 yPiSjZKLDik2K8bGRfjuYNcCvvh603XhmY2Lc9OKStCBvMxLs+iUatvIE9G9yeGqTwGu
 yK1/JSu+GjfSCDOTPLWSXQmi1h91AgyN40fH+GlUe/cE63I5QJiNnn1H/xTTtW1TjoxJ
 yjPs2xsbz9oNEqCY/5LzWRbiBt/V8qKTiF74dwiXXCoHn+hzmXrNUHrqThMGZu7VmvfE
 ZLkANQgtlRtvE1qP2nLwRmhVLTpXTCJDbwbfgpI4/yRY0pOWfADhn+aWwUrRajK5Dmny
 aSvA==
X-Gm-Message-State: AB4q+uGCz0HND0oE29hpIo0pD4eFDLzdG8viBTlLnePhEbvLD3Awwhpg
 NXR6N+WgNAKu5boFojdXoXfcFa/AZyQ7a7Z/kOaE+pV6KZFh8z26cNGhJlYsHWSNHn0lppv2GNX
 WlzhDZ/qf7gcAD7h5bhVUUa5Y3m5wi0Kpv0+qwpkginraMYTj92d4T1NoMGskC9o0KTLPMC6Vzy
 SXPiWgfo9ER8jiD9fbhUlLmKL+4sSs/VpyWd+VZp6VhR0Cmucx6nXWsl0LsmPs4xLd
X-Gm-Gg: AZFdTZc/yafjgDtfhDai3Q/9jEwxynsLWBuOq/5KFX188EHOLexK6QQHqv9yr4HuizZ
 gRA5co7EZ+8Ec3s0njUu7AlgsN4dP8NfBnAh3USdmWddgXto11pjmwneEYtzjSMc9QfBEzMEk+1
 jwWPin9kySvG75tQPnw5dcyrLd8pCCExNOIZk8juKQydp14SUf6Ac7DP3kRZZCne1sC4ILlcaYp
 ofk6oSP4ObCLSXvaCK8QBjhVDyRZDmic004Q0gFX3smvLh8a1tWLdlb63PsI1ZNrL8oRVJl6MDY
 cmDXn470B957FvdHdrlttRpjZ6adtpzvtBFf8HfeJKVsyeG+HzR7eZblMRP9id6wN+4czCzdyVN
 fX+GXTcFXUPjfyz4Ll5ArxEXbmSGyCHrLtvhKnOtBZhKW0ed9Fm4ka80BAFhHjGD2dKNATEda3V
 wFHnxvuiH3YCPE5atT385+rZkUa3+i/KlM2Ck4Wym/5bSWcWWeRw==
X-Received: by 2002:a05:6000:387:b0:48f:d7cd:a5af with SMTP id
 ffacd0b85a97d-4d1dcb0ce87mr7183427f8f.0.1796429848003; 
 Fri, 04 Dec 2026 16:17:28 -0800 (PST)
X-Received: by 2002:a05:6000:387:b0:48f:d7cd:a5af with SMTP id
 ffacd0b85a97d-4d1dcb0ce87mr7183404f8f.0.1796429847652; 
 Fri, 04 Dec 2026 16:17:27 -0800 (PST)
Received: from toolbx.fritz.box
 (p200300c1df2c2200ffbdcfa601075f09.dip0.t-ipconnect.de.
 [2003:c1:df2c:2200:ffbd:cfa6:107:5f09])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d17302b07dsm7918380f8f.30.2026.12.04.16.17.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 16:17:27 -0800 (PST)
From: Sebastian Wick <sebastian.wick@redhat.com>
To: dri-devel@lists.freedesktop.org
Cc: louis.chauvet@bootlin.com, hamohammed.sa@gmail.com, simona@ffwll.ch,
 melissa.srw@gmail.com, maarten.lankhorst@linux.intel.com,
 mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com,
 Sebastian Wick <sebastian.wick@redhat.com>,
 Oarora Etimis <oaroraetimis@gmail.com>
Subject: [PATCH v2 2/2] drm/vkms: Use drm_dev_unplug() for ConfigFS device
 removal
Date: Sat,  5 Dec 2026 01:17:01 +0100
Message-ID: <20261205001701.1125045-3-sebastian.wick@redhat.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205001701.1125045-1-sebastian.wick@redhat.com>
References: <20261205001701.1125045-1-sebastian.wick@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: dg3PsoO6y2tWe_xOzwgr3Co2ixFCExr1B1ARXYBz5iE_1796429848
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VKMS ConfigFS devices can be disabled while userspace still holds open
file descriptors. Using drm_dev_unregister() leaves the device in a
state where ioctls are still accepted but internal locks can contend
with the teardown path. Specifically, drmModeGetConnector() triggers
fill_modes which acquires mode_config locks that contend with
drm_atomic_helper_shutdown().

Use drm_dev_unplug() instead, which marks the device as unplugged so
the ioctl layer rejects subsequent calls with -ENODEV. The previous
commit added drm_dev_enter()/drm_dev_exit() guards to vkms callbacks,
so synchronize_srcu() in drm_dev_unplug() properly waits for any
in-flight operations before the teardown proceeds.

Signed-off-by: Sebastian Wick <sebastian.wick@redhat.com>
Acked-by: Maxime Ripard <mripard@kernel.org>
Reviewed-by: Oarora Etimis <oaroraetimis@gmail.com>
---
 drivers/gpu/drm/vkms/vkms_drv.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/vkms/vkms_drv.c b/drivers/gpu/drm/vkms/vkms_drv.c
index 5a640b531d88..716f9c966c21 100644
--- a/drivers/gpu/drm/vkms/vkms_drv.c
+++ b/drivers/gpu/drm/vkms/vkms_drv.c
@@ -259,7 +259,7 @@ void vkms_destroy(struct vkms_config *config)
 
 	fdev = config->dev->faux_dev;
 
-	drm_dev_unregister(&config->dev->drm);
+	drm_dev_unplug(&config->dev->drm);
 	drm_atomic_helper_shutdown(&config->dev->drm);
 	devres_release_group(&fdev->dev, NULL);
 	faux_device_destroy(fdev);
-- 
2.55.0

