Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 002B9606A33B
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 08:45:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=kmn.io header.i=@kmn.io header.a=rsa-sha256 header.s=purelymail3 header.b=JfLtf7nA;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=Fr5silqQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BCC2410F085;
	Wed, 23 Dec 2026 08:45:34 +0000 (UTC)
X-Greylist: delayed 683 seconds by postgrey-1.36 at gabe;
 Tue, 22 Dec 2026 21:31:55 UTC
Received: from sendmail-10.purelymail.com (sendmail-10.purelymail.com
 [167.104.49.38])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0B1F410F846
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 21:31:54 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=JfLtf7nAXWi3mWn/JiQ0GtTvGjG2CfMDuvGUmS7ywDJoFjwl3A+/Bbs4oHsu0fxxP8T4AtCRYeJUxjD/+i07LvEF9OY7dAxevsE2IRDmBjS5dUXU0jLRmWYwR99Cex6c4EZx4xqSC90ARv3LDXHbfZhztgmoIhrp9e+22G85xWRBKleaBuqatqYN6WAeSrfaiM/eRQG7NOCP5cY8vpwi4w594wc9m04DOx/9FzFQAkVGHQovewYDMdlUW3JDYpCDZUII+erL+8JDN9tUdF/IVQfdexjkk4bWspHBTT8/ve9crM8wcxSbL8NZss8a56uUA5kHBLqqwh8r/WccbNiQ9A==;
 s=purelymail3; d=kmn.io; v=1; bh=hV2QJHM63/A1LecjuAek+Lw3lf9B46vdjzf1ITZFFIY=;
 h=Received:From:To:Subject:Date:Message-ID; 
DKIM-Signature: a=rsa-sha256;
 b=Fr5silqQYBDNsSNFQsSwpkVQ1hCvPuAxoT6Olv+x29K74pl5HXDNZQRXaDf42hdpBccjeBpC/3j1PzBwvNnqW2LDdKm/nLMapx7Mte5AImO6xMv9PPJnyv5lvkA4uWd4m0EUSejvjyIZfX8MNAVO72Vhu04BR+c4e5JzLjNG6vecg+JFyIXZZif1LP2KeRvIosM7GnmmSxakpzaHBJejmf2lcHKAvgVVE/tfyf5ay5/7b+i/mEt3P+GK0VVCY5LqB28/dy7bOxPEV69suQ/T6Hg+bvONtoaSbnShbva7LLje+UpO4FCEvMwAzNHBiCNeObOI6qLNQuMdMR+AecpZ4A==;
 s=purelymail3; d=purelymail.com; v=1;
 bh=hV2QJHM63/A1LecjuAek+Lw3lf9B46vdjzf1ITZFFIY=;
 h=Feedback-ID:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 79623:10953:null:purelymail
X-Pm-Original-To: dri-devel@lists.freedesktop.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -598162944; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Tue, 22 Dec 2026 21:20:37 +0000 (UTC)
From: Alexander Kamanin <alex@kmn.io>
To: Patrik Jakobsson <patrik.r.jakobsson@gmail.com>,
 dri-devel@lists.freedesktop.org
Cc: maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch, Dan Carpenter <error27@gmail.com>,
 linux-kernel@vger.kernel.org
Subject: [PATCH 5/6] drm/gma500: unmap the aux VDC registers only once
Date: Wed, 23 Dec 2026 06:20:17 +0900
Message-ID: <20261222212018.3011767-6-alex@kmn.io>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222212018.3011767-1-alex@kmn.io>
References: <20261222212018.3011767-1-alex@kmn.io>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by Purelymail
Content-Type: text/plain; charset=UTF-8
X-Mailman-Approved-At: Wed, 23 Dec 2026 08:44:22 +0000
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Oak Trail without an aux VDC PCI device, psb_driver_load() points
aux_reg at the primary vdc_reg mapping. psb_driver_unload() then
unmaps that mapping twice, once as vdc_reg and once as aux_reg, and
x86 warns "iounmap: bad address" at every unload (seen on a Fujitsu
STYLISTIC Q550).

Unmap aux_reg only when it is a mapping of its own.

Fixes: 2657929d4e7c ("drm/gma500: Add support for aux pci vdc device")
Signed-off-by: Alexander Kamanin <alex@kmn.io>
---

Notes:
    No stable tag: the second iounmap() finds no mapping, warns and returns=
.

 drivers/gpu/drm/gma500/psb_drv.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/gma500/psb_drv.c b/drivers/gpu/drm/gma500/psb_=
drv.c
index d17cb5b4a4bf..c9093a45c2c7 100644
--- a/drivers/gpu/drm/gma500/psb_drv.c
+++ b/drivers/gpu/drm/gma500/psb_drv.c
@@ -210,7 +210,9 @@ static void psb_driver_unload(struct drm_device *dev)
 =09=09dev_priv->sgx_reg =3D NULL;
 =09}
 =09if (dev_priv->aux_reg) {
-=09=09iounmap(dev_priv->aux_reg);
+=09=09/* Without an aux VDC device, aux_reg aliases vdc_reg. */
+=09=09if (dev_priv->aux_pdev)
+=09=09=09iounmap(dev_priv->aux_reg);
 =09=09dev_priv->aux_reg =3D NULL;
 =09}
 =09pci_dev_put(dev_priv->aux_pdev);
--=20
2.56.1

