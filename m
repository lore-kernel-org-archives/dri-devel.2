Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4BA7606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 06:14:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WxNAIQ8W
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E35B110E98E;
	Tue, 15 Dec 2026 06:14:13 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DB11010EBE7;
 Tue, 15 Dec 2026 06:14:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id BFAE345449;
 Tue, 15 Dec 2026 06:14:07 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797315247;
 b=phDrtCXzrRYOXfgKRTBhH7ItnxXJskFpuBP1fILvyhm2RgW1lzfD76hoRWMUMfn5YACj
 tpJiXFqE1gtfPiIIxo2rA6Y0fW7J5QhOSk7KAkalgUoEDdIUvJXEdbTLMiJPvEgeNwvZ0
 aTWCLrcLqrlXzXwYvjHnmfca0FlJagFtXpgd1PltGpXpz+teAFQGxYIs3vgY0pNWYwtQI
 V11vznipTCXX0rIKrM3rA+4fIiGpDnYwe0CJm4OWhXC5C+5yrMXPvEJAlefEIH/MkyqXy
 wwsXAlCHLd1ABXkBjxVzytRAiBn80FNGSSYTXdP1agk0JrrJpgyXrx1N47YJq2GAnnw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797315247;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=dKu013MDADqqpxqqAJDyJAsig9RaakSXrc17QQxHFaU=;
 b=vBGfnUzDU78qVq1mVfI1/p5Eb3psxORw+MVSU5NWeEGimRqt1OGLj+m3PttQUXAveft7
 CO5+qYBu6C0jKsU07C2OUX2AB1BXAobiDxcoY+YOwQuAV8FhFbKY/tBCcoAwgXvOBLl4h
 Nwck6yckXueL+svUrvp13uujjg+ous3KCZI3bXmrpoLdVjK+QHKRJmCYvbpVrgWkOABDp
 no0RyX+jq3fziPA/fU5+QIAhPUHqdgrkWiySkB7zeehsdh2tjb+aXJMIgnRZztL8tTehj
 DZ43heBd3k+GuczY7s4pHW5EtTKOhCDFJRjfxINlubyes84BoxljdQwO3Pe+JHqWMug==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 086691F01566;
 Tue, 15 Dec 2026 06:14:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797315247;
 bh=dKu013MDADqqpxqqAJDyJAsig9RaakSXrc17QQxHFaU=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=WxNAIQ8WaRsC+UcR5/b/ywngaf8yJEtBFw+OmfTmpeIeNs9KhZZ8aMgLG3QZ3XD2T
 G8PIGNOhky+eUQTGEjHh7Da7srD+Oc/5SGXP8cjnXJGFK7aMZ/F6UkIT7AtKUA8Anb
 YsRZoTViZNi1Pz7IMnwaMgM4Bp19pK0GzGgM8AlAkGYP1Gc9gGR3CaP+AJ7LMr/UrA
 QJG9Donw1vP8JDY+kDXO1FiZeIXv3L/5EmHt8RyGPgpksHWTHYdeyn4UIgMTRmreH3
 zbIK7Q0jnkA90tN807/IwlyMzOY7EoMCGobzQdjXdPL6miTgod3stQEXJ3p5I5jeq+
 hpW6VLFsGkEKg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 885F453FD3;
 Tue, 15 Dec 2026 06:14:06 +0000 (UTC)
