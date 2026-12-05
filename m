Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5957F606A322
	for <dri-devel@archiver.kernel.org>; Sat,  5 Dec 2026 00:17:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PNCjkAVh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4B19F1131EE;
	Sat,  5 Dec 2026 00:17:32 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 65A081131EE
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 00:17:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796429846;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=br/M7BFZNa2Cfvusf0IInuv9BgSNbYyPMc8ZCOEDoYQ=;
 b=PNCjkAVhg4b/DaXQP9zq5NLUmiMnYHVLgaK4emyTaDBfFbfq22fSS/xG4VaSh3RcjgRvIV
 pYXcKbqW+tLlLkI+OFtK4qMpPXkpylsnKTqodLimDE0LZDvaYQI3dTLro6YMdg419fVY+E
 xQTPAvevtp2nEChKoUHiZoFVserjLDA=
X-MC-Rep: binary re single
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-112-47TnDTxBNS6mr3sN98MTAg-1; Sat, 5 Dec 2026 00:17:23 +0000
X-MC-Unique: 47TnDTxBNS6mr3sN98MTAg-1
X-Mimecast-MFC-AGG-ID: 47TnDTxBNS6mr3sN98MTAg_1796429842
Received: by mail-wr1-f72.google.com with SMTP id
 ffacd0b85a97d-4cdb04d7ecaso1075928f8f.1
 for <dri-devel@lists.freedesktop.org>; Fri, 04 Dec 2026 16:17:23 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796429842; x=1797034642;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=br/M7BFZNa2Cfvusf0IInuv9BgSNbYyPMc8ZCOEDoYQ=;
 b=z1DMPvdE2VtWsf1r2CBYbauBbNejOMHUaioIT7NOyiTuXWl82pQ/AnyCFXARhb0S0B
 6cnfFc0VcJ35zzVvn+kUK16Da+nsYyEPgStMy5J03TBUm7EplfiQWmUJira2pJdwFqoU
 vuRBRX/UNLFCNBM2AoHcqL2GevCXtm+TfN0A2OHDj58Z1u5p8CQ5z9RAosb9senGm6Yv
 wnmg8RlVI8IgsDtVX76baWjf9Sdl7FYdWAhGd9/SK/utooWKlBi0YwWE33e7HNdo4bAs
 eoP3DRGM+RukXIsas74WQ/yF1Ph46qqddQ/x2g70XHfXExw0GOvGUG91pgPDF2cbjJVq
 dLUg==
X-Gm-Message-State: AB4q+uHul804EdqlC4R1h5ZazQOrC9km4GJkEXiRk4bVhbfS2S+wLK7I
 2IgKDFhRoRSMG+ZKm/LFsl09s/Q04MQIr1FbrnfPY8bTrUfAdsjIKG+h8qlnOBbyfxIvCM7Z0Jd
 uo0YTFbkms5HKEQrHU9g8rV1P7m3LyhIK1hpXS63q46Ypik/0QaYu7bgqe+bshBlG9gPWDQnnHH
 iRLBY41/GnVd2Vh78rFP7YdrpPjIMGneejQie1Uy4HUCiXjM47Xabuyxxb/XSJN9k2
X-Gm-Gg: AZFdTZcHDz7MmSjqrc/I/MKD+dI/QvSVFD35z3MdJqWd0s57X4qrnMQ46Bb/Y4Z3ZHL
 zsBfrd8gruUmAyc0J4hYe1hAJSQ9Wo1hO75OQ0ZYXJ4GihGMjARWtKjOO5WCf6Q8VZNOTt7s/oU
 04CDuebjfG+FlZvijBF9rhBE2or1ROEA7Dx5ZduB4+Js2euiMHQqoIczSxF5UJN+tlspwdmLvHa
 3lGGAyURVI+W4WcYlv1YdlmRXYTqXlGF1O7/qpiY3jKiIElj/AUDcb+TuNHcHB0Vbvc248HEjv0
 FnzRCGyt4Snybun6zfRt780hnVIN0RfnZ0ZT+HJiUnXsT3irdlN1POzcEQaQN8IM0XaPLIzhg97
 D7a7/Uk6sSSVScz5K7h+gZUMeULoqoc7XtEXt9wOlfXnNb9hiOkilAFAWtUuY7qyIsau+rJBS/3
 L1ZIC2PJ3I/cb/QfFUI+zHr7D4mDOom42DTPyibCWyon3TTiaFQQ==
X-Received: by 2002:a05:6000:2483:b0:4a8:eed3:760 with SMTP id
 ffacd0b85a97d-4d1ea97db89mr7121215f8f.31.1796429842096; 
 Fri, 04 Dec 2026 16:17:22 -0800 (PST)
X-Received: by 2002:a05:6000:2483:b0:4a8:eed3:760 with SMTP id
 ffacd0b85a97d-4d1ea97db89mr7121180f8f.31.1796429841750; 
 Fri, 04 Dec 2026 16:17:21 -0800 (PST)
Received: from toolbx.fritz.box
 (p200300c1df2c2200ffbdcfa601075f09.dip0.t-ipconnect.de.
 [2003:c1:df2c:2200:ffbd:cfa6:107:5f09])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d17302b07dsm7918380f8f.30.2026.12.04.16.17.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 16:17:20 -0800 (PST)
From: Sebastian Wick <sebastian.wick@redhat.com>
To: dri-devel@lists.freedesktop.org
Cc: louis.chauvet@bootlin.com, hamohammed.sa@gmail.com, simona@ffwll.ch,
 melissa.srw@gmail.com, maarten.lankhorst@linux.intel.com,
 mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com,
 Sebastian Wick <sebastian.wick@redhat.com>
Subject: [PATCH v2 0/2] drm/vkms: Fix races on ConfigFS device removal
Date: Sat,  5 Dec 2026 01:16:59 +0100
Message-ID: <20261205001701.1125045-1-sebastian.wick@redhat.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: ju4ueXIOj-GKF1ufoKVSvQD2p01ShIK1NXVdzexng_Y_1796429842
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VKMS devices created via ConfigFS can be removed while userspace still
holds the device open. drm_dev_unregister() does not stop ioctls, so
device removal can race with in-flight ioctls and deadlock against
drm_atomic_helper_shutdown().

This series switches ConfigFS device removal to drm_dev_unplug(), which
rejects ioctls with -ENODEV after removal, and adds the
drm_dev_enter()/drm_dev_exit() guards in the vkms callbacks that
drm_dev_unplug() relies on to wait for in-flight operations.

Based on v7.4-rc5.

v1: https://lists.freedesktop.org/archives/dri-devel/2026-October/609735.html

Changes in v2:
- Check drm_dev_enter() after vkms_crc_parse_source() in
  vkms_set_crc_source() so that the composer is also stopped when the
  CRC source is disabled on a device that is already gone, instead of
  failing the ioctl and leaving the composer running

Sebastian Wick (2):
  drm/vkms: Add drm_dev_enter/exit guards for hot-removable paths
  drm/vkms: Use drm_dev_unplug() for ConfigFS device removal

 drivers/gpu/drm/vkms/vkms_composer.c  | 11 ++++++++++-
 drivers/gpu/drm/vkms/vkms_connector.c | 14 +++++++++++++-
 drivers/gpu/drm/vkms/vkms_drv.c       |  2 +-
 drivers/gpu/drm/vkms/vkms_writeback.c | 13 +++++++++++--
 4 files changed, 35 insertions(+), 5 deletions(-)

-- 
2.55.0

