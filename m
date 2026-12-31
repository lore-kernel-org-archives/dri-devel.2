Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A313606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 20:31:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=db0Vo8Tx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 104F410E79F;
	Thu, 31 Dec 2026 20:31:03 +0000 (UTC)
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com
 [209.85.215.181])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4456F10E79F
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 20:30:56 +0000 (UTC)
Received: by mail-pg1-f181.google.com with SMTP id
 41be03b00d2f7-ce48c455f41so2329109a12.2
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 12:30:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798749056; x=1799353856; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=d3t9Inox8g1wscw4H1EkBkMToLYN/rOxKbvgxQbaT+Y=;
 b=db0Vo8TxQs3ZN5SolfR7EdQyQIfJCMv0lLVC6U137AcNRhllUgMTbmwGpTjrRpk+Pq
 8/K+MIhCH63pMD9b26lbv+YzHiKLsTISNzq1+CakwXVYe9KXwPgYBs+rrhL7oSzP2Erk
 iM/PXBy3aSEh4TZdi/3vycqzINBPddSQqaOA97X7fNGSxBk1l6ULiuMcTtkWbg2jJuTv
 8BWjanf6yR3cGgxmuixnFb9bQSP0digV0cJRdyuPMm5pFicy2+LbOhsLOo2CB9qRUrBp
 P6L0ewiWu5LGskT9vICPIlFN4yHELCXzoytpEDe8pgBGumhntJ+MQsJ63WMHhz1fH5mv
 s5zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798749056; x=1799353856;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=d3t9Inox8g1wscw4H1EkBkMToLYN/rOxKbvgxQbaT+Y=;
 b=PUCz0TnyU6kQ6HskbvAo88e3cwBkh+dq/LETGZ1EA2OKdfLeEq41IDdkmPdvQRDEvo
 LxUysSQv/g82NsudFA+Slr2IzrN4V2HV9rJZ9ks98XhTBqS3nZabO1WS3haAlO/n5GP6
 mjIiLAqGO59bzYvFAG0IqdAIij2aRA8zVh/OTPLiiDtEF1CB/tZG2eY41iqn4J9cnXFt
 bOqyG8cW0+Jrj1jOtiLv2QdVXmJ7YIn1zpJpAOrBSB0lDYQ2bk39GckSdFkZVFS11aZX
 oXz+Q3yMjlgx2w8x5+w6UgtInNns8EpkgIdg1qvPfSsCzsKMHZuziaV/VQDsP5oGj05G
 /MNA==
X-Forwarded-Encrypted: i=1;
 AL+hErE9i1AIo1RR1tDVQBMH014rBqazgvMBrgbSUABqQS+8yAurSa8RlfBkOWXZXzyDaOVsrAXe7eQ+YJ8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEYltewZ/Rbcv8kaP7Gvm3TsNnuEgxqHxP03AOtjhtJQEMBLiR8
 RVOFLiL9Th/q8dvYRQHn2w3LcqjKvceP0rHMciRV0MIxMBdlahddTyfO
X-Gm-Gg: AZFdTZfEyGHkQ3E4Wnp2wqV4NDWARCEnUWvJWxfwTdTuECArDzue6xZ00UNk9bdD3g/
 1/ykUkIar4gnrvf78gOJjFZPh0p65ED3rqEm6Fj5LBDxQSX5b/GU+0IxW5CLKYCeBPySjCKYsZW
 Bhaahbg+WG7u3Virjhk+G6DfVawWN4svDZgDb3i2zHJN9wHIR22pu+t7msE/qxcTAyqLY7k25Y8
 GBQWWUEl1oXCky6zmof+a2Wm0lSeMn3JbD8KQyQ/bJ6SewS8En7JMpPIXrpTE0HRXJirDC4zYRw
 i3Krq7LmV1xTrD71aCQSYwVu8VLaVf2vE/amT0rLkeNPHiVi5unggPHVrYnprNtMveAYgHPUwcs
 p2fxjNvoCtSYC+EtM5ys0PNPMsCPzt5KNZzL70wdq13jy3J+DUZb62fwXPyU+8M6v5Dbnw1twn0
 I9M16BqnaVM9X930/C+byLzhTu11X0j2iAcwV5i6zscXBAwK9BPxvOwaX473g099XmvNNEz4lB8
 6n7d0JDU2Z450BgqK32HCzLxmjUdvYCGNtjtnWxXzs19LaU221EtRM0ZrufcRPo5T/jcPp/kpGh
 1oBP2x4QDEmo4kJbNqY7hkBe+HSBVN3uRsM=
X-Received: by 2002:a17:90a:d2d0:b0:3bc:ce5b:1f0d with SMTP id
 98e67ed59e1d1-3bcce5b2106mr5911472a91.0.1798749055791; 
 Thu, 31 Dec 2026 12:30:55 -0800 (PST)
Received: from dell ([82.117.226.23]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bc08e62bd5sm41760889a91.9.2026.12.31.12.30.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 12:30:55 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Dmitry Baryshkov <lumag@kernel.org>, Robert Foss <rfoss@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>
Cc: Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, dri-devel@lists.freedesktop.org,
 stable@vger.kernel.org
Subject: [PATCH] drm/bridge: cdns-mhdp8546: free IRQ and cancel hpd_work
Date: Fri,  1 Jan 2027 04:30:49 +0800
Message-ID: <20261231203049.3227775-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

cdns_mhdp_remove() flushes hpd_work but leaves the shared IRQ
registered until devres teardown.  The IRQ handler can schedule hpd_work
again after the flush, so the work runs after the platform device and
the containing struct cdns_mhdp_device have been freed.

Free the IRQ before the bridge teardown and cancel hpd_work so it cannot
be requeued.

Fixes: fb43aa0acdfd ("drm: bridge: Add support for Cadence MHDP8546 DPI/DP bridge")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/gpu/drm/bridge/cadence/cdns-mhdp8546-core.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/bridge/cadence/cdns-mhdp8546-core.c b/drivers/gpu/drm/bridge/cadence/cdns-mhdp8546-core.c
index f47717b..7192849 100644
--- a/drivers/gpu/drm/bridge/cadence/cdns-mhdp8546-core.c
+++ b/drivers/gpu/drm/bridge/cadence/cdns-mhdp8546-core.c
@@ -2403,7 +2403,11 @@ static void cdns_mhdp_remove(struct platform_device *pdev)
 {
 	struct cdns_mhdp_device *mhdp = platform_get_drvdata(pdev);
 	unsigned long timeout = msecs_to_jiffies(100);
-	int ret;
+	int irq, ret;
+
+	irq = platform_get_irq(pdev, 0);
+	if (irq > 0)
+		devm_free_irq(&pdev->dev, irq, mhdp);
 
 	drm_bridge_remove(&mhdp->bridge);
 
@@ -2433,7 +2437,7 @@ static void cdns_mhdp_remove(struct platform_device *pdev)
 	pm_runtime_disable(&pdev->dev);
 
 	cancel_work_sync(&mhdp->modeset_retry_work);
-	flush_work(&mhdp->hpd_work);
+	cancel_work_sync(&mhdp->hpd_work);
 	/* Ignoring mhdp->hdcp.check_work and mhdp->hdcp.prop_work here. */
 }
 
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

