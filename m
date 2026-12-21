Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E15B606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 21:00:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MXjv28af
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7B98710EEEF;
	Mon, 21 Dec 2026 21:00:37 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B217710EA60;
 Mon, 21 Dec 2026 21:00:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id DC45160E4B;
 Mon, 21 Dec 2026 21:00:29 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797886829;
 b=RdGXr3ZRjrofgFuS89jiuYWmwzIU3PjuQ+wA5+1BP11TeMe0fGsSH5Dow+LvDxM+DLZM
 aZxC/dciACiQ0MuawVKdtfzX0NEbL6sQuPm2pp6D5bUk5CPZ5WpgodC5WgoN5GgrMfZCj
 WDcZz8Q4vaIwwNdBYLvJfJLHZyjJrvjwEOtZx1GeqGpKbUow8RyK+y/AvTmaIty3uY0vu
 KM1/OBnDV7Ep28Txv4VBWDdWHgM5Efn83Yc+XgtiyAxT1639ZPjDVrxqvGxEaECCMKOIu
 tV5G11LGNdUAZuxou+QyW+qhOop59owP/rbb61N96KMcXO4Glqihu/SUBWN+vYirEgQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797886829;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=n2mgEOiUXTBsnZdwUeEF2wOzEo7dIbcMgA21Melp76w=;
 b=Y+QloRnuXOvlXq6ooHlQCGFIMWZIJtCfuFAuMeEHtcEnUZUH3UaU9tLgOYcLNBj1VfyI
 eILWi/LltzNkqBvP2DhIy43HYRy0T6p8SQaf7VxNT7Rfx4WHxVuLLfjh10RUyljVimyOn
 E5hhb0jVmhj0DC7hWGrz3as3q6QcZCQnQR4SKq9deFu7GkfOsmHKUGTW0ZxBl8kIunj+V
 ZRt6h5r1QJGJLgKQ73IcNXNiqEvoyFSKgQqfAmrE6Sa/WqORCknmMLLpiR91+Tb9DycVj
 r2KOWJ/sQ+cgfKZUyGvuaDLIrSHk3GVUF/ZZbLA32LunCAztJzrJCJ8oJkDq5+OEqdg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id DBC621F000D9;
 Mon, 21 Dec 2026 21:00:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797886829;
 bh=n2mgEOiUXTBsnZdwUeEF2wOzEo7dIbcMgA21Melp76w=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=MXjv28afbD1Q4J1hkRDnq8VGGab+QXIQJrgkADJnxMS/42jbnUOtvPXlY1Z0k1ht4
 CNSlYglXGXwOdwe3cb2ZK6KwauMU5HtRLU0tjDbhjvItmXtND5VKC6KjGzTEqYdtiW
 z0IDwJGf4NQnZdM5WFrRJdgDo+4q0MD+IOVzgTH5xt+4Q+RBTEZ7L8FVKWFiizNCLI
 y/ebKOwMtjAM0NBE3wO6kfzfg77BS0A7zuf3BYvk1pvX95ZqBZPzWJ4jBXk7f5ohPP
 WI/xrPXRGwcXlD9j1Mh6f0hIhYpPeJyPccJKfMoS4dDbBzKaVhdxJd3Bc6UxtfP8CJ
 4w1n2SGoTyqJQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 3AFE856460;
 Mon, 21 Dec 2026 21:00:28 +0000 (UTC)
From: Shivam Kalra via B4 Relay <devnull+shivamkalra98.zohomail.in@kernel.org>
Date: Tue, 22 Dec 2026 02:29:06 +0530
Subject: [PATCH] drm/nouveau/disp: Ignore ACPI_VIDEO_NOTIFY_PROBE for other
 GPUs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261222-b4-nouveau-acpi-probe-filter-v1-1-bad7230b6774@zohomail.in>
X-B4-Tracking: v=1; b=H4sIABmTKWsC/yXMwQrCMAwA0F8ZORuwUXrwV8RDE1ONSFvadQzG/
 t2qx3d5GzStpg0u0wZVF2uW04A7TCDPkB6Kdh8GOpJ3RIR8xpT7oqFjkGJYambFaO9ZK0pkz+L
 dKQYPoyhVo62//nr7u3V+qczfE/b9Ayi4d5qAAAAA
X-Change-ID: 20261222-b4-nouveau-acpi-probe-filter-cfb6bc613fa6
To: Lyude Paul <lyude.paul@maintainer.cc>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Hans de Goede <hansg@kernel.org>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Shivam Kalra <shivamkalra98@zohomail.in>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797886827; l=3069;
 i=shivamkalra98@zohomail.in; s=20260402; h=from:subject:message-id;
 bh=mycAbcsdIxl1d2YdPT5knaXih7/DE+9xeW5Lx9QilhY=;
 b=3mB79QgXe5brfQAT0f1a80u5cN4AX5Z7eM+WHEexVJgmkRmHUI1StLG8r7bl5pgGttG7lg+DL
 kO7gh0hY114BK2xBOk088Hxe3TLa849MP4Ag9UQe/813JIFBNZOq73W
