Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70D48606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 03:53:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EPeMyNEs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D7A1910E3F5;
	Wed,  9 Dec 2026 03:53:37 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5E66F10E3F5;
 Wed,  9 Dec 2026 03:53:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3F2BF601FA;
 Wed,  9 Dec 2026 03:53:31 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796788411;
 b=qPcDY/X2zwpCWtjhM1O8covbWteNRHv/Z88tvlZfgWpepaiygnhSNngbFXbrCpaHHSqB
 hL/+BAOOiUw+OzGHcG8CyhXeNZP2gN7KPoCIvNrEbnewKfl+NdagcjXlsfVYyiP4OsRnH
 77N6i66jO5XKncPXWehQTJfY02Y53qb5ZetmGxB4sXH90suKvjwm++t0uzCPCyrKfKzLs
 hSzy1MhtvfnRirQ+Wb7VtoIwMoHnVw+HaOTUO7SF5T0UvH+5pe7QfqJzbTQNbzgA6Q+Uh
 3B9wXYDLTYrc97Q1SlmpdhPFCoRd02GxgiqoC8R6H53060JVLHXURm3VTHtCHgZndDg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796788411;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=ESEiPu0rJblUCMD+OtOPxO2MtQQDLrGQt3VRIkO0iAc=;
 b=WZxY65Wm1zk8uCD4rwXERhRKwPP5TEOY1soqZZsr+WvllgPAjhV8GrkxIuoxFxxSs/BW
 wMCkEDkoyalxXFqoDO0qrd7pFAXGyMeTP4WEla4PMojd2LA3szuBsi5tsiz9c/iL61Ch2
 s4pQy/485hFB2pu89R0uxSxoCUf2EAymDit+jqlhO6oxN7NKfvCRP9tTOLrnlm2wBxwu6
 BYHhKkL4NWiPZ2EqrlrjTlIU2oX2/YPekQ6asAS5iQwl9s7HOp5fNHlIU9ZirhLafBmfT
 MGBwSC7d7rIfCTgs4vS6zpMe0yEAfTcrDI4CstrbKH08b7NzLubVSKpFMToKUbsv+rw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 75C481F00936;
 Wed,  9 Dec 2026 03:53:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796788410;
 bh=ESEiPu0rJblUCMD+OtOPxO2MtQQDLrGQt3VRIkO0iAc=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=EPeMyNEsgu3kPNL5Sd1D9CWiInKUVyeO+m/FFP+9v/lqRBy6pKEK2QgadzJZzh9AD
 DDVIXAYr6sXvMbCKjuKclZc2DuYY0ZxfB8QV+wN8pXQWsLLcCU3sDHCg/i5EYOgQC0
 aJF6DvBFuj6OGG5TtxiZ0Aw4OMPu9FjPwIlXAJOZchRPAbhr5ysbAqUrj3DSuaNwTG
 CthJxvdF6/gsOdDcBQXyN5iqBL1HzEyE9YF17HuMroS1uWigsbmN8XJXdeoqXOHW17
 4kFXp6AbHgavIAwFmOqpHpp+vO8SrEOeo2Vn0M4rxITK/OK0XN3YtRvGmVNdXz6E8S
 NRsi7V3ZgvuXQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id C3F1B516DF;
 Wed,  9 Dec 2026 03:53:29 +0000 (UTC)
From: Dave Airlie via B4 Relay <devnull+airlied.redhat.com@kernel.org>
Date: Wed, 09 Dec 2026 13:53:14 +1000
Subject: [PATCH] drm/nouveau: don't wait for buffer idle on every move
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261209-nouveau-bo-wait-v1-1-f4634e4071cd@redhat.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MywqAIBBA0V+JWTeQglL9SrTwMdVsNLQXhP+et
 DyLe1/IlJgyjM0LiS7OHEOFaBtwmwkrIftqkJ3UQnYDhnheZE60EW/DB1IvFqe9dVYpqNWeaOH
 nP05zKR+vAoEdYQAAAA==
