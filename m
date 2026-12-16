Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B068606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 08:05:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OWkswwkT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D2ACC112D81;
	Thu, 17 Dec 2026 08:05:09 +0000 (UTC)
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com
 [209.85.128.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DEEAE112AE4
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 16:45:21 +0000 (UTC)
Received: by mail-wm1-f53.google.com with SMTP id
 5b1f17b1804b1-4bc1bb3e785so11477235e9.1
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 08:45:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797439520; x=1798044320; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=xE/19nH53PfCHtt/ySSa9KBpr0cRQHgJAbmzntojZz0=;
 b=OWkswwkTGB198/a2w+QpdRUF9yUmeUqTMcrJLq+V6dkyvRNSuK9DSbgux8YUhi/Ik/
 3DVTDA+sCvWZgKjRi4nHI9API2wYUUlYSq4bF0/MSNoFKTfdQ+E9ZR+P5p9o20LDC585
 nEkNwEWpWCc91qslPTQ3TEOXx8bn4yme19TeXyFtVnGhBQz4EEaaS9njGNkFsu2hkrVa
 PT2Lx8b36Tg9eqKKXQ5T+FxJv6+snKQ/xAquX4CVTU0ieP9OtErySQOPpejb2tuB3GMt
 jsG7mqNV79X3H8FZZote3k3B2SPlbaODxjlOpofYmPtkGZ3JfAJCqZ1rptmI524PkS8P
 8fZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797439520; x=1798044320;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=xE/19nH53PfCHtt/ySSa9KBpr0cRQHgJAbmzntojZz0=;
 b=SlPUVZJg/C9ZQm/z3tEPu42VskRBo5rPeui6/JHgn2PrWXcyvvWxF9WZWkb7A4Mk/Y
 5VF5cyIh0MslwsfRWrcNFBlGQYjuEaWUC47wYUy4GrWn4+9hRWG6wsKOZWfHdUUZvSgG
 VT1dvjVtPZ4RZumabF4A305hHlUT1O2qmLxvP3NpjH9iQ0lN2PZ17Vwhf/w28mcJSW6P
 f64Pav6W4J2NLYsc9aE6nRqfQpXvH8tV0L4xaOB51GQdRMHQWpqvn6L64oG+JDZGrtRW
 BUGCF+Udkta/cNfpswc6/hT68dBJRF5PngpMO0i0jjRKvEIAW6HsdnI/jiY5piUERa9F
 G7rA==
X-Forwarded-Encrypted: i=1;
 AL+hErEKhtvkmbumlbtJArJDcktTz5zNUHe4QlXUdi+1JVjjazwalVYJL5/mgjOHrehkn7ju1ghMJ3egjqw=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFlgyie8/mhUD5ouBgRlUK6SgTXUq7sAkPv8iguceXoIDk8r0d/
 kzIJHs7zk35kl8HQiFQDCzKzzE6hb0Ef8SkiO9Mbo2Zfq4re5mykBGpT
X-Gm-Gg: AZFdTZdLdFfZa3Epr8Q1wVMpGBATrfyXI4+FySxZeoN8ySHU8lSliTYMN6tWDIDdvok
 cQ2PeEYeiadRbXjI6EF4NkttzzA3dXMQudp5ppa5hzoIGb/SibxscRlHbrvaX1Lk/veDf9dVlXN
 Pxil9BXsV/oOlmdE3ztZXgq0E3Z7/EJvBJ3p1/7cmi71e4q80efRYUkEkSW3VuWFsoPKgdPCDuj
 uIpgHF5y+FTo/cVdNr3pOJ0giu43OpV0dkbsI2cu7moBBn8LRVkLkFxR+x96pEoX6PEmWmtNINn
 13dWJOd54aw8+aUkUfouWTw2uKhwuO5y6hZqHZX3KLkKJ3YfAfEnmYXOGN9asYWqzmvVH8ylyG+
 dES2y5QMlPyQrw0R6pUryf7ue0qOeO/VEpuBTseibHP1Qm7QtYz/FGmYl/JXhhlPnqQiuqLw4wk
 SKCM54RRLNK+7D1bYflR78yMf0QmgDJpEBoyyg+6ymmYs9ha+SQM6vGFXiMHvLGiRUvSZc6c3dI
 ZwA5clrwGlFQCg4dwPxjlREVWo50bJCTuI9gnMOlgYOA/Lr3W65JZSkAXMpKOU1B8wJTlxhAjpK
 YhLbotlc3c+LDgChnHN3LIKJzxZuTf/NKhyG2dIbjBb703k6QMbEHEnvNxm0owYPFvaoUIKCT4Q
 wJ8MbMrg=
X-Received: by 2002:a05:600c:3490:b0:4bb:7347:d5df with SMTP id
 5b1f17b1804b1-4bd92d3d61fmr61339515e9.13.1797439520138; 
 Wed, 16 Dec 2026 08:45:20 -0800 (PST)
Received: from fedora ([193.165.157.230]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5be5d4cdsm6612518f8f.31.2026.12.16.08.45.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 08:45:19 -0800 (PST)
From: =?UTF-8?q?Pavel=20Ondra=C4=8Dka?= <pavel.ondracka@gmail.com>
To: amd-gfx@lists.freedesktop.org
Cc: alexander.deucher@amd.com, christian.koenig@amd.com, daniel@0x0f.com,
 dri-devel@lists.freedesktop.org, airlied@gmail.com, simona@ffwll.ch
Subject: [PATCH] drm/radeon: Unregister the DRM device on PCI remove
Date: Wed, 16 Dec 2026 17:44:42 +0100
Message-ID: <20261216164442.1778955-1-pavel.ondracka@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Thu, 17 Dec 2026 08:04:22 +0000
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
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Removing drm_put_dev also dropped the call to drm_dev_unregister.
This skips radeon_driver_unload_kms on unbind or module unload and
can trigger a warning in irq_domain_remove.

Call drm_dev_unregister on PCI remove and leave the final
drm_dev_put to devres.

Fixes: 745bae76acdd ("drm/radeon: Remove calls to drm_put_dev()")
Closes: https://gitlab.freedesktop.org/drm/amd/-/work_items/4897
Link: https://gitlab.freedesktop.org/mesa/mesa/-/jobs/119135816
Cc: stable@vger.kernel.org
Signed-off-by: Pavel Ondračka <pavel.ondracka@gmail.com>
---
 drivers/gpu/drm/radeon/radeon_drv.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/gpu/drm/radeon/radeon_drv.c b/drivers/gpu/drm/radeon/radeon_drv.c
index 53d06053dec8..350ef7518b84 100644
--- a/drivers/gpu/drm/radeon/radeon_drv.c
+++ b/drivers/gpu/drm/radeon/radeon_drv.c
@@ -367,6 +367,13 @@ static int radeon_pci_probe(struct pci_dev *pdev,
 	return ret;
 }
 
+static void radeon_pci_remove(struct pci_dev *pdev)
+{
+	struct drm_device *dev = pci_get_drvdata(pdev);
+
+	drm_dev_unregister(dev);
+}
+
 static void
 radeon_pci_shutdown(struct pci_dev *pdev)
 {
@@ -620,6 +627,7 @@ static struct pci_driver radeon_kms_pci_driver = {
 	.name = DRIVER_NAME,
 	.id_table = pciidlist,
 	.probe = radeon_pci_probe,
+	.remove = radeon_pci_remove,
 	.shutdown = radeon_pci_shutdown,
 	.driver.pm = &radeon_pm_ops,
 };
-- 
2.56.1

