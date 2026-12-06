Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1C16606A321
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 14:38:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bLwcbvgA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2FD4D10E9AF;
	Sun,  6 Dec 2026 14:38:19 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8080910E40E;
 Sun,  6 Dec 2026 14:38:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5BCB7450BC;
 Sun,  6 Dec 2026 14:38:06 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796567886;
 b=ztgJjg/YgXIM1EwL3pwr0AyUI9fHauvhFIZTxXQRp6fmd/fcNnE9LvEHg4CX7TF4rD2n
 pE2ydWzh5iS9hz44qdgKcnUk8WcQcQQJh5DS+xAJ6uagm6t/PuR7odMDtSs/O3x5kJiZu
 IvGF6ncgyT/fdhciBJsXtAdHEADVafkTEBt6N/dW8kxyF6PNDlqEu+0oxkqmMnkMf0Qus
 38jXh1jn48sK1bJ2HPlLWUbb06fk4VuKPe74FrRMjclIT6bJC6p5r2tdu09onNzW5D1ja
 Md2FEVXOQ5TyUCxU28Nzj+2K7oHKP30abJ0QvGNYYdc6ThXWLuwMspw4V1dNA/5xEaA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796567886;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=ORsdfXePsAzGDsD94fGN8pMIFCsiXwEiE26xnVAt4QA=;
 b=J6nmGHASZOcOJ4cOasi99Hu5w52fuS3IDNJI24Qe4zAdthMzDojgIlEcoiIcX/PzXWnU
 VGz+42nBvebSOI0qbLC4jGnzZ3b2GYTZ0HiI+JeUjbKaAjhL30JLyim8gLu6PoMjTu3kt
 FFmuOwpppUU+JstsQVLoo7D1KUV/W0926P4rF94sFKfG8tWTMlf4llOCHVk7cTPP0/Num
 Y/2QsdN6K6CQM9UsvsZ0tL4eDIgiqyYVyNoo0m3GbH5nJgTnmlnrI+bLB8++KqHpCZdLt
 kiXfmTjP7TSm5nk+uGfV8j6uG5/wSs6Eec5LqlxcqBKKoJl7GHWcQQhT+xrQdsTe1Qw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 8C62A1F00A14;
 Sun,  6 Dec 2026 14:38:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796567886;
 bh=ORsdfXePsAzGDsD94fGN8pMIFCsiXwEiE26xnVAt4QA=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=bLwcbvgAO8Y2n8OKOpVXx0sJz5VJe9mHHywlmZ8NM7sm3jCibFAsLm9WlF2mk/6Oy
 nmTFct3cvrbMiRNVQCyp4k/UxEPSjcFhmLbiXu2xlHjnOsBF8qtRf75L8r1M++PYVD
 oUYv62bbN3PolZfIe8tFjdhLeP9rdmkIsMQBnlx4I0U5NKTUS+x1BhNXnk+oBrzXoG
 1JjOrtPlTXMuqgqFfGLQxqGq+Eetox4PY42HNBV1EnjURF3YLvYYuSIAdCZjvd1sJF
 yIieEZ/J6frLg7CUh+zAT+TljHGNFrbE2H3CDxTezKWlLB381328M8y4eLiWpOGUq8
 FrLt5fIEp+hKA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 1B78A507B9;
 Sun,  6 Dec 2026 14:38:03 +0000 (UTC)
From: Jakub Ludera via B4 Relay <devnull+jakub_ludera.tuta.io@kernel.org>
Date: Sun, 06 Dec 2026 04:30:02 +0100
Subject: [PATCH v2 1/3] drm/nouveau/therm: guard fanboost against PMU
 control and split gv100_therm
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261206-fix-gp100-hwmon-pwm-v2-1-701cd99b3585@tuta.io>
References: <20261206-fix-gp100-hwmon-pwm-v2-0-701cd99b3585@tuta.io>
In-Reply-To: <20261206-fix-gp100-hwmon-pwm-v2-0-701cd99b3585@tuta.io>
To: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Jakub Ludera <jakub_ludera@tuta.io>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796527802; l=6249;
 i=jakub_ludera@tuta.io; s=20261205; h=from:subject:message-id;
 bh=OFh03Gt4kav4ekkvXBtzDTgaZ78XHu/en3qiim+QzI0=;
 b=eb8+H+h38MVC5JBoUWKZXHVJrxwTiTYVMAUUQNRWvdLdv7DSkYqy/bH7H0g0EyVTyPaSVu4Ze
 bpThg3X3BZuANKNJT+Rp+h50gouxJHGOSJx1waTRGRJpjsJRMcPG4oj