From: Dave Airlie via B4 Relay <devnull+airlied.redhat.com@kernel.org>
Date: Tue, 15 Dec 2026 16:13:57 +1000
Subject: [PATCH 2/4] drm/nouveau/abi16: return engine classes from the
 device sclass query
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-nouveau-no-wake-v1-2-f498cc90a688@redhat.com>
References: <20261215-nouveau-no-wake-v1-0-f498cc90a688@redhat.com>
In-Reply-To: <20261215-nouveau-no-wake-v1-0-f498cc90a688@redhat.com>
To: Lyude Paul <lyude.paul@maintainer.cc>, 
 Danilo Krummrich <dakr@kernel.org>, David Airlie <airlied@gmail.com>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 Dave Airlie <airlied@redhat.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3764; i=airlied@redhat.com;
 h=from:subject:message-id;
 bh=ka3ygziyRuhVMXRhA0K76hyc4sYu3fFbU19MvP1iWxA=;
 b=owEBbQKS/ZANAwAKAQx081l5xIa+AcsmYgBrINqsFKH4eVd2AZ2nDO1rctuhDrbCncTRX4ESo
 B88ckUxYP6JAjMEAAEKAB0WIQQQptkdobBb0p9t66wMdPNZecSGvgUCayDarAAKCRAMdPNZecSG
 vkfnD/9Mt7mDA644c2/EJQ1h57tKUuX1EszznbbfoYsAoQMbHx3Eok56QXjuCJO2fyXfqKrF8UH
 ACja9BRhaxx5iyliqaGZDIg0/33r6RcY2Hyuk8EW5ECu2vNxSP6cabSTwgXOY8y3h3i+px9AEP9
 L7POJxubpo5c68a8yiM6X5/q6X72LMp6W4gwKQPG3LzPQwMzIeSCSbEpZt2Nb/F+TPn0ESvRBLB
 qeE+WubSXfAzYbyozJPdCC2LCv5mPiexL86bFfGw7TwwvlTNnvzo83YeyIZ4R0C9vLUWRi4wlcz
 ZL3F18S1Uqx0mJTWYv4NzRB4bt0SqSi3zzwyvFlOspLycSL16oGtTpmx1xyOwnnPKZCwMszj9cV
 9MHw9ymYq66X9Lh5CLVFqs6qUIiF/FnN4WuavSPwm0cW6Y9zua1VyvabYwtv/UwgcLF23a8VJi/
 NCf28pAB0qkecyxvEaUb4cKho0yjM+Rvz/UJeaDMxdTkdJqpnB+iKCr4lTVYKw2cXqhy92spdoS
 ew86hnDiQQWGUT/NUghSutGcNxLrDSrehaxwkwC/qmm8Uo4y1SASTN/TSOG2TVtDM5VvozzUHQ3
 RFVG+BERKJzeAcs6kVHSUW3LrWd3DLfdPSOFVESBgwwvsVhuxA5ubGC7Q1TfjAOiJWCVCk1yaPu
 zSy7AjFKnRGX0og==
X-Developer-Key: i=airlied@redhat.com; a=openpgp;
 fpr=10A6D91DA1B05BD29F6DEBAC0C74F35979C486BE
X-Endpoint-Received: by B4 Relay for airlied@redhat.com/default with
 auth_id=1321
X-Original-From: Dave Airlie <airlied@redhat.com>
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
Reply-To: airlied@redhat.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Dave Airlie <airlied@redhat.com>

This adds a new interface to the sclass handling NVIF ioctl,
where passing in NVIF_IOCTL_V0_SCLASS_TOKEN_DEVICE (-1) will
not use an active channel and will probe all classes available
on the device.

This will enumerate all classes available (including video),
and return them to userspace without waking up the GPU.

Signed-off-by: Dave Airlie <airlied@redhat.com>
---
 drivers/gpu/drm/nouveau/include/nvif/ioctl.h |  3 ++
 drivers/gpu/drm/nouveau/nouveau_abi16.c      | 55 +++++++++++++++++++++-------
 2 files changed, 44 insertions(+), 14 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/include/nvif/ioctl.h b/drivers/gpu/drm/nouveau/include/nvif/ioctl.h
index 00015412cb3e..cb8191661d6c 100644
--- a/drivers/gpu/drm/nouveau/include/nvif/ioctl.h
+++ b/drivers/gpu/drm/nouveau/include/nvif/ioctl.h
@@ -40,6 +40,9 @@ struct nvif_ioctl_sclass_v0 {
 	} oclass[];
 };
 
