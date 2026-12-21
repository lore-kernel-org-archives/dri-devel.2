Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90947606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 02:32:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bdq8Aq69
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E1F8010E041;
	Mon, 21 Dec 2026 02:32:39 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1AB7810E041
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 02:32:33 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B32CF6010E;
 Mon, 21 Dec 2026 02:32:31 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797820351;
 b=B4ahS47PS837dfBwUS4L+DcYhxYKZpZsqfdYnrmaZuvzxUerDIUcM66/1k299RHWHgxZ
 hU8a+i06ddDzYWQ+37fnek0+IugqcnXFXwml25fcw36muOKsUZJ9iYAc2bxDetEthM+62
 NLRClhPfL5BgooJrYOKheGDo3y0k66++3A3QglCuuWSdGlHkCX+ifs8gwqAuktNn2FW64
 LkK9SmPnzfHW6PJuSAH3x8xHK2RHG0+5UK4INF1AhmoUxlHcJPop6MfWM19SnU1ySmJYt
 hFvRWuAlGj3c/Cdh5CO8VZ9PBh7DYQIs2QcDH0VvfGLkmNccHyowWxWa04UMQfR0zBw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797820351;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=jHrVimKSdcaLrI3CsziMooH/PARhpB981chpBDCCrYA=;
 b=SUcbjNnGAztnH+Iuavm9C1pkLgJvNo7xEtc+pgKrEGrg5/IBYP4PGOXZ7ivaOyUOVMvg
 e2zQev9PpB+HNgy1tx7XNSlXd7XE5z0ORxCelikeLy6kAtpergmlEvDiA2GiMCq+/9pQ7
 rgjPADNWNLZfh4fCQiplVrRyfOiB87I1oY4tpdlfR8OyIiqzdgZZa92S0MOdfbi/y2G2u
 ACSWLJJqvizESEKKRHEJA37caNPFJ4Pk/tCGTwBF/bAcayPw+N0H4b6taBe57fOsbfzXX
 YCLNPViEoflLbXUn4/c9CRaJLEPHofEQx3+gRYN6i8aXmmBmC6zao9YapKIpoV9EjqA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id CE8501F000D9;
 Mon, 21 Dec 2026 02:32:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797820351;
 bh=jHrVimKSdcaLrI3CsziMooH/PARhpB981chpBDCCrYA=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=Bdq8Aq69CtFnuHRJvscuNv58lFiXZlERWy/ypITj/hgFEWTJH1J7wDAiJJeXZ+DtC
 IV8eGF45oUVlxyjmkb5JMsEfq9ZeG2iKUvQiN2lglMiRcmHD47vgifDmnoX6bLa8d0
 bL+Z4Opc3Oh+bTxS8U0FkSELAi4zSE8YTBkcWOYT9/Op5Gu8lYDJb1Y4d6n18XTLxA
 KmqrOBG+frZ6ZNtU40q+bexJByi83XEbATzoJ+KiCkNJc7QqUEN7IC0gf1ZLIEPsZv
 399lgFIR0v3MzPkHwDNEUA7e+xh8RjnIgh+gHLG6AQpndcmc4XuQcPl6l6UijAL03r
 grJ+V8eXN312A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 3146C55DDC;
 Mon, 21 Dec 2026 02:32:30 +0000 (UTC)
From: Alexandre Hamamdjian via B4 Relay
 <devnull+azkali.limited.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 09:32:29 +0700
Subject: [PATCH v2] drm/tegra: Initialize the polling helper after the outputs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261221-tegra-drm-hpd-poll-order-v2-1-dae8f10d075f@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/42NSwqDMBBArxJm7ZROFqKueo/iIp+JpqiRiUqLe
 PeivUCXDx7v7ZBZImdo1A7CW8wxTdAoXShwvZk6xuihUaDvuiRNNS7ciUEvI/azxzkNAybxLGh
 tWVlLrvKBoVAwC4f4vtLP9sd5tS92y9k7jT7mJcnnem90en9sNkJCbYOl2lTBhfrRjSYON5dGa
 I/j+AIplitk0gAAAA==
X-Change-ID: 20261219-tegra-drm-hpd-poll-order-bb68bb1c8dfe
To: Thierry Reding <thierry.reding@kernel.org>, 
 Mikko Perttunen <mperttunen@nvidia.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Jonathan Hunter <jonathanh@nvidia.com>