X-Developer-Key: i=jakub_ludera@tuta.io; a=ed25519;
 pk=PUqucmFLe292OYjR65M4jI5TnRJKljObf0+4MHb+N7c=
X-Endpoint-Received: by B4 Relay for jakub_ludera@tuta.io/20261205 with
 auth_id=1760
X-Original-From: Jakub Ludera <jakub_ludera@tuta.io>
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
Reply-To: jakub_ludera@tuta.io
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DATE_IN_PAST_06_12,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jakub Ludera <jakub_ludera@tuta.io>

When fan management is controlled by VBIOS/PREOS PMU firmware,
NVKM_THERM_THRS_FANBOOST should not invoke nvkm_therm_fan_set(), which
would issue unsynchronized PWM MMIO writes and potentially zero the
fan duty cycle when VBIOS fan tables are unparsed. Skip fanboost
fan updates when nvkm_pmu_fan_controlled() is true.

Also split out gv100_therm_new() for Volta (GV100) and Turing
(TU102-TU117) so subsequent Pascal PWM register wiring in gp100_therm
does not apply 0x10eb10-0x10eb24 offsets to Volta+ chipsets where the
PGC6_SCI block moved to 0x118f00.

Signed-off-by: Jakub Ludera <jakub_ludera@tuta.io>
---
 drivers/gpu/drm/nouveau/include/nvkm/subdev/therm.h |  1 +
 drivers/gpu/drm/nouveau/nvkm/engine/device/base.c   | 12 ++++++------
 drivers/gpu/drm/nouveau/nvkm/subdev/therm/gp100.c   | 16 ++++++++++++++++
 drivers/gpu/drm/nouveau/nvkm/subdev/therm/temp.c    |  4 +++-
 4 files changed, 26 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/include/nvkm/subdev/therm.h b/drivers/gpu/drm/nouveau/include/nvkm/subdev/therm.h
