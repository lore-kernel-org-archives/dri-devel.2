Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFCD8606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 21:59:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=KPAkEsKe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 62FE7112F29;
	Thu, 10 Dec 2026 21:59:14 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1880610EDE9
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 21:59:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796939947;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=dK544+113dyaDV5QdRU7Sj8bkxOlq6JNJDXAKxReFII=;
 b=KPAkEsKeEXfb7AhCVOjG1fbkzng4zIkW/8G/hspfB275g+m+npCkx6oxmj0KbFDtIhiAog
 UXdNB9hV2y8joGScEX1J3Uty0c8ltsipL5lS9KM3Naadbap4HvzJBLZDcAu6ZRrJQ50foh
 jo8Z6DAWbndBq7SYYcB+sUpkARqxZ4E=
X-MC-Rep: binary re single
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com
 [209.85.219.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-657-3_ju91-yNLWTrZJ9LUMwJw-1; Thu, 10 Dec 2026 21:59:06 +0000
X-MC-Unique: 3_ju91-yNLWTrZJ9LUMwJw-1
X-Mimecast-MFC-AGG-ID: 3_ju91-yNLWTrZJ9LUMwJw_1796939945
Received: by mail-qv1-f69.google.com with SMTP id
 6a1803df08f44-921161ab1a2so35436d6.0
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 13:59:05 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796939945; x=1797544745;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=dK544+113dyaDV5QdRU7Sj8bkxOlq6JNJDXAKxReFII=;
 b=U5Uxmlh+gqjX9pZ3YpjyGiTZvmGaNFvNFAY3QETLwHcyZTp3SG9sjR6kuYLZ791Lhr
 0GoaEuM59AIb1hu38Sn0UAPnTW5uvQvUimFFUgf5yiYpDpnd2hNeeMP031qFw5rVOCNv
 lnmnniQqLViDaeX3EHcl3wW/+TJr78YGK+TbK0qzWAB6QzadlDtU92YLZCJtj4K+nAN6
 MbGi4ac+sDuoFDQEcwfF3QSiliDlMkm67eJmf+yESP3tNkbIpEQ1L538QRUBKY5dM5dR
 AEEYs2lnEw6J22ZlefkeXDiEMPkLO5it6CNhq54VfDb4vesNQ4VugM0ROFya+GITRSnI
 IUtQ==
X-Forwarded-Encrypted: i=1;
 AL+hErH8b2/xrfQ51rPe3pfA9XoIDQn0kK91xJSQv5oa/O7pP7IgzRf1GF6+Td/7leGAwEDWMhg2a8AaDko=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHYB9PODjN2fDbUeEv65PkqzNlvGICW2LjHr3uogQrhFLQi6qdm
 jfQQtlKw9ByegiW9t0TGj7/+u8OlunHHsoTlD0NVe55z+Q4+RJDRmfWwCSWPYZYJEhUSGf7TwPG
 f5r1EOY86K3sCGpjnFZt/XJPWBLvYgfCMVjXI47BdR4cz+yD15mnZTdnJem+j6s08NrlmEQ==
X-Gm-Gg: AZFdTZekFnjc3xzH5Q9vlqWkDmMIw7gczs2W8JGWCZbF1pmAl73oI0pZHuAdtI/yu+D
 60GvJPwy8wZYX1CR7WNH6FMDnSuLwhoHARc+SoOUcSavgfotLhNzLsUOwnp431rT6ZlVNR4as6n
 SVUmZUttLz0YcKc+pG/KWQ9gqGLNyBqGQvUTPNgjgOyyw0v9qqAoqPTjOu4CEkFh+Afm3D8ZiG2
 p9jcmBQqn19hmIH1yZZ7SvsSj3WZaN3NxGbnBKi22mC1lXdNDllbN+4FjAUqMqh5pX6IF4K60t+
 LKed8KGFlQMVBgURBpJVgNwi5UuK7Bmgm2lNc/ixXwGokUz+XHqnWiY/fXwmhkVd3GRb2EBTkMD
 dbOqu4Yq5Uj8v0iI4Q/wRRzgc1ZhmU5JJ/F7MQIKr5+DQMNzp1oRmLZjUMkNgRAn3q2XFYpf5ZT
 k=
X-Received: by 2002:a05:6214:43ca:b0:923:b450:ea53 with SMTP id
 6a1803df08f44-923e79f5ed8mr658486d6.13.1796939945132; 
 Thu, 10 Dec 2026 13:59:05 -0800 (PST)
X-Received: by 2002:a05:6214:43ca:b0:923:b450:ea53 with SMTP id
 6a1803df08f44-923e79f5ed8mr658166d6.13.1796939944619; 
 Thu, 10 Dec 2026 13:59:04 -0800 (PST)
Received: from jkangas-thinkpadp1gen3.rmtuswa.csb ([24.20.139.33])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-923e3f19e72sm4910566d6.43.2026.12.10.13.59.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 13:59:04 -0800 (PST)
From: Jared Kangas <jkangas@redhat.com>
Date: Thu, 10 Dec 2026 13:58:46 -0800
Subject: [PATCH] drm/etnaviv: set the 32-bit coherent DMA mask later
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261210-upstream-etnaviv-dma-mask-v1-1-82eb9e1ad8a7@redhat.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MUQqDMAwA0KuEfBuwnYj0KsOPYFMN0k4aLQPx7
 oO9A7wbTaqKYYAbqzQ1/RQM4DrAZeOyCmnEAOh7PzrfT3QddlbhTHIWbtooZqbMtlPyQ1zcML1
 SdNgBHlWSfv/3e36eH6qE2itrAAAA
X-Change-ID: 20261208-upstream-etnaviv-dma-mask-f24dc1483fd1
To: Lucas Stach <l.stach@pengutronix.de>, 
 Russell King <linux+etnaviv@armlinux.org.uk>, 
 Christian Gmeiner <christian.gmeiner@gmail.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Michael Walle <michael@walle.cc>
Cc: etnaviv@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 Icenowy Zheng <uwu@icenowy.me>, stable@vger.kernel.org, 
 Jared Kangas <jkangas@redhat.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3938; i=jkangas@redhat.com;
 s=20261116; h=from:subject:message-id;
 bh=5GKWTupLC3LLoJcOFVooJLcayFrqrZdvvM1qz/ZYaCA=;
 b=owGbwMvMwCVWuOLFbN+O31GMp9WSGLKlFZbVFqX9YQyw0W34eKW/z+pNj45+z78nB/0zp+1U3
 d6VbtTYUcrCIMbFICumyPJVNnhZr2+1SF/YvlCYOaxMIEMYuDgFYCIztBj+ChtLzJh2e3Ndh2pl
 6JPQiNmLtE52/gxz2LXIYt66LBP+vwz/a4+/naf1VaFq4XIT5sraF3X/BY7mGhbkdKaLuvFUflH
 hAwA=
X-Developer-Key: i=jkangas@redhat.com; a=openpgp;
 fpr=F51D53A68D4D7B148E56BE5571A8E89B4D88FB5A
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 5TtLL7oiolSAKG6gHsLbgfyYpzhmlV1opBsJaAYyJKw_1796939945
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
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
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Icenowy Zheng <uwu@icenowy.me>

The etnaviv driver wants to use 40-bit DMA mask and 32-bit coherent
allocation mask, to be able to access memory up to 40-bit, but still
limit page tables to lower 32-bit.

However, the call to of_dma_configure() next to setting the masks ruined
everything -- of_dma_configure will use the coherent allocation mask to
clip the DMA accessibility mask, leads to a setup with both masks as
32-bit.

In this situation PRIME imports stop to work because of SWIOTLB getting
activated.

Set a 40-bit coherent mask before of_dma_configure() and then the real
32-bit mask after it, to prevent main DMA mask being clipped.

Fixes: f5be833dc86f ("drm/etnaviv: use a 32 bit mask as coherent DMA mask")
Cc: stable@vger.kernel.org
Signed-off-by: Icenowy Zheng <uwu@icenowy.me>
[jkangas: '&pdev->dev' -> 'dev' per 72dc70a062f9, add Fixes, Cc stable]
Signed-off-by: Jared Kangas <jkangas@redhat.com>
---
This was originally sent as an RFC patch by Icenowy Zheng in [1]. I
encountered the same masking issue recently, which manifested as a
compositor segfault caused by swiotlb bounce failures. I saw the failure
in the following environment:

- Toradex Verdin i.MX8MP board (freescale/imx8mp-verdin-nonwifi-ivy.dtb)
- CentOS Stream 10 kernel (forked from v6.12) with v6.19 DRM drivers
- LVDS panel bridged to MIPI-DSI via ti-sn65dsi83
- GPU acceleration via etnaviv
- Mesa v26.3.1 and Mutter v49.8 in userspace

Note that although the v6.19 driver was used, the relevant logic in
etnaviv_drv.c is unchanged in mainline. When running glmark2 with the
above setup, a segfault occurs in Mutter with the following logs from
etnaviv:

        etnaviv-gpu 38000000.gpu: intr 0x00000001
        etnaviv-gpu 38000000.gpu: event 0
        etnaviv etnaviv: swiotlb buffer is full (sz: 4096000 bytes), total 32768 (slots), used 1542 (slots)
        etnaviv etnaviv: swiotlb buffer is full (sz: 4096000 bytes), total 32768 (slots), used 1542 (slots)

The overwritten 32-bit DMA mask causes a swiotlb bounce, which fails due
to the allocation size. (Even if the swiotlb size were increased, the
failure would still occur because 4096000 >> IO_TLB_SHIFT would still be
greater than IO_TLB_SEGSIZE.)

With this patch applied, I no longer see the failure, so I'm dropping
the RFC from the original submission.

[1] https://lore.kernel.org/20250719064624.690606-1-uwu@icenowy.me
---
 drivers/gpu/drm/etnaviv/etnaviv_drv.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/etnaviv/etnaviv_drv.c b/drivers/gpu/drm/etnaviv/etnaviv_drv.c
index ec1352c1b09fa..fea1db0bfde1f 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_drv.c
+++ b/drivers/gpu/drm/etnaviv/etnaviv_drv.c
@@ -656,9 +656,11 @@ static int etnaviv_pdev_probe(struct platform_device *pdev)
 	 * To make things easy, we set the dma_coherent_mask to 32
 	 * bit to make sure we are allocating the command buffers and
 	 * TLBs in the lower 4 GiB address space.
+	 *
+	 * As coherent_mask may mislead of_dma_configure(), set it to
+	 * the same with main dma mask temporarily as a hack.
 	 */
-	if (dma_set_mask(dev, DMA_BIT_MASK(40)) ||
-	    dma_set_coherent_mask(dev, DMA_BIT_MASK(32))) {
+	if (dma_set_mask_and_coherent(dev, DMA_BIT_MASK(40))) {
 		dev_dbg(dev, "No suitable DMA available\n");
 		return -ENODEV;
 	}
@@ -674,6 +676,13 @@ static int etnaviv_pdev_probe(struct platform_device *pdev)
 		of_node_put(first_node);
 	}
 
+	/*
+	 * Now as of_dma_configure() is done, we're now safe to set
+	 * coherent_dma_mask to the real value.
+	 */
+	if (dma_set_coherent_mask(dev, DMA_BIT_MASK(32)))
+		return -ENODEV;
+
 	return component_master_add_with_match(dev, &etnaviv_master_ops, match);
 }
 

---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261208-upstream-etnaviv-dma-mask-f24dc1483fd1

Best regards,
-- 
Jared Kangas <jkangas@redhat.com>

