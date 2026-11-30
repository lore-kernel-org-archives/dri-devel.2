Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96AF7606A320
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 22:56:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fQre0uNH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E46E910F526;
	Mon, 30 Nov 2026 22:56:30 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4E0D110F529
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 22:56:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 24B8362340;
 Mon, 30 Nov 2026 22:56:24 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796079383;
 b=kmcv2+52Kj5e3AMm1dfjYMjFYu0yH51B4POR2oZd6Ai1I5Qr2TnRG0YNxVFCyKt1cRtT
 FqAJVr9m2lO7o6ylPuxMzdLN3YfyGuogk9HIbfoV7XHMrtwVZLjshBMLDJTtYErF06gAQ
 ct+DN767T34exurqq+XRUY+LizCODZSHJhzp6x5zqEj7940JDgMTGiYYh3v4xD1lzqMkv
 Pwu6C03aWJVsd1wyd0osjvVQSC5kAYREYPkGZckr8rtbKmjZ7pTiEFg8/eKDg8Cgl0wE4
 4XsHg1zMGldQMNarm6YfoGsZ0fdafMuLn4W5rA8xaUgDKE3m/m2xK9kxVVwPLpx1WLQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796079383;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=dVf4x5H1ZZUICrgxBjmsIYnuN5oS5OK9dKciGRPtbmI=;
 b=FuBH9G/7cM16KqMZ1eqIrrsUQcgKrnKi8CAlbZQi90L/DTQFggzgHXIzz5vrfdy6Toq0
 wUoRhz7UZwUtYxDz7TQ8jsxz3k3GGj8LPoNf+Ks0FMRnBJX7BgCzRQO+UjRq6aSzeT2fR
 XHGQFhBvObWPZe5qMyPne+7Ba7ZLlVeqy7esY2HBWDF0rCDJL6UF7tDYiaqauYUEQ/k6X
 nZM4xdQymn2XLH/4JMSeC2nVkysSOJ2NSnpjcuebVjtyyhCAaNMAgPif7yqFf5i0dLedE
 HAMZZPzkOdcDl+Va2k3ySyE3eUc6d2Ry9fTN4boa7No3/wuXNPsh4piV0RhNCOF0Izg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 923641F0092A;
 Mon, 30 Nov 2026 22:56:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796079383;
 bh=dVf4x5H1ZZUICrgxBjmsIYnuN5oS5OK9dKciGRPtbmI=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=fQre0uNH5C2i78qV185/z0PplciqK7s2ulk41tVCaahImIlL05n4yuI+FI5GHzkE4
 GBJ8ntvxzCnSCGZviQ42D9UyUvUnsjoi/gY5b9PHzSEYdBm7PmaEOI3Vmmy0ERPKVj
 BI0gDrdD1JlcjNtuXDVFNRCujH5nn7YB5DqI1+lQJ5Q2AufMqsbQrVB+hSwKA8r3Eq
 qjaDEsZbL6EJmTZfrf85cnwObicII2W/RXyeRQ3Y6BlovixjS54WFuZ0FD88+0jH0f
 QeauFPCIJC+eVkMsuCVxV9X6sEttmPCECwycyD4fiE5ZKBrzepNHoS5LElCGRIYub/
 CHhiOXmdUuwKw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 1EE844EAAB;
 Mon, 30 Nov 2026 22:56:17 +0000 (UTC)
From: Arina Kharlamova via B4 Relay
 <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 02:56:08 +0400
Subject: [PATCH] drm/loongson: Do not add a devres action on every resume
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261201-s2p-d60-v1-1-d88cf22132ab@mbzuai.ac.ae>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ5AMBCF4avIrDUxjSiuIha0g7FAOoikcXfF8
 kv+9wIIeSaBOgng6WThdYnANAE7dctIil006EwXiLpSojflikyVxlDucKiMI4j15mng63tq2t9
 y9DPZ/Z3DfT/em3G/awAAAA==
X-Change-ID: 20261129-s2p-d60-877e4d1f97de
To: Jianmin Lv <lvjianmin@loongson.cn>, Qianhai Wu <wuqianhai@loongson.cn>, 
 Huacai Chen <chenhuacai@kernel.org>, Mingcong Bai <jeffbai@aosc.io>, 
 Xi Ruoyao <xry111@xry111.site>, Icenowy Zheng <zhengxingda@iscas.ac.cn>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Philipp Stanner <pstanner@redhat.com>, Bjorn Helgaas <bhelgaas@google.com>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>
Cc: dri-devel@lists.freedesktop.org, stable@vger.kernel.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796079376; l=1940;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=N6fdFH5MtviZ1jpKnWWJc/9BP926UOEfDEYhxOUPtXo=;
 b=vkC+kK0Y6gEIid1tnbzc75zYbXVjgcpbpLpfOruIUNBX6EpMvVkKahSr2c7TPg70f5gVX6Jes
 WirxetRszoZCv+P+Ox5isjx6VIJ29I+0D1LvtXUILjQvRojcnhGqvTc
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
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
Reply-To: arina.kharlamova@mbzuai.ac.ae
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

lsdc_pm_suspend() disables the PCI device with pci_disable_device() and
lsdc_pm_resume() enables it again with pcim_enable_device(). Since
commit f748a07a0b64 ("PCI: Remove legacy pcim_release()") the managed
variant registers a new pcim_disable_device() devres action on each
call, so every suspend and resume cycle leaves one more action on the
device. When the driver is unbound, all of them run: the first one
drops the enable count to zero, the next one triggers the "disabling
already-disabled device" warning, and each further one makes the count
more negative.

The device is already managed from lsdc_pci_probe(). Use the plain
pci_enable_device() in the resume path so that it only balances the
pci_disable_device() done at suspend. lsdc_pm_resume() is also the
.restore callback, and .poweroff does not disable the device, so only
enable it when it is disabled.

Fixes: f748a07a0b64 ("PCI: Remove legacy pcim_release()")
Cc: stable@vger.kernel.org
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
Found by checks derived from the spec2patch kernel API specifications,
with the help of an AI coding assistant (Claude); I reviewed the
analysis and the fix.
---
 drivers/gpu/drm/loongson/lsdc_drv.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/loongson/lsdc_drv.c b/drivers/gpu/drm/loongson/lsdc_drv.c
index 5a13df31eb90..e5b7b34d739e 100644
--- a/drivers/gpu/drm/loongson/lsdc_drv.c
+++ b/drivers/gpu/drm/loongson/lsdc_drv.c
@@ -428,7 +428,7 @@ static int lsdc_pm_resume(struct device *dev)
 
 	pci_restore_state(pdev);
 
-	if (pcim_enable_device(pdev))
+	if (!pci_is_enabled(pdev) && pci_enable_device(pdev))
 		return -EIO;
 
 	return lsdc_pm_thaw(dev);

---
base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
change-id: 20261129-s2p-d60-877e4d1f97de

Best regards,
--  
Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>