index bd04f49272a6..eb416f36f60a 100644
--- a/drivers/gpu/drm/nouveau/include/nvkm/subdev/therm.h
+++ b/drivers/gpu/drm/nouveau/include/nvkm/subdev/therm.h
@@ -116,4 +116,5 @@ int gk104_therm_new(struct nvkm_device *, enum nvkm_subdev_type, int inst, struc
 int gm107_therm_new(struct nvkm_device *, enum nvkm_subdev_type, int inst, struct nvkm_therm **);
 int gm200_therm_new(struct nvkm_device *, enum nvkm_subdev_type, int inst, struct nvkm_therm **);
 int gp100_therm_new(struct nvkm_device *, enum nvkm_subdev_type, int inst, struct nvkm_therm **);
+int gv100_therm_new(struct nvkm_device *, enum nvkm_subdev_type, int inst, struct nvkm_therm **);
 #endif
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/device/base.c b/drivers/gpu/drm/nouveau/nvkm/engine/device/base.c
index a2ed8c4fe52a..bf8efb15f324 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/device/base.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/device/base.c
@@ -2320,7 +2320,7 @@ nv140_chipset = {
 	.pci      = { 0x00000001, gp100_pci_new },
 	.pmu      = { 0x00000001, gp102_pmu_new },
 	.privring = { 0x00000001, gm200_privring_new },
-	.therm    = { 0x00000001, gp100_therm_new },
+	.therm    = { 0x00000001, gv100_therm_new },
 	.timer    = { 0x00000001, gk20a_timer_new },
 	.top      = { 0x00000001, gk104_top_new },
 	.vfn      = { 0x00000001, gv100_vfn_new },
@@ -2355,7 +2355,7 @@ nv162_chipset = {
 	.pci      = { 0x00000001, gp100_pci_new },
 	.pmu      = { 0x00000001, gp102_pmu_new },
 	.privring = { 0x00000001, gm200_privring_new },
-	.therm    = { 0x00000001, gp100_therm_new },
+	.therm    = { 0x00000001, gv100_therm_new },
 	.timer    = { 0x00000001, gk20a_timer_new },
 	.top      = { 0x00000001, gk104_top_new },
 	.vfn      = { 0x00000001, tu102_vfn_new },
@@ -2390,7 +2390,7 @@ nv164_chipset = {
 	.pci      = { 0x00000001, gp100_pci_new },
 	.pmu      = { 0x00000001, gp102_pmu_new },
 	.privring = { 0x00000001, gm200_privring_new },
-	.therm    = { 0x00000001, gp100_therm_new },
+	.therm    = { 0x00000001, gv100_therm_new },
 	.timer    = { 0x00000001, gk20a_timer_new },
 	.top      = { 0x00000001, gk104_top_new },
 	.vfn      = { 0x00000001, tu102_vfn_new },
@@ -2425,7 +2425,7 @@ nv166_chipset = {
 	.pci      = { 0x00000001, gp100_pci_new },
 	.pmu      = { 0x00000001, gp102_pmu_new },
 	.privring = { 0x00000001, gm200_privring_new },
-	.therm    = { 0x00000001, gp100_therm_new },
+	.therm    = { 0x00000001, gv100_therm_new },
 	.timer    = { 0x00000001, gk20a_timer_new },
 	.top      = { 0x00000001, gk104_top_new },
 	.vfn      = { 0x00000001, tu102_vfn_new },
@@ -2460,7 +2460,7 @@ nv167_chipset = {
 	.pci      = { 0x00000001, gp100_pci_new },
 	.pmu      = { 0x00000001, gp102_pmu_new },
 	.privring = { 0x00000001, gm200_privring_new },
-	.therm    = { 0x00000001, gp100_therm_new },
+	.therm    = { 0x00000001, gv100_therm_new },
 	.timer    = { 0x00000001, gk20a_timer_new },
 	.top      = { 0x00000001, gk104_top_new },
 	.vfn      = { 0x00000001, tu102_vfn_new },
@@ -2495,7 +2495,7 @@ nv168_chipset = {
 	.pci      = { 0x00000001, gp100_pci_new },
 	.pmu      = { 0x00000001, gp102_pmu_new },
 	.privring = { 0x00000001, gm200_privring_new },
-	.therm    = { 0x00000001, gp100_therm_new },
+	.therm    = { 0x00000001, gv100_therm_new },
 	.timer    = { 0x00000001, gk20a_timer_new },
 	.top      = { 0x00000001, gk104_top_new },
 	.vfn      = { 0x00000001, tu102_vfn_new },
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/therm/gp100.c b/drivers/gpu/drm/nouveau/nvkm/subdev/therm/gp100.c
index 5392833d3614..25de5889119e 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/therm/gp100.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/therm/gp100.c
@@ -50,6 +50,22 @@ gp100_therm = {
 	.program_alarms = nvkm_therm_program_alarms_polling,
 };
 
+static const struct nvkm_therm_func
+gv100_therm = {
+	.temp_get = gp100_temp_get,
+	.program_alarms = nvkm_therm_program_alarms_polling,
+};
+
+int
+gv100_therm_new(struct nvkm_device *device, enum nvkm_subdev_type type, int inst,
+		struct nvkm_therm **ptherm)
+{
+	if (nvkm_gsp_rm(device->gsp))
+		return -ENODEV;
+
+	return nvkm_therm_new_(&gv100_therm, device, type, inst, ptherm);
+}
+
 int
 gp100_therm_new(struct nvkm_device *device, enum nvkm_subdev_type type, int inst,
 		struct nvkm_therm **ptherm)
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/therm/temp.c b/drivers/gpu/drm/nouveau/nvkm/subdev/therm/temp.c
index b828dec2e3e7..f1017f8b966e 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/therm/temp.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/therm/temp.c
@@ -23,6 +23,8 @@
  */
 #include "priv.h"
 
+#include <subdev/pmu.h>
+
 static void
 nvkm_therm_temp_set_defaults(struct nvkm_therm *therm)
 {
@@ -102,7 +104,7 @@ nvkm_therm_sensor_event(struct nvkm_therm *therm, enum nvkm_therm_thrs thrs,
 	active = (dir == NVKM_THERM_THRS_RISING);
 	switch (thrs) {
 	case NVKM_THERM_THRS_FANBOOST:
-		if (active) {
+		if (active && !nvkm_pmu_fan_controlled(subdev->device)) {
 			nvkm_therm_fan_set(therm, true, 100);
 			nvkm_therm_fan_mode(therm, NVKM_THERM_CTRL_AUTO);
 		}

-- 
2.56.1


