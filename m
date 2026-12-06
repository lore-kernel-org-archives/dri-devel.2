Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87B92606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:43:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=TAuCEyOx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5A6F510FB95;
	Tue,  8 Dec 2026 15:43:22 +0000 (UTC)
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D824310E0AC
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 04:28:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Ga
 nxM+fvCOnw727NhFr41MxRTV+TghMMjd15D0+bQOw=; b=TAuCEyOx4AEppNDvjn
 k/C1CjISQh7CdeaU1oNED34aUHrcG2/dZYBTtIJ6SN2YikGcbhg7FZxzrYs2pwzG
 btrIxSNZlWBd9SVvZ3zV8O1WN8HU4RjVgbUZDg7Ca890St5k4Ok8Eu3OK0Gxf+7x
 b54yMbW25MNIIALuePkk4XxDM=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
 by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id
 _____wD3X+w_5BRrXY66Ng--.31974S2; 
 Sun, 06 Dec 2026 12:27:44 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Thierry Reding <thierry.reding@kernel.org>,
 Mikko Perttunen <mperttunen@nvidia.com>
Cc: Jonathan Hunter <jonathanh@nvidia.com>, dri-devel@lists.freedesktop.org,
 linux-tegra@vger.kernel.org, stable@vger.kernel.org,
 Shirong Zhao <shxzhaosr@163.com>
Subject: [PATCH] drm/tegra: reject modes with zero vertical refresh rate
Date: Sun,  6 Dec 2026 12:27:42 +0800
Message-ID: <20261206042742.18-1-shxzhaosr@163.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wD3X+w_5BRrXY66Ng--.31974S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ZFyktr47tFWkuryfGFWrGrg_yoW8GF1fpr
 47GFyfCrs5JrySva1vyFyrur95C3W3tayxKa4qya13u3Z8JrW7J343JrZ8WFWUJrWDKw12
 qFn3uryavry0kaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zixsqtUUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7gApZ2sU5EB68wAA3y
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:14 +0000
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

tegra_dsi_encoder_atomic_check() stores
state->vrefresh = drm_mode_vrefresh(&crtc_state->mode) and
tegra_dsi_set_timeout() later computes

	timeout = (bclk / vrefresh) / 512;

drm_mode_vrefresh() returns 0 when htotal or vtotal is 0 or when the
clock*num or htotal*vtotal*den product overflows, and
tegra_dsi_connector_mode_valid() returns MODE_OK unconditionally, so a
crafted mode supplied through DRM_IOCTL_MODE_ATOMIC/SETCRTC reaches the
division with vrefresh == 0 and raises a divide error.

Reject such modes in tegra_dsi_encoder_atomic_check().

Fixes: dec727399a4b ("drm/tegra: Add DSI support")
Cc: stable@vger.kernel.org
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
 drivers/gpu/drm/tegra/dsi.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/gpu/drm/tegra/dsi.c b/drivers/gpu/drm/tegra/dsi.c
index b694c4a..4de0451 100644
--- a/drivers/gpu/drm/tegra/dsi.c
+++ b/drivers/gpu/drm/tegra/dsi.c
@@ -1000,6 +1000,10 @@ tegra_dsi_encoder_atomic_check(struct drm_encoder *encoder,
 		return err;
 
 	state->vrefresh = drm_mode_vrefresh(&crtc_state->mode);
+	if (!state->vrefresh) {
+		/* drm_mode_vrefresh() returns 0 on overflow or zero h/vtotal */
+		return -EINVAL;
+	}
 
 	/* compute byte clock */
 	state->bclk = (state->pclk * state->mul) / (state->div * state->lanes);
-- 
2.53.0

