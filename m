Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB468606A322
	for <dri-devel@archiver.kernel.org>; Sat,  5 Dec 2026 09:16:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RFuLSQTa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5640410E227;
	Sat,  5 Dec 2026 09:16:23 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A3E0210E227
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 09:16:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 54D73459AD;
 Sat,  5 Dec 2026 09:16:16 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796462176;
 b=IaQt3W+fV6KjRIlJrvFdXG/PRkRkxn071ycoK8xDVE41CLzdyRGbY0/aN4Lu2xTOONNv
 ul9J7P029M0SOQGa0L16Lr0FVBYFWPTAK84PCVvA8Pk0GJ9AarWzaKRDNMjMDdc0MvkLE
 5KudqNCEsYSAsAJqrCMzlX5ZWvauSvdDZPC+gpZMRygVUx0PwJJyBlWrWGRMCl1FH0oqT
 98IyfOCWjEcxIwUjW4Hyn3vsN4VdR9i780fbHfllBWTblrVhr27taPZvDaVejs9X8GkFU
 g7iXYHv2R4lVXQrQV1anaOT0WLeawE/YEeNvlGrYUUkKfSTgHVZ9q9yv6GugDTtyyBg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796462176;
 h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=VcKgOPhA54RuriUENCuz1bETLsX81l16iohNnZUFKMY=;
 b=C42N3xHbr39APNkreew7HdgRiKjIfb488NObtbeY9aTQ07G1peaMvZ797R5rTomCNegu
 /NcyBKDB277F6TZkDNj8E0Jue/Em/gu5uldEcyTy8Ba94yv+IObL6m54mVoW4fsn1M5R1
 SrldLREbPXlN9l0SAN0WyG6sySmFuof22P3wg9gBk1FMGmU1t9dgm2gFRXf1s90e5y4I4
 eWVIfhNdrP+sITPlWR5rxcCpsgx/hedGgyxPsxP/ps8Hx2j1iHZxgYW/KfJLVm9XZq75I
 gWQpPYs6wqkJ9ITU/fdBKuhUsYoLv4V3Etrz0brCmtvA1tm8NyryZMIjM1b2vH3NEqw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 65E2C1F0092B;
 Sat,  5 Dec 2026 09:16:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796462176;
 bh=VcKgOPhA54RuriUENCuz1bETLsX81l16iohNnZUFKMY=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=RFuLSQTap0h96Rb9gNNvMl2ydd/SazC7EcvDjV0S9OYHa9AveUb0yPVVFT5oTKWDW
 475x2JZaHvWmiQv/cbFwvLp+16V30y/bnWqFwT5WTskLedcbxL2v+FGdZGOVKJ9vHd
 EwfUpj9JPKSk0UUbj8wJ9fHTUBrD6Y7ACkbUjlFuUXetnKbw93/7/5HFgC2/eif7Qp
 k91CXAdnHM+Sb7q52IXBl03HKw5oldNJlM2AH+Bk7L1+5Epw4JtF8Iqhkr75QvWTH+
 z2Sv0mx3W0BZ2vRGk0+LAzZ3ZIgwYCFZgo4PPBggdWGdt+J/hdtTWuZevCCHK/f89z
 e7DE8Op3bdNRw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id C04955024E;
 Sat,  5 Dec 2026 09:16:14 +0000 (UTC)
From: Pavee Zheng via B4 Relay <devnull+pavee.zheng.gmail.com@kernel.org>
Subject: [PATCH 0/2] drm/format-helper: Fix partial gray2 bytes
Date: Sat, 05 Dec 2026 17:16:07 +0800
Message-Id: <20261205-patch-drm-format-helper-gray2-v1-0-af4f170ed511@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXO2wqDMAyA4VeRXi9Myyq4Vxm7aGO0GWuVtO6A+
 O6z8/IP4UtWlUiYkrpWqxJ6ceIp7tGcKoXexpGA+72VrnXb6NrAbDN66CXAMEmwGTw9ZxIYxX4
 1tNgidRdnetOp3ZiFBv78/dv96LS4B2EuaNlwNhE4sRF9GZUf6F38c7kROCEcwrb9AE7sGYOtA
 AAA
X-Change-ID: 20261205-patch-drm-format-helper-gray2-6c6ce94b5d59
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 dri-devel@lists.freedesktop.org, 
 Marcus Folkesson <marcus.folkesson@gmail.com>, 
 Javier Martinez Canillas <javierm@redhat.com>, 
 =?utf-8?q?Jos=C3=A9_Exp=C3=B3sito?= <jose.exposito89@gmail.com>, 
 Pavee Zheng <pavee.zheng@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796462173; l=1463;
 i=pavee.zheng@gmail.com; s=20261203; h=from:subject:message-id;
 bh=wuUCSXQo01tdeVkLy2ZjzGYgPUSKF0pbhDk065NqdbQ=;
 b=xaEnFhlz9UkYzqzmH998u1UJh+ToYKXl2vFQb408h0wZjMir8IlkMtAz4AH6gnlwrrbhK2NH7
 RPtGIN1WN6OBCH9lbks+ObyfCd+7nFf/YA6BxzQjEycVIsxMb0q/lBP
X-Developer-Key: i=pavee.zheng@gmail.com; a=ed25519;
 pk=tKWX/JHvHgKJscWsVefc3+t39eSysVDI8/ZkQl1Rlyo=
X-Endpoint-Received: by B4 Relay for pavee.zheng@gmail.com/20261203 with
 auth_id=1729
X-Original-From: Pavee Zheng <pavee.zheng@gmail.com>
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
Reply-To: pavee.zheng@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a scanline ends in a partial byte, the XRGB8888-to-gray2 helper
puts the remaining pixels in the high bits. The ST7571 driver reads
those pixels from the low bits, which can display incorrect gray
levels during a damage update.

This series is based on drm-misc-fixes. Patch 1 fixes the packing bug
and applies cleanly to v6.18. Patch 2 adds KUnit regression tests
depending on patch 1 and can go through drm-misc-next once patch 1 is
available there.

An AI coding assistant identified the issue during a source audit and
helped prepare the fix, regression test, and changelogs.

Verified with kunit.py on arm64 QEMU (GCC 12.2) using
--kunitconfig=drivers/gpu/drm/tests (drm_format_helper_test, including
with CONFIG_KASAN=y): all 83 tests pass with the series, all four new
gray2 cases fail without patch 1, and the modified files (plus
st7571.o) build without W=1 warnings. Not tested on physical ST7571
hardware.

---
Pavee Zheng (2):
      drm/format-helper: Fix gray2 packing for partial bytes
      drm/tests: Add a gray2 partial-byte regression test

 drivers/gpu/drm/drm_format_helper.c            |  3 +-
 drivers/gpu/drm/tests/drm_format_helper_test.c | 78 ++++++++++++++++++++++++++
 2 files changed, 79 insertions(+), 2 deletions(-)
---
base-commit: d6c1a1ed42c251662be6091edf7960210facbfba
change-id: 20261205-patch-drm-format-helper-gray2-6c6ce94b5d59

Best regards,
--  
Pavee Zheng <pavee.zheng@gmail.com>