+/* nvif_ioctl_v0::token value for NVIF_IOCTL_V0_SCLASS */
+#define NVIF_IOCTL_V0_SCLASS_TOKEN_DEVICE         (~0ULL)         /* device-wide object classes, plus all runlist engine classes */
+
 struct nvif_ioctl_new_v0 {
 	/* nvif_ioctl ... */
 	__u8  version;
diff --git a/drivers/gpu/drm/nouveau/nouveau_abi16.c b/drivers/gpu/drm/nouveau/nouveau_abi16.c
index edf867c1fdcb..e56ffcf9878a 100644
--- a/drivers/gpu/drm/nouveau/nouveau_abi16.c
+++ b/drivers/gpu/drm/nouveau/nouveau_abi16.c
@@ -29,6 +29,8 @@
 #include <nvif/cl0002.h>
 #include <nvif/unpack.h>
 
+#include <engine/fifo.h>
+
 #include "nouveau_drv.h"
 #include "nouveau_dma.h"
 #include "nouveau_exec.h"
@@ -843,9 +845,10 @@ static int
 nouveau_abi16_ioctl_sclass(struct nouveau_abi16 *abi16, struct nvif_ioctl_v0 *ioctl, u32 argc)
 {
 	struct nvif_ioctl_sclass_v0 *args;
-	struct nouveau_abi16_chan *chan;
-	struct nvif_sclass *sclass;
-	int ret;
+	struct nouveau_abi16_chan *chan = NULL;
+	struct nouveau_drm *drm = abi16->cli->drm;
+	struct nvif_sclass *sclass, *esclass = NULL;
+	int ret, eret = 0;
 
 	if (!ioctl->route || argc < sizeof(*args))
 		return -EINVAL;
@@ -855,22 +858,46 @@ nouveau_abi16_ioctl_sclass(struct nouveau_abi16 *abi16, struct nvif_ioctl_v0 *io
 	if (argc != args->count * sizeof(args->oclass[0]))
 		return -EINVAL;
 
-	chan = nouveau_abi16_chan(abi16, ioctl->token);
-	if (!chan)
-		return -EINVAL;
+	if (ioctl->token != NVIF_IOCTL_V0_SCLASS_TOKEN_DEVICE) {
+		chan = nouveau_abi16_chan(abi16, ioctl->token);
+		if (!chan)
+			return -EINVAL;
 
-	ret = nvif_object_sclass_get(&chan->chan->user, &sclass);
-	if (ret < 0)
-		return ret;
+		ret = nvif_object_sclass_get(&chan->chan->user, &sclass);
+		if (ret < 0)
+			return ret;
+	} else {
+		ret = nvif_object_sclass_get(&drm->client.device.object, &sclass);
+		if (ret < 0)
+			return ret;
+
+		/* The engine classes are served from static kernel data
+		 * (also on RM), so this is safe while suspended and with
+		 * an uninitialised client.
+		 */
+		eret = nvkm_fifo_engine_sclass_get(nvxx_device(drm), &esclass);
+		if (eret < 0) {
+			nvif_object_sclass_put(&sclass);
+			return eret;
+		}
+	}
+
+	for (int i = 0; i < min_t(int, args->count, ret + eret); i++) {
+		const struct nvif_sclass *sc;
+
+		if (i < ret)
+			sc = &sclass[i];
+		else
+			sc = &esclass[i - ret];
 
-	for (int i = 0; i < min_t(u8, args->count, ret); i++) {
-		args->oclass[i].oclass = sclass[i].oclass;
-		args->oclass[i].minver = sclass[i].minver;
-		args->oclass[i].maxver = sclass[i].maxver;
+		args->oclass[i].oclass = sc->oclass;
+		args->oclass[i].minver = sc->minver;
+		args->oclass[i].maxver = sc->maxver;
 	}
-	args->count = ret;
+	args->count = ret + eret;
 
 	nvif_object_sclass_put(&sclass);
+	kfree(esclass);
 	return 0;
 }
 

-- 
2.56.1


