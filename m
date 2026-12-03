Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99303606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 04:21:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z+h7zK3l
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0DEB110E400;
	Thu,  3 Dec 2026 04:21:36 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3BE7510E0E4;
 Thu,  3 Dec 2026 04:21:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E9158450A4;
 Thu,  3 Dec 2026 04:21:29 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796271689;
 b=VzyphKWN9UwzXUzmnSkdWHfLM0EglBDt3Jljx5m8TXTUKs9IWQVgfRccvH30I+WAjZuM
 BoP34VKNz0Zs7sIDWj06fMLfsucO3VSa1swU1JUf6QmywUDQch46/2FD9wjbOqtlSVpxF
 zG2WQJa3lgMqoxkIBuWPOgN+L/1WNkwzckhJ98en+2BA1KsUBAe0QJpME58eYZ5lkZxoS
 lNKN3FUnqyGzuv9zuKjdMKTPGVAD020hgTZFb71Rmv1F15WmKMUtJUhItg/0iVr40hWQm
 6ZPdnph1dCQLOna8eoD6Dj1QS4XM9ZMiPRuw/ErIMgd0WDbMz+kfyDo73ZNpP83KuEg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796271689;
 h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=uMDaav3dnaOALem6MnBbjAZFZDnv7tQEJTD5wLw3Zhc=;
 b=V6mZ4UoWV53upu48H+REQ0jg9QN9o5v3QMqPiPSJvL0mMId/Jfgm+SS13OGtNsnLYfHX
 NEvPrWAdEzGHGb7mlHFAzqoxTpGo8b93Ll1IVJ88DNOjqxJuM9x9UnlzG9GuSDvXYhvl0
 fZGfC9t9vJ2F6vRyyu9gjwJlroLiYPivFX0pS9GIQABVTdbVbGIVm5sErM34wwqnqzQ4Z
 MVDWD2eq4kIUtH9JLxIevzM/OTLaUcGZoSbjMA5BHA5UpveM6pwV59t9kBjDzaDNA7dYY
 ucLbiOtOvT7Tngfr+1kHQE7AhgyTLX49Nn0ECGWp034MCrWqEPKdJjlBKzDB7itM6xw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 3C3D31F00893;
 Thu,  3 Dec 2026 04:21:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796271689;
 bh=uMDaav3dnaOALem6MnBbjAZFZDnv7tQEJTD5wLw3Zhc=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=Z+h7zK3lnphpJqo5Y/TyPg+u7wKUDirWczcUe7xB2beXyAkSD4qOz/PfqkujesKJ3
 lYTESCwPz/X5+NSLBYZp0TbgXCEjKV6s2F8P5QQ6mMykf8phdFGJphWZiU2Q7SCQ6E
 GC6KdlWjbXc20jnOPdsboT2ViPID4w9xE0I5W4ZHXySnEV6goPFKlg7eXKcGSBqxMj
 VcYJgz2IHfRalHn2MqLx9UWlr8rKdqQjwt83SXVQu2yX+ZUYJ29KHyYtY9xrFsB+Kp
 HBMCI04tGuYHFlVtiLV7YQJB96EdpeguMPL2jC+wdJl35ccC3sCdFbM8QzAbsR9huy
 zQJlGK3w458zg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 8C8004F7B5;
 Thu,  3 Dec 2026 04:21:28 +0000 (UTC)
From: Dave Airlie via B4 Relay <devnull+airlied.redhat.com@kernel.org>
Subject: [PATCH v4 0/2] nova/nouveau: add configs/module options to control
 binding behaviour
Date: Thu, 03 Dec 2026 14:21:10 +1000
Message-Id: <20261203-nova-nouveau-gsp-v4-0-eb3e5e111968@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33NwQ7CIAyA4VcxnMXQrnPMk+9hPCBUx8FhwBHNs
 neX7aTReGnyN+nXUSSOnpPYrUYROfvkQ1+C1ithO9NfWHpXWqDCLQC0sg/ZlDFkNoO8pJsEdda
 NRmo1kyhnt8hn/1jIw7F059M9xOfyIcO8/YNlkEqSdYwnSwAV7iO7ztw3NlzFrGV8E7D6IWARa
 tYWG2N0XddfQvUu0A+hKgIDkaKmdey2H8I0TS+9XPidNQEAAA==