X-Change-ID: 20261209-nouveau-bo-wait-e81fc6dbcb55
To: Lyude Paul <lyude.paul@maintainer.cc>, 
 Danilo Krummrich <dakr@kernel.org>, David Airlie <airlied@gmail.com>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 Dave Airlie <airlied@redhat.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1796; i=airlied@redhat.com;
 h=from:subject:message-id;
 bh=12kD245Tu8qbhAzl7avXJ47eiW0UIUImn5Ww5yTVNqM=;
 b=owEBbQKS/ZANAwAKAQx081l5xIa+AcsmYgBrGNCsQdvdOYl/C5m7eWTJsFmsx5JzCJd1siWXY
 sPofSDhZw6JAjMEAAEKAB0WIQQQptkdobBb0p9t66wMdPNZecSGvgUCaxjQrAAKCRAMdPNZecSG
 vuZSD/943QAU3rRq1xVuPARarAayVBn52uPPfqfP/jblaEp9J+F4fnaUmQwcQnm9IZVpmvBoQSb
 al9OhfpREhhC3HsXm1XryOUg4fn7lkAJhjEfmhV7TFHbNh7Frju8oPly7o/ImIwnp4ExmowcR8+
 bCAoIVE7z6GqA4wm4JQ5LW05ll2UrQIpcPtiVYpr2a9TaIuqY0xXGu6UBn4mXtrHxVg1IR/j6X8
 M7FFDfHekq6dFbHtWTJbbS+QRe1JAR4j0/fhwR14DaJjKlFiq0ANUAGEP/jLJDQpVvVT1Yz7iVm
 uYCchsrdLEws2qcvhVl84HRTGhHtPNIffszTClDotyzhdNX/Dn5Y8ukyIz+8Tysf14XsStp10aF
 4n4krZOGOphB+ez1xthDc02LhmVaL6Fwum8qrC44Ebp3WuUn8uptYW9xjlrO8nDwube+3xQ3A46
 Ids58H6lCyC/sbipAIuEkzZ2rz+5NH2ewWHuw5fLjM5mt1Bw3TW3yNfk3YO1yNc1Kyn3Niop84n
 yqlkEbEcLHkTT0PmZeCCPaKlRd2OAmkPjNJFFvbGeYmkibCu2uM+0CsNpckmuLThAP0rHNoeOYo
 7euaWtM0ihHXgXUxAjILkGhVdsS1slwCp4te2zRYbBxvcbfxexXAXBIZ1ej981V2A2Oz56TmBwL
 Ef+DGjFb4WZBjFA==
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Dave Airlie <airlied@redhat.com>

When I moved bo waits into drivers, it was the big hammer in nouveau.

There are cases which don't need a bo wait, like new allocations
and SYSTEM->TT moves and hw copies.

Just wait on the paths that need a wait.

Signed-off-by: Dave Airlie <airlied@redhat.com>
---
 drivers/gpu/drm/nouveau/nouveau_bo.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_bo.c b/drivers/gpu/drm/nouveau/nouveau_bo.c
index 6dcb92575eb4..56af54c15666 100644
--- a/drivers/gpu/drm/nouveau/nouveau_bo.c
+++ b/drivers/gpu/drm/nouveau/nouveau_bo.c
@@ -1162,9 +1162,6 @@ nouveau_bo_move(struct ttm_buffer_object *bo, bool evict,
 
 	drm_gpuvm_bo_gem_evict(obj, evict);
 	nouveau_bo_move_ntfy(bo, new_reg);
-	ret = ttm_bo_wait_ctx(bo, ctx);
-	if (ret)
-		goto out_ntfy;
 
 	if (drm->client.device.info.family < NV_DEVICE_INFO_V0_TESLA) {
 		ret = nouveau_bo_vm_bind(bo, new_reg, &new_tile);
@@ -1187,6 +1184,9 @@ nouveau_bo_move(struct ttm_buffer_object *bo, bool evict,
 
 	if (old_reg->mem_type == TTM_PL_TT &&
 	    new_reg->mem_type == TTM_PL_SYSTEM) {
+		ret = ttm_bo_wait_ctx(bo, ctx);
+		if (ret)
+			goto out;
 		nouveau_ttm_tt_unbind(bo->bdev, bo->ttm);
 		ttm_resource_free(bo, &bo->resource);
 		ttm_bo_assign_mem(bo, new_reg);
@@ -1211,8 +1211,9 @@ nouveau_bo_move(struct ttm_buffer_object *bo, bool evict,
 		ret = -ENODEV;
 
 	if (ret) {
-		/* Fallback to software copy. */
-		ret = ttm_bo_move_memcpy(bo, ctx, new_reg);
+		ret = ttm_bo_wait_ctx(bo, ctx);
+		if (!ret)
+			ret = ttm_bo_move_memcpy(bo, ctx, new_reg);
 	}
 
 out:

---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261209-nouveau-bo-wait-e81fc6dbcb55

Best regards,
-- 
Dave Airlie <airlied@redhat.com>


