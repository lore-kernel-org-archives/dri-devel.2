Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39AC7606A322
	for <dri-devel@archiver.kernel.org>; Sat,  5 Dec 2026 15:22:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=gQpIZ7SK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A0E6D10E1B8;
	Sat,  5 Dec 2026 15:22:01 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 11F5B10E1B8
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 15:21:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Cc:To:Content-Transfer-Encoding:Content-Type:MIME-Version:
 Message-Id:Date:Subject:From:From:Reply-To;
 bh=Gi/yd+R34QhkuT5lC/uS0HcDssmI9SkZcWYAWB62nH8=; t=1796484114; x=2111844114; 
 b=gQpIZ7SKg7IAGSRMzZBHkSAGsi7T7t1pha/vRwEcqWyv2vqzJY6gpvWS8IHvRnMji21a3L07Ral
 amhdlP5SGn86oeFj0EYrEBmVGuSbORKy7ghClW4EQ2RtbWPNIzkqnJ3glaAw+gKA1dVBsoJhuVjUp
 GyjZJ13uEw7r6EoI0i0+isMBOlKSq1kUtT6eDx6n1V4ycQJAR6/rWozFQwhwKoJb8D93nj9a2zaSN
 sC1uFJqOFev9EL7KZvKyrN6sVSUH4OXwSI7rX19tn0TU6k/IsAAOPAqslb4h9LwczOW2eZxThMd9y
 2VaTWsT4s5yTLN2Gq3qjrVbeZg1l9JeyLWjA==;
Received: from [179.105.94.163] (helo=[10.0.0.1])
 by fanzine2.igalia.com with esmtpsa 
 (Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
 (envelope-from <mcanal@igalia.com>) id 1xZraB-00000002TiJ-0DG5;
 Sat, 05 Dec 2026 16:21:51 +0100
From: =?utf-8?q?Ma=C3=ADra_Canal?= <mcanal@igalia.com>
Subject: [PATCH v2 0/2] drm/v3d: Remove V3D 3.3 and 4.1 support
Date: Sat, 05 Dec 2026 12:21:42 -0300
Message-Id: <20261205-v3d-remove-33-41-v2-0-b87873c45c88@igalia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/2WNywrCMBBFf6XM2pHOJPW18j+ki9iM7YBtJJGgl
 P67seDK5Tlwz50hSVRJcKpmiJI1aZgK8KaCbnBTL6i+MHDNOyKuMRuPUcaQBY1BS2j2nbXOkj8
 ahjJ7RLnpa01e2sKDpmeI7/Uh09f+Yvwfy4Q1NkwNX21jnT+ctXd3ddsujNAuy/IBY51JOrEAA
 AA=
X-Change-ID: 20261120-v3d-remove-33-41-37c44a41d932
To: Iago Toral <itoral@igalia.com>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Melissa Wen <mwen@igalia.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Nicolas Saenz Julienne <nsaenz@kernel.org>
Cc: kernel-dev@igalia.com, dri-devel@lists.freedesktop.org, 
 devicetree@vger.kernel.org, 
 =?utf-8?q?Ma=C3=ADra_Canal?= <mcanal@igalia.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2125; i=mcanal@igalia.com;
 h=from:subject:message-id; bh=sPsGFboA7O7qeP9q5fzTsbpf1rfAsYPXqbi0HmX5bBs=;
 b=owEBbQGS/pANAwAKAT/zDop2iPqqAcsmYgBrFCwKt0m+FbRmJlky7Y99d0tkcHGOne/6peeGr
 j5HVtLZJGiJATMEAAEKAB0WIQT45F19ARZ3Bymmd9E/8w6Kdoj6qgUCaxQsCgAKCRA/8w6Kdoj6
 qmZAB/sG53k+ZoeVTXYX8vYrX4zTNIQOtnLzA4IrBxi3PihRXH+7jDnaomtvmF58Iz9rRbU5PnD
 3mJNMV/rsAkLotaMAh+rO3NoC1NkdF9BQbunppTMqdiWoJo0wa+Gw1+DsiSZyatpYmLQzMrkJ0b
 ioh3z9mBH1MYbgWJfztUtz4h9L2DN6L67otWMXIr2fJiKjgeg+9iOqRj7G+H2oEFGfNZIlfjU41
 aqwhljB04OZY+jqK15wHDBk5p4MFUdlD2O3RsI6YfHOTH/2KTwH//IH8M8Gz05LvTLECjuRPUZY
 6c8QBJW8fG9SWOkntC1X07CrCRzJCldFlV/rSfoRn0iiL9XC
X-Developer-Key: i=mcanal@igalia.com; a=openpgp;
 fpr=F8E45D7D0116770729A677D13FF30E8A7688FAAA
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

V3D 3.3 (BCM7268) and V3D 4.1 (BCM7278) were deprecated in v7.3 by commit
7ffcc4fffb45 ("drm/v3d: Deprecate V3D 3.3 and 4.1 support"), following
Mesa dropping support for them in 2024 [1]. The deprecation warning asked
users to report on dri-devel and no one has so far. This series removes
support for both V3D versions.

Patch 1 removes support for V3D 3.3 and 4.1 from the driver.

Patch 2 removes the BCM7268 and BCM7278 compatibles from the DT binding,
as there is no upstream interest in these platforms.

[1] https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/25851

Best regards,
- Maíra

---
v1 -> v2: https://lore.kernel.org/r/20261122-v3d-remove-33-41-v1-0-52152b454ad8@igalia.com

- [1/2] Add Florian's A-b and Iago's R-b
- [1/2] Remove stale V3D 3.3 and 4.1 deprecation notice in v3d_drv.c DOC
        comment (Sashiko)
- [1/2] Add a note in the commit message about V3D_MISCCFG_OVRTMUOUT
        (Iago Toral)
- [2/2] NEW PATCH: "dt-bindings: gpu: v3d: Remove BCM7268 and BCM7278"

---
Maíra Canal (2):
      drm/v3d: Remove V3D 3.3 and 4.1 support
      dt-bindings: gpu: v3d: Remove BCM7268 and BCM7278

 .../devicetree/bindings/gpu/brcm,bcm-v3d.yaml      |  87 ++++--------
 drivers/gpu/drm/v3d/Kconfig                        |   6 +-
 drivers/gpu/drm/v3d/v3d_debugfs.c                  | 150 +++++++++------------
 drivers/gpu/drm/v3d/v3d_drv.c                      |  46 +------
 drivers/gpu/drm/v3d/v3d_drv.h                      |  17 ---
 drivers/gpu/drm/v3d/v3d_gem.c                      | 120 ++---------------
 drivers/gpu/drm/v3d/v3d_irq.c                      |  17 +--
 drivers/gpu/drm/v3d/v3d_perfmon.c                  |  10 +-
 drivers/gpu/drm/v3d/v3d_power.c                    |   1 -
 drivers/gpu/drm/v3d/v3d_regs.h                     |  43 +-----
 drivers/gpu/drm/v3d/v3d_sched.c                    |  18 +--
 drivers/gpu/drm/v3d/v3d_submit.c                   |  13 --
 12 files changed, 124 insertions(+), 404 deletions(-)
---
base-commit: b5a1ab58fb6535064d79c26f3d53936e88769339
change-id: 20261120-v3d-remove-33-41-37c44a41d932

