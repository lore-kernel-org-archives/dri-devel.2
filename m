Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7F68606A32F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 11:25:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WaRqxsR4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 01D6910E95E;
	Sun,  6 Dec 2026 11:25:05 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C742910E95E;
 Sun,  6 Dec 2026 11:24:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B8B4C601BE;
 Sun,  6 Dec 2026 11:24:53 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796556293;
 b=PoUg+TA7iHMFZpedRVGJJbd8fqT7uvhnsigfuvCUuXWmBn6t6JrKehpBTffAayvxGAMa
 Uhj1ZeYuo2H8t8RBYuKN4qgg5iXBrZtf4UqsiyZcGYBNoY7G8AJl1vLBymrq/0nsXymy9
 Zaf04c3F0BnNFcsOevPPDR7ixoYUT9/W7tEumarlao0FBk44ZC8HpBlTZU4HNPa4pqYOG
 eFLP0Wk0jNjjwdSe+xYgqBVkeOfkc36ycBIIxFIBEIXO46BUfnaVz3zP2k9tcBQl4yBNv
 wNKcDVi9CWGPNNoimITKTQjubYjpq6+WoGe/WX+/KBC5eCPlnl4HqKiT9S1gKt3Q5Dg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796556293;
 h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=OodnFJPxgw1GehrfB5xvfCSiQA/Vktz4bDZrqSt8pZY=;
 b=FbxrZ/BZOvTz3kCewvgw1m+opHqOKVy8m7132V1w89Cll42auuKwrqTJto36mSWzLv7X
 6uRarP8hJ8ylZHuqiReoENhKG/Fz9PB0Qk3UM/dybcNjOGBNIEIohu9TLk8cTYiZZN3/c
 dfT2OZWTHN3XN5xJtqZlRxRGVB7qrep0ulmfXoknf8R+MolD748x8Qp9wJhYZYb0xrcZq
 PDkviqqxrNYzpcjLgLBs9nInVEzlPc3XUWCXSU7+8nL9NjRwROmm+nAP7Fq/NJ7eSoiwz
 FcciYck+DXMWLDBW9Adp8ZwUf0zKgbfAwJz2omAuj0dTZnvXNcTVu3SofWNO/cK/5Og==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id DE15B1F0093B;
 Sun,  6 Dec 2026 11:24:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796556293;
 bh=OodnFJPxgw1GehrfB5xvfCSiQA/Vktz4bDZrqSt8pZY=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=WaRqxsR4Q79/OLQHq6k5+y5SWrM6qcykkZiL6t8m5YAn3DWAEoZI90GZbQlhDwl/V
 b9uvkmOy3Z3Phms3r6wqSxmTiPwIiodjuNY5Lnn/TWXulVspi6xQoMiuUuAhyeCspH
 NjlMbsKlDyWL1WIpm7wjPyYxn//R8r/fo37ftZPKxarbTLfF88W17En78K6KrKgq20
 0mZmC+h49pdQkk/DHXsK9hZ5/WLBJ147VH8+9TSL+fi/J13PyXRmveCY5z63EgsNSc
 R5iCvSMcJnYw6dpDnbS+GYU+HwIQu2sHh4IGw0HImgTPnJ7y31VvuF7z0ZFVI85yC8
 w/xt2wEMVEhYQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 3D0D350740;
 Sun,  6 Dec 2026 11:24:52 +0000 (UTC)
From: Jakub Ludera via B4 Relay <devnull+jakub_ludera.tuta.io@kernel.org>
Subject: [PATCH 0/2] drm/nouveau: expose accurate read-only PWM telemetry
 on Pascal
Date: Sun, 06 Dec 2026 01:16:43 +0100
Message-Id: <20261206-fix-gp100-hwmon-pwm-v1-0-62f07d557329@tuta.io>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMywqDMBCF4VeRWXcgmUWQvoq4iOmoU8iFRJuC+
 O6NdvnBOf8BhbNwgWd3QOaPFImhQT86cKsNC6O8moEUGU3K4CxfXJJWCtfqY8BUPZLlqXfOkrY
 G2jNlbrO7Oox/l316s9uuFJznD/biY893AAAA
X-Change-ID: 20261206-fix-gp100-hwmon-pwm-2aeb8cca21a6
To: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Jakub Ludera <jakub_ludera@tuta.io>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796516212; l=1299;
 i=jakub_ludera@tuta.io; s=20261205; h=from:subject:message-id;
 bh=Poimq5MI5PJuPJuwtM27wH/m1g2N3OX623UsX/GMBmA=;
 b=b7pmCioN8Grx6V9NmQKFqjF6Vh0rrXtAtcVwpxPd89icFyYNaWAyFmG7JgGRjgvY9H8XNgOWt
 Z7J4FuyuMl1CUqB0JKWuzs8YxJLlrJ98cS+HLUsX8/lME3u9h2KOoY6
X-Developer-Key: i=jakub_ludera@tuta.io; a=ed25519;
 pk=PUqucmFLe292OYjR65M4jI5TnRJKljObf0+4MHb+N7c=
X-Endpoint-Received: by B4 Relay for jakub_ludera@tuta.io/20261205 with
 auth_id=1760
X-Original-From: Jakub Ludera <jakub_ludera@tuta.io>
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

This two-patch series improves hwmon fan PWM reporting on Pascal GPUs
and aligns sysfs PWM attribute visibility with the hwmon ABI when fan
management is owned by VBIOS/PREOS PMU firmware.

Patch 1 exports the GM107 PWM helpers and wires them into gp100_therm
alongside gt215_therm_fan_sense so Pascal GPUs report their true
hardware PWM duty cycle rather than falling back to the dummy fannil
100% value. Patch 2 updates nouveau_pwm_is_visible() to hide
pwm1_enable (instead of exposing -1) and mark pwm1 read-only when
NVKM_THERM_ATTR_FAN_MODE is unavailable.

Signed-off-by: Jakub Ludera <jakub_ludera@tuta.io>
---
Jakub Ludera (2):
      drm/nouveau/therm/gp100: wire up fan PWM and tachometer callbacks
      drm/nouveau/hwmon: hide pwm1_enable and make pwm1 read-only when fan mode is unavailable

 drivers/gpu/drm/nouveau/nouveau_hwmon.c           | 6 +++++-
 drivers/gpu/drm/nouveau/nvkm/subdev/therm/gm107.c | 8 ++++----
 drivers/gpu/drm/nouveau/nvkm/subdev/therm/gp100.c | 5 +++++
 drivers/gpu/drm/nouveau/nvkm/subdev/therm/priv.h  | 5 +++++
 4 files changed, 19 insertions(+), 5 deletions(-)
---
base-commit: b5a1ab58fb6535064d79c26f3d53936e88769339
change-id: 20261206-fix-gp100-hwmon-pwm-2aeb8cca21a6

Best regards,
--  
Jakub Ludera <jakub_ludera@tuta.io>


