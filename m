Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31EE4606A335
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 08:52:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=dL0CZLRh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8190C10EAA2;
	Wed, 30 Dec 2026 08:52:27 +0000 (UTC)
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AB3DF10E68A;
 Wed, 30 Dec 2026 08:52:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
 MIME-Version; bh=qQUbTecyUrYXV8NewXGZ2/qF3TJyz8gbdjWg9V4VEqI=;
 b=dL0CZLRh7J29mMldQB9SIoJ9BDYvw/dZbTNU91cglFsct4EFjXR3FuPoKfBgCO
 XWF5Eq+0E25QSogKczOfEhGLfdDCAPJ4HCf9ZYHFQwSHICdmHeOgykCeah+/Ais7
 omilcLV9RbU6D6cTCU3w/q0nkxONadueO8PdspQY61P4U=
Received: from NUCI9.lan (unknown [])
 by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id
 _____wD3fywfxjRrCXMmSQ--.61281S2; 
 Wed, 30 Dec 2026 16:51:44 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: maarten.lankhorst@linux.intel.com
Cc: mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com,
 simona@ffwll.ch, robin.clark@oss.qualcomm.com, lumag@kernel.org,
 abhinav.kumar@linux.dev, jesszhan0024@gmail.com, sean@poorly.run,
 marijn.suijten@somainline.org, arpith99@gmail.com, hverkuil+cisco@kernel.org, 
 gregkh@linuxfoundation.org, sakari.ailus@linux.intel.com, j@metarealtyinc.ca, 
 i@seaslug.moe, arpit.saini@oss.qualcomm.com, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v4 0/1] drm/atomic-helper: hold modeset locks while resetting
 modes during resume
Date: Wed, 30 Dec 2026 16:51:43 +0800
Message-ID: <179862070322.11628.10402328506565040959@163.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: _____wD3fywfxjRrCXMmSQ--.61281S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrtw15tFy8AFWUZrWkJw4Dtwb_yoWDCrb_Wr
 1vqr9rGw1ftrWkKan3Kr42vFy3Kw1j9w1Yk3yfZFWaqa4DtwsI9Fs8A3sYvF17ZrWSyas8
 ZF9Iyw1aywnYyjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
 9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IUnfhL5UUUUU==
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7AChpWs0xiCL1gAA3M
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
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is v4 of the River-authored drm/msm series. The v3 1/2 patch
("drm/msm/dpu: delete timeout timer when encoder is not busy") is
withdrawn: it duplicates Jun Nie's patch posted in September 2026, and
Dmitry Baryshkov's review of that approach indicated it is not correct
and suggested always deleting the timer in
dpu_encoder_virt_atomic_disable() and removing frame_done_timeout_ms.
That fix is left to Jun Nie and Dmitry.

This v4 contains only the independent drm_atomic_helper patch. It moves
drm_mode_config_reset() under the modeset locks in
drm_atomic_helper_resume() so resume cannot race with atomic commits. The
commit message now records the Y700 s2idle resume test: the horizontal
color stripes reproduced on the 6th resume cycle without the change, and
100 plus 50 resume cycles completed without stripes with it.

The patch applies to current linux-next and passes checkpatch --strict.

River Zhou (1):
  drm/atomic-helper: hold modeset locks while resetting modes during resume
---

