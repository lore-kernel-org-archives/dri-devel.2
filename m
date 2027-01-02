Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31EAA606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 17:40:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XoxKlnmI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7EC8A10EED6;
	Sat,  2 Jan 2027 17:40:46 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ABA4910EED6;
 Sat,  2 Jan 2027 17:40:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A1CB760AB4;
 Sat,  2 Jan 2027 17:40:38 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798911638;
 b=L86pSFLNJepckO86pEjjKps+KNbtrYsD9Ha1Zle9uSkyHa2B5FiX6YdiPgORmI1kLaWU
 Dv5wrCDimjnLbyEO58AOA07ahvRg3GiF1ZtXO2fAGxULVKeFJon01vYbM2piw7siEAWfc
 FAuDdhgYNnak93r+qFk1lxt9oHTfVKGKIMh5GwTI1BAO4biGuDPcuiczNFfrjbbHaDrQS
 D+zbaWC3sQ/KuI6sjfRuWpEd1Vg+KFr0+3UHwPgenTo4xEJlfS0BLlVLGKoYcL1prgE+K
 2yTkdxiP5s5BSt+STRYGFN/jnUO+h4rLnjpGZXijoqvuIvhLgGWRfs/LHkwBay0Q0vg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798911638;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=ukeuRF0nbiuEiTzh61mL4WTKDW6lbtkI6krGWhuaWRA=;
 b=I250pRtuMhV9OXKBhujbjTC4yxzX9657hKPeugHXCGbbKmZEr2NofQroOkoCnXypHwWW
 rjC9PQ9uDRTHiQZIbP6G7OCYitSu2F0s3KU0xBoUxP5Z4IdreUwdRXA1tYeJY0mQOOuod
 JZJRIt5KoSafNrvuJXoS7pveVk4ahHc2OEUhqQ7d64qzEK7hw3QBOFgp+yQknBewGNpEk
 EGfmXEvJAwh3gqxSPcNGnTkC2bc5N0m7F8SjAfUf0eK3cZ6JHAEVjDovc5qPoDJ6EyTpe
 zqf5wB9rCAJ83SDDTKAJpl2tQdCygZ9SPA2T3a4MFBGJ68GJPniFdHzFZ5qY9XUVGZA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id D81C61F000C4;
 Sat,  2 Jan 2027 17:40:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798911638;
 bh=ukeuRF0nbiuEiTzh61mL4WTKDW6lbtkI6krGWhuaWRA=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=XoxKlnmIDb2GWAJLoCCDFxfrJwc1SY4rbEiWYdra0hDF0Q3f5vkTroUnPHp2MpYwP
 smqHbO4h77xLj/BKyBI9UqhzPqdseact0EN5lb/MdaI+JP+usiZLcK6XTvaqXV1nMG
 tKFTC0g/cZbPMZTNNeP44Z8/UGEE6I22draIOIf3+v6TCpCqhgqLF6oLSuH9idTyV6
 fjPfDkPQamr/baiO/bc8c3cemJCg7LeFpeNTOD42vfQjndyW5tc8G3r5+mBq8RJpHR
 khKmNttRdVsNTptoYdGpMLwkER98U5uuCZ8/DZvojQzZlN+zLqwJ4fNwbkgUkbtehb
 phwmmRrzDe31A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 0FC9C59689;
 Sat,  2 Jan 2027 17:40:37 +0000 (UTC)
From: Matt Cabrices via B4 Relay <devnull+mattcabrices.gmail.com@kernel.org>
Date: Sat, 02 Jan 2027 12:39:25 -0500
Subject: [PATCH] drm/imagination: Free MMU context if L2 page table init fails
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20270102-imagination-mmu-context-leak-v1-1-3d04f4d24d29@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBBA0auQWTNJOxJBr0Jc1HHEQVtIWwwJ4
 e5WXb7k52+QJKokOFcbRHlr0ikU2LoCfrgwCOqtGMhQa6whVO8GDS6XDr1fkKeQZc34EvdEe+K
 uoQMf24agLOYod11/+/7yd1quo3D+PmHfP09qKVKAAAAA
X-Change-ID: 20270102-imagination-mmu-context-leak-19c8423c6742
To: Alessio Belle <alessio.belle@imgtec.com>, 
 Luigi Santivetti <luigi.santivetti@imgtec.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: imagination@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 Matt Cabrices <mattcabrices@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798911636; l=1493;
 i=mattcabrices@gmail.com; s=20261227; h=from:subject:message-id;
 bh=jhV7j/mx0N7lF3dAbnQfYLZJ5AIbWP6bv+PTXpvM8Nc=;
 b=lw6ck4Csk4yay5N7kyBP+MV0BPqG7nbrBBe779grmRFdZwK7uhRUFdMHr4BY417TGDYaE5qKb
 bU/QPNqb9MtBr+a1KX2N54BoDd+3oOW/VPGQ2A+wlHnpiqMjeyg0Epo
X-Developer-Key: i=mattcabrices@gmail.com; a=ed25519;
 pk=O3EYwFJ6RGuQV3rCuhEBLpdFyMKFDsZy/HLXUaj1LU8=
X-Endpoint-Received: by B4 Relay for mattcabrices@gmail.com/20261227 with
 auth_id=2005
X-Original-From: Matt Cabrices <mattcabrices@gmail.com>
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
Reply-To: mattcabrices@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Matt Cabrices <mattcabrices@gmail.com>

In pvr_mmu_context_create(), if pvr_page_table_l2_init() fails, the
function returns ERR_PTR(err) without freeing the newly allocated
struct pvr_mmu_context.

Free ctx on the error path, matching pvr_page_table_l1_alloc() and
pvr_page_table_l0_alloc().

Found by code review with AI tools. Reproduced with a KUnit test under
QEMU that makes the DMA mapping fail: 1000 failed calls lose 16 MiB
without this change and nothing measurable with it. Not tested on real
hardware.

Fixes: ff5f643de0bf ("drm/imagination: Add GEM and VM related code")
Assisted-by: Gemini:gemini-4-neon
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Matt Cabrices <mattcabrices@gmail.com>
---
 drivers/gpu/drm/imagination/pvr_mmu.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/imagination/pvr_mmu.c b/drivers/gpu/drm/imagination/pvr_mmu.c
index 67e73d7d5..347b0f62f 100644
--- a/drivers/gpu/drm/imagination/pvr_mmu.c
+++ b/drivers/gpu/drm/imagination/pvr_mmu.c
@@ -1836,8 +1836,10 @@ struct pvr_mmu_context *pvr_mmu_context_create(struct pvr_device *pvr_dev)
 		return ERR_PTR(-ENOMEM);
 
 	err = pvr_page_table_l2_init(&ctx->page_table_l2, pvr_dev);
-	if (err)
+	if (err) {
+		kfree(ctx);
 		return ERR_PTR(err);
+	}
 
 	ctx->pvr_dev = pvr_dev;
 

---
base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
change-id: 20270102-imagination-mmu-context-leak-19c8423c6742

Best regards,
--  
Matt Cabrices <mattcabrices@gmail.com>