X-Change-ID: 20261119-nova-nouveau-gsp-10f8782498e4
To: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 nova-gpu@lists.linux.dev, Dave Airlie <airlied@redhat.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2006; i=airlied@redhat.com;
 h=from:subject:message-id;
 bh=MZkvzd5iXf9ug/YIl7dnOhRpEvCWTPVy8CHuyLdGDEk=;
 b=kA0DAAoBDHTzWXnEhr4ByyZiAGsQ7jyjqOVD5MbY9TtWleewx1/gSt60WzWwLzxaTxIQwopLR
 YkCMwQAAQoAHRYhBBCm2R2hsFvSn23rrAx081l5xIa+BQJrEO48AAoJEAx081l5xIa+GKYP/03f
 3TIYXiRq7HkmB5+VxtIatjQpNfDPhm6crrhgB7qVkI7Vh9auWVNX7MDnFj2O56kMcp5H8ZkDpNI
 hPL/vhLIbFIGu7qtJEkyOi7FRg68f5aL91pz6G3MXgKX4v/CfPM1tUL+t1/poIqyk4WINhhWsFT
 8ONDQZOrF2FU1hgm6V0p0MAbTp4K+8f53/pH2IPAHYjWPxpIAi8cRY0YNOSAYcuna3rjiExhsW6
 WeoMEhuENKud7hazb7NAhPhzw8e4Th1c+FZWd8ygXOl9DEgssR9BldHQEQRqTns09jNeee3E08p
 DwKfaButwTJBdi7jpW/OTsfPFA3+wS5+W25I9ShCqYg99WQC5Eyp9wrX0vOlncpMyE/HFIlz6wB
 vpCmIueS+BYFBXHJKJsHWA38U1mQc6Jbb5T1gcxL/C4Q16gHUmTLyPectAk2IxEieyU4G5oLNEn
 a+Zpy13QBMvpsFJNVwnwXTkWwA55+d3jkrDoJSAnMHCA05rlXbO4ohdcuOhVwxu1bbEtSGr2bhS
 w4Yr6fVkdYkTwexghyMZ4EjqP3WjV0NEuGcbgyBWqif8WGL+N2YuOJFTFPLkUSLkiObOS3AYnBd
 ObXcts3hCbOJnJ91872vr9HYdVS3szpjvwRjHMz0GU0K0emlH9ZA8a/HIxUk1GeXUmtzajYxL+d
 zCAjf
X-Developer-Key: i=airlied@redhat.com; a=openpgp;
 fpr=10A6D91DA1B05BD29F6DEBAC0C74F35979C486BE
X-Endpoint-Received: by B4 Relay for airlied@redhat.com/default with
 auth_id=1321
X-Original-From: Dave Airlie <airlied@redhat.com>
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

We want to be able to build both nova and nouveau and maintain the
status quo for now of nouveau binding to all GSP enabled GPUs.

In the future we may suggest switching the default to nova, but
for now the default is to let users use command line options for testing
and developers building their own kernel can set the kconfig.

This version isn't exactly what Danilo asked for, but I think it does
the same thing, a single option that is NOVA only, and nouveau still respects
it.

Signed-off-by: Dave Airlie <airlied@redhat.com>
---
Changes in v4:
- use a single Kconfig option (Danilo)
- Link to v3: https://lore.kernel.org/r/20261124-nova-nouveau-gsp-v3-0-e1440479ded6@redhat.com

Changes in v3:
- back to single nouveau patch
  - fixes ctor teardown path (Danilo)
  - fixes passing bind_gsp flag (John)
- nova
  - move to using a function (Danilo)
- Link to v2: https://lore.kernel.org/r/20261123-nova-nouveau-gsp-v2-0-5e8c27aa8555@redhat.com

Changes in v2:
- nouveau dtor path is broken, so fix that before adding the new code. (Sashiko)
- Link to v1: https://lore.kernel.org/r/20261119-nova-nouveau-gsp-v1-0-4cde2bc41132@redhat.com

---
Dave Airlie (2):
      drm/nouveau: leave GSP-capable GPUs to nova-core when requested
      nova-core: only bind to GPUs when explicitly requested

 drivers/gpu/drm/nouveau/include/nvkm/core/pci.h   |  6 +-
 drivers/gpu/drm/nouveau/nouveau_drm.c             | 10 +++-
 drivers/gpu/drm/nouveau/nvkm/engine/device/base.c | 67 ++++++++++++++++++-----
 drivers/gpu/drm/nouveau/nvkm/engine/device/pci.c  | 11 +++-
 drivers/gpu/nova-core/Kconfig                     | 21 +++++++
 drivers/gpu/nova-core/driver.rs                   |  4 ++
 drivers/gpu/nova-core/nova_core.rs                | 24 ++++++++
 7 files changed, 124 insertions(+), 19 deletions(-)
---
base-commit: bf3cac4a67a95ccd99763cf6e367fcbff93e0142
change-id: 20261119-nova-nouveau-gsp-10f8782498e4

Best regards,
-- 
Dave Airlie <airlied@redhat.com>