Cc: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 dri-devel@lists.freedesktop.org, linux-tegra@vger.kernel.org, 
 Alexandre Hamamdjian <azkali.limited@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797820349; l=2869;
 i=azkali.limited@gmail.com; s=20260510; h=from:subject:message-id;
 bh=oMoac8dz5jREQXq3Ic5Ven9IoRUiylfmDaOQMIi00Z4=;
 b=mC6i8k3vGxPit0KKhFCzSTAyLMeiIBAgD64rkkd2bFE31j5tssF4CWti5Byov7am6I3ZCwziD
 djyxXsDz2epCwcqiUQVfLB0J31cIIhfzM7TM2sM6DAetIrQF3/pumXK
X-Developer-Key: i=azkali.limited@gmail.com; a=ed25519;
 pk=I0Z0IdCdQJqNGX+FQUnXhrHg950u3cM6Xzz3YT6JOyQ=
X-Endpoint-Received: by B4 Relay for azkali.limited@gmail.com/20260510 with
 auth_id=774
X-Original-From: Alexandre Hamamdjian <azkali.limited@gmail.com>
Content-Transfer-Encoding: 7bit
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
Reply-To: azkali.limited@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Alexandre Hamamdjian <azkali.limited@gmail.com>

drm_kms_helper_poll_init() enables hotplug detection on the connectors
it finds, but the outputs only register theirs in host1x_device_init(),
which runs after it. Since commit 8e9c475060bf ("drm/bridge:
display-connector: don't autoenable HPD IRQ") the HPD interrupt is
requested disabled, so it is never enabled and a cable is never
detected.

The order dates from commit e2215321ff18 ("drm/tegra: Implement
race-free hotplug detection"). Initialize the polling helper once the
outputs are there and the initial state exists, and stop it first on
the error path.

Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
---
Tested on the NVIDIA SHIELD Portable (Tegra114) on top of v7.4-rc7: the
HPD interrupt fires on plug and unplug, the EDID is read on plug and the
HDMI connector status follows without a forced detect. On linux-next it
is build tested only.

I wrote v1. For v2 the Claude AI assistant made the reorder asked for in
review, and ran the builds and the tests on the device.
---
Changes in v2:
- Initialize the polling helper after the initial state is created, not
  right after the outputs (Sashiko).
- Stop it at the hub label, before the hub cleanup.
- Reference the commit the order really dates from.
- Link to v1: https://patch.msgid.link/20261219-tegra-drm-hpd-poll-order-v1-1-2bfb19a8fcf9@gmail.com
---
 drivers/gpu/drm/tegra/drm.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/tegra/drm.c b/drivers/gpu/drm/tegra/drm.c
index 9fdb9e70eb0a..547a072c26e3 100644
--- a/drivers/gpu/drm/tegra/drm.c
+++ b/drivers/gpu/drm/tegra/drm.c
@@ -1184,8 +1184,6 @@ static int host1x_drm_probe(struct host1x_device *dev)
 	drm->mode_config.funcs = &tegra_drm_mode_config_funcs;
 	drm->mode_config.helper_private = &tegra_drm_mode_config_helpers;
 
-	drm_kms_helper_poll_init(drm);
-
 	err = host1x_device_init(dev);
 	if (err < 0)
 		goto poll;
@@ -1249,6 +1247,8 @@ static int host1x_drm_probe(struct host1x_device *dev)
 	if (err)
 		goto hub;
 
+	drm_kms_helper_poll_init(drm);
+
 	/*
 	 * Only take over from a potential firmware framebuffer if any CRTCs
 	 * have been registered. This must not be a fatal error because there
@@ -1279,6 +1279,8 @@ static int host1x_drm_probe(struct host1x_device *dev)
 	return 0;
 
 hub:
+	drm_kms_helper_poll_fini(drm);
+
 	if (tegra->hub)
 		tegra_display_hub_cleanup(tegra->hub);
 device:
@@ -1291,7 +1293,6 @@ static int host1x_drm_probe(struct host1x_device *dev)
 
 	host1x_device_exit(dev);
 poll:
-	drm_kms_helper_poll_fini(drm);
 	drm_mode_config_cleanup(drm);
 domain:
 	if (tegra->domain)

---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261219-tegra-drm-hpd-poll-order-bb68bb1c8dfe

Best regards,
--  
Alexandre Hamamdjian <azkali.limited@gmail.com>


