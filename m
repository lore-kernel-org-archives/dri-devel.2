Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 042DC606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 14:55:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=cGVxQWPF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5E843112FF9;
	Fri,  4 Dec 2026 14:54:58 +0000 (UTC)
Received: from sender6-op-o11.zoho.com (sender6-op-o11.zoho.com
 [165.173.180.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E4E47112FF9
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 14:54:52 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; t=1796396086; cv=none; 
 d=zohomail.com; s=zohoarc; 
 b=Uh64MGXvw02VQwFT+3STo9cq7DpScfrVOdcrNkRWtdXY3dKWeifU1JPoYzFK7ZakEL4Tw+05K17YO9PGXsFY8EBLgdAaHEcPI3MFqbwDJscOcXnHV0pwSRiqf2a2lJZMKHJCH3zVgqRsJAp+ce9yNxDW8K0uLAlwDTKEZCmlOZc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com;
 s=zohoarc; t=1796396086;
 h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To;
 bh=hbaHuTc6sKXlheI1nurnVr2F+5BEwFq6dD76/ai/1mQ=; 
 b=ZG/D/pj0fVgYdwg4syIgLC3Okf0Dg8V/cJ45P6UWR6YnnXFbN1aITzGiUcBcMQqWOoPZOBM18bOh9tfRSUW6aAx3lZx4FSK/ZWPdM+SDFqJkYpGVSIiCQ+VPcBmi1VX0QI/MfgtmIAsXazCXJ/97Dx6rbG4bgnhpcCC0XfyYR0o=
ARC-Authentication-Results: i=1; mx.zohomail.com;
 dkim=pass  header.i=collabora.com;
 spf=pass  smtp.mailfrom=robert.mader@collabora.com;
 dmarc=pass header.from=<robert.mader@collabora.com>
DKIM-Signature: a=rsa-sha256;
 b=cGVxQWPF1F3WkKE96YcnQofoGJjE07QrTZxkBpmYiCUw0/pTh089Q0G/+DNJW7/IURlMY3x7M/84O7YcA8eaEEdX1lABvDWT3iBQa52+7rp43CcfzJ2XQPqs1QMdM3cFsluceN2LBjCqmVDG1Byt94mIBCwpxLIkmypydTQ/Awo=;
 c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1;
 bh=hbaHuTc6sKXlheI1nurnVr2F+5BEwFq6dD76/ai/1mQ=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796396085231150.52789826625144; 
 Fri, 4 Dec 2026 06:54:45 -0800 (PST)
From: Robert Mader <robert.mader@collabora.com>
To: dri-devel@lists.freedesktop.org
Cc: Pekka Paalanen <pekka.paalanen@collabora.com>,
 Harry Wentland <harry.wentland@amd.com>, Melissa Wen <mwen@igalia.com>,
 Sebastian Wick <sebastian.wick@redhat.com>,
 Robert Mader <robert.mader@collabora.com>,
 Louis Chauvet <louis.chauvet@bootlin.com>,
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Melissa Wen <melissa.srw@gmail.com>,
 Oarora Etimis <oaroraetimis@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Leandro Ribeiro <leandro.ribeiro@collabora.com>,
 linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/4] drm/vkms: Add gamma 2.2 and 2.4 1D curve colorops
Date: Fri,  4 Dec 2026 15:53:39 +0100
Message-ID: <20261204145427.221618-1-robert.mader@collabora.com>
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series implements two LUTs that are typically used for SDR content and
falls into the context of pre- and post-blend pipelines.

It depends on the first commit of
https://lore.kernel.org/dri-devel/20261119195158.2546927-2-harry.wentland@amd.com/
and is implemented in the following Weston MR:
https://gitlab.freedesktop.org/wayland/weston/-/merge_requests/2157

In that MR the curves are further tested to match the corresponding Weston
GL implementations.

Changes in v2:
 - Avoid overflow in test
 - Fix wrong values in gamma22_inv_eotf

Robert Mader (4):
  drm/vkms: Fix inverse lut naming scheme in script
  drm/vkms: Make LUT test reusable
  drm/vkms: Add support for DRM_COLOROP_1D_CURVE_GAMMA22
  drm/vkms: Add support for DRM_COLOROP_1D_CURVE_GAMMA24

 .../gpu/drm/vkms/scripts/color-curve-lut.py   |   40 +-
 drivers/gpu/drm/vkms/tests/vkms_color_test.c  |   44 +-
 drivers/gpu/drm/vkms/vkms_colorop.c           |    6 +-
 drivers/gpu/drm/vkms/vkms_composer.c          |   26 +
 drivers/gpu/drm/vkms/vkms_luts.c              | 1607 +++++++++++++++++
 drivers/gpu/drm/vkms/vkms_luts.h              |    4 +
 6 files changed, 1704 insertions(+), 23 deletions(-)

-- 
2.56.1