X-Developer-Key: i=shivamkalra98@zohomail.in; a=ed25519;
 pk=U8kQSxcte8P8iZ6zB7phIj+Yl+i/5ntifBGuclgypx8=
X-Endpoint-Received: by B4 Relay for shivamkalra98@zohomail.in/20260402
 with auth_id=716
X-Original-From: Shivam Kalra <shivamkalra98@zohomail.in>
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
Reply-To: shivamkalra98@zohomail.in
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Shivam Kalra <shivamkalra98@zohomail.in>

nouveau_display_acpi_ntfy() handles every ACPI_VIDEO_NOTIFY_PROBE (0x81)
event on the global ACPI notifier chain regardless of which ACPI video
device emitted it.

On hybrid AMD + NVIDIA laptops (observed on an HP OMEN 16), power-source
changes emit AMD ATIF's Notify(VGA_, 0x81) for the AMD iGPU. Ignoring
info->bus_id causes nouveau to spuriously wake the dGPU from D3cold and
return NOTIFY_BAD, stopping the notifier chain so amdgpu_acpi_event()
never receives the event when nouveau registers first.

When the nouveau device's ACPI companion is an ACPI video device, check
info->bus_id against acpi_device_bid(adev) and return NOTIFY_DONE on
mismatch. Keep the existing behavior when no ACPI video companion exists.

Fixes: 3a6536c51d5d ("drm/nouveau: Intercept ACPI_VIDEO_NOTIFY_PROBE")
Cc: stable@vger.kernel.org # v7.3+
Signed-off-by: Shivam Kalra <shivamkalra98@zohomail.in>
---
Tested on an HP OMEN 16 (AMD Rembrandt iGPU at VGA_, NVIDIA GA104 dGPU
at PEGP) with nouveau probing ahead of amdgpu, tracing an AC unplug via
ftrace on a TTY (display manager stopped to isolate kernel ACPI handling):

Before (nouveau wakes 0000:01:00.0 from D3cold and returns NOTIFY_BAD,
skipping amdgpu_acpi_event on the acpi_video_bus_notify kworker):
  kworker/6:2-236   [006]  405.219556: acpi_video_bus_notify
  kworker/6:2-236   [006]  405.220653: nouveau_display_acpi_ntfy
  kworker/6:2-236   [006]  405.220659: rpm_resume: 0000:01:00.0 flags-5 cnt-1 ...

After (nouveau returns NOTIFY_DONE, amdgpu_acpi_event receives the event,
and 0000:01:00.0 has zero rpm_resume events and remains suspended):
  kworker/8:1-45434 [008] 8330.037814: acpi_video_bus_notify
  kworker/8:1-45434 [008] 8330.038678: nouveau_display_acpi_ntfy
  kworker/8:1-45434 [008] 8330.038686: amdgpu_acpi_event
---
 drivers/gpu/drm/nouveau/nouveau_display.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/gpu/drm/nouveau/nouveau_display.c b/drivers/gpu/drm/nouveau/nouveau_display.c
index 07882624a7f6..ae397a73ac5d 100644
--- a/drivers/gpu/drm/nouveau/nouveau_display.c
+++ b/drivers/gpu/drm/nouveau/nouveau_display.c
@@ -36,6 +36,8 @@
 #include <drm/drm_probe_helper.h>
 #include <drm/drm_vblank.h>
 
+#include <linux/acpi.h>
+
 #include "nouveau_crtc.h"
 #include "nouveau_gem.h"
 #include "nouveau_connector.h"
@@ -517,6 +519,12 @@ nouveau_display_acpi_ntfy(struct notifier_block *nb, unsigned long val,
 
 	if (!strcmp(info->device_class, ACPI_VIDEO_CLASS)) {
 		if (info->type == ACPI_VIDEO_NOTIFY_PROBE) {
+			struct acpi_device *adev = ACPI_COMPANION(drm->dev->dev);
+
+			if (acpi_dev_is_video_device(adev) &&
+			    strcmp(info->bus_id, acpi_device_bid(adev)))
+				return NOTIFY_DONE;
+
 			ret = pm_runtime_get(drm->dev->dev);
 			if (ret == 1 || ret == -EACCES) {
 				/* If the GPU is already awake, or in a state

---
base-commit: 5fe591913550e288e3f19ef56d22f50481b397e8
change-id: 20261222-b4-nouveau-acpi-probe-filter-cfb6bc613fa6

Best regards,
--  
Shivam Kalra <shivamkalra98@zohomail.in>


