Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56E0C606A323
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 16:09:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=XP6f7/ad
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BAE8910EB66;
	Thu, 17 Dec 2026 16:09:33 +0000 (UTC)
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com
 [210.118.77.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9E63D10EBD3
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 16:09:27 +0000 (UTC)
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
 by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id
 20261217160926euoutp02fcea82d9008ab22a6ab21ea8a034bdfe~yFldzSYU43071830718euoutp02M
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 16:09:26 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com
 20261217160926euoutp02fcea82d9008ab22a6ab21ea8a034bdfe~yFldzSYU43071830718euoutp02M
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
 s=mail20170921; t=1797523766;
 bh=HPr46Y9dBQEfeH2HUeq8gvjGlpDM2aJlu5tv61vdlJ0=;
 h=From:To:Cc:Subject:Date:References:From;
 b=XP6f7/adCZ5JqnQHN3nx3wQv5aDgdR3mz+st4TsgDeQcnRyTeBwWtdrfXE1wpUjhn
 i38FdWEpmZdQXRjBSlWHynTtvOh/Pf6oviDqLK1N8G/zCdQqFL8MxJ9lpgyMByBr3M
 6C9ObOxxmvzF+EjW980c2YF4HDqzUnGT0NtVu3Fk=
Received: from eusmtip1.samsung.com (unknown [203.254.199.221]) by
 eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
 20261217160925eucas1p23f25d54f3bbce738fcfe3c7f87f57242~yFlddZte00165201652eucas1p2a;
 Thu, 17 Dec 2026 16:09:25 +0000 (GMT)
Received: from AMDC4653.digital.local (unknown [106.120.51.32]) by
 eusmtip1.samsung.com (KnoxPortal) with ESMTPA id
 20261217160925eusmtip116726e7cd62f458fedc291073e4867cc~yFlc1QDfw2588825888eusmtip1Z;
 Thu, 17 Dec 2026 16:09:25 +0000 (GMT)
From: Marek Szyprowski <m.szyprowski@samsung.com>
To: dri-devel@lists.freedesktop.org, linux-samsung-soc@vger.kernel.org
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, Inki Dae
 <inki.dae@samsung.com>, Seung-Woo Kim <sw0312.kim@samsung.com>, Andrzej
 Hajda <andrzej.hajda@intel.com>, David Airlie <airlied@gmail.com>, Simona
 Vetter <simona@ffwll.ch>, Krzysztof Kozlowski <krzk@kernel.org>, Peter
 Griffin <peter.griffin@linaro.org>, Alim Akhtar <alim.akhtar@samsung.com>,
 Maxime Ripard <mripard@kernel.org>
Subject: [PATCH v2 0/2] drm/exynos: dsi: Add the component from the DSI host
 attach hook
Date: Thu, 17 Dec 2026 17:09:13 +0100
Message-ID: <20261217160917.2405309-1-m.szyprowski@samsung.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CMS-MailID: 20261217160925eucas1p23f25d54f3bbce738fcfe3c7f87f57242
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261217160925eucas1p23f25d54f3bbce738fcfe3c7f87f57242
X-EPHeader: CA
X-CMS-RootMailID: 20261217160925eucas1p23f25d54f3bbce738fcfe3c7f87f57242
References: <CGME20261217160925eucas1p23f25d54f3bbce738fcfe3c7f87f57242@eucas1p2.samsung.com>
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
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

This series reworks the Exynos DSI glue to follow the preferred design
described in the "special care dsi" section of drivers/gpu/drm/drm_bridge.c
and implemented by vc4_dsi: the MIPI-DSI host is registered in probe and
the component is added to the DRM master only once a downstream panel or
bridge has attached to the host. The bind hook then attaches the whole
bridge chain, so the downstream device is always attached before the DRM
device is registered.

The current design lets the panel or bridge attach at any time after the
bind, including between the creation of the initial KMS state and
drm_dev_register(). Together with panel_bridge_attach() only creating the
connector state on an already registered device, this can leave the panel
connector without a state.

The first patch fixes a TE interrupt ordering issue that the rework would
otherwise expose, the second one is the rework itself.

This patchset has been developed with an aid of LLM under my supervision.
It has been tested on real Trats, Trats2, Arndale and TM2e boards.

Best regards
Marek Szyprowski, PhD
Samsung R&D Institute Poland


Changelog:

v2:
- Added patch 1/2: unregister the TE interrupt before the platform detach
  hook runs, as the hook now removes the component and tears down the DRM
  objects the TE handler uses, as pointed out by the Sashiko review
- Attach the bridge in the bind hook without a previous bridge instead of
  looking at the encoder's bridge chain, which is empty at that point, as
  pointed out by the Sashiko review
- Dropped the unused drm/drm_probe_helper.h include

v1: https://lore.kernel.org/all/20261217131257.2270956-1-m.szyprowski@samsung.com/


Patch summary:

Marek Szyprowski (2):
  drm/bridge: samsung-dsim: Unregister the TE interrupt before detaching
  drm/exynos: dsi: Add the component from the DSI host attach hook

 drivers/gpu/drm/bridge/samsung-dsim.c   |  8 ++-
 drivers/gpu/drm/exynos/exynos_drm_dsi.c | 78 +++++++++++--------------
 2 files changed, 39 insertions(+), 47 deletions(-)

-- 
2.43.0

