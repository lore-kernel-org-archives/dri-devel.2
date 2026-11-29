Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C16AD606A325
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:13:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=gaDezoII
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C22F810F179;
	Mon, 30 Nov 2026 15:13:13 +0000 (UTC)
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ED94810E4E3
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 13:44:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1795959850; bh=9B7znLtIimRQjsZ0g7mAWwKxsuYXX//fPGsQMFeDJzI=;
 h=From:To:Cc:Subject:Date;
 b=gaDezoIIahulGHGxh6brXhDJtBbbtlvwimYKPVQ6+70DYGSbbeZzxjhJHtmACdFIk
 V0wir2NtYFUFuOxHuU9xNDEsLoRbpf7TLoc/cD7epJ02vA/PMyNzwcueRGsoJJAIcQ
 U+eWdtdeEMnj788vVDTM0IbZbmv20SXGh0+XYTzg=
Received: from ws006419.mbzu.ae ([5.195.0.150])
 by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
 id B06B6EF3; Sun, 29 Nov 2026 21:44:06 +0800
X-QQ-mid: xmsmtpt1795959846tyf8puhdy
Message-ID: <tencent_A7D12B6489AE96132560FAEF56E5517D5106@qq.com>
X-QQ-XMAILINFO: MXNG7cDTzUMEcU0tppddvMVjCEMKpE3nPFm4Qd95as0n6/a8pAACQgG9soojsI
 IIebmCeOvMg/rvAmNZB7IX4XYDJ9gtuY5bpBGSFp4Z1D7hrXKwCPGNZO/e8IjiU4htiQL3wu4Goj
 vZRzJji9BaACmKrQbPt3aPX2WDl6WlZbZuaAMIPcyT2BOijLLAjI1RzxpVBwa/mwayZALTEwnEyf
 CWJv9USmIt10aUoB/IRrz5Vt42Enahb/PYrB9v+YplRxvO5naJvz/QpS5gD2xbWAfMygVTt4ouVJ
 ZQBXvZCpqHWmUWooiHZjXXi5arM01DbDCaG9rmTzR39/GO5AgnbmAPScInDEU+6l8zrqfx9yO3gc
 dFIJFZ/IgMDD+tl9IIX6UBvoOvLrbiQrCx95bzoK9oiDwRsBNJHhFcfJRBtwYLAAmKQgO1Wa/Ta5
 6tnDiEfRmoqpDbJyjjIa0OFaXVzOl6HY5lDW+Y3IMktzipSy63CbAqsW06yFifKKbLMC1nPwZ0tD
 +m/ZaoSFKqmWa3seBTVQy7lzEb7RTs5DZxt0zR5kc9zQWxmKW/S56zDkCoo+G92ErvDYEeFKt2Zl
 dzoeQldoR1w+J10Ffwq0u/OzesIrBCFhQOXoJ4eU5LHTViE5IXnBKTEkT/IUwVanLRO6zcU1jVjG
 txhJ2CMn0lDIrgXSf2SgHBnjymgsWVzAntZD6wxTzag4+hlJgvxit9E/Xaoin0+wSrH/0uezHQq7
 /iaTm6fty5x5beRikriaa4VZmVGXG/t2EDnpbsYUBkwYbNhuk9nO8sta9JYm8GikS1IpXscZrpi7
 t6NvJhWroROf1/CQONoZAGDfbK0vmNQHLmfTcVciKlff1jOXaPIqnsi5RcqGVRhgAJ5OQNp9qbGG
 ko65YtEf2el+SKmBf6V0yflcfd0gsgkPOW1bDW0Um8pym8dXpce4d4vTs0R2Ll0mAS6qpGNmEvqL
 rvJ17onjSaemw6H9B+eSSLLvJZO+D8wOzpUkWowEKO4dB43SyM0ehJQHzOdqpbErf8xaOJKY4T7T
 MDMM1ExrUNQPjouhy5QFNXuc/U/vnBsRlNtYXiUKhEN3rSysis/hHscc4wQ2PgYnnZ4OAlNOmtQL
 yko/FaxSOyKXND+S+VGrNBbXT9Cg==
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
From: Jiawen Liu <1298662399@qq.com>
To: Thierry Reding <thierry.reding@kernel.org>,
 Mikko Perttunen <mperttunen@nvidia.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Jonathan Hunter <jonathanh@nvidia.com>
Cc: dri-devel@lists.freedesktop.org, linux-tegra@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH] drm/tegra: nvjpg: fix runtime PM setup in probe
Date: Sun, 29 Nov 2026 17:44:06 +0400
X-OQ-MSGID: <20261129134406.1541165-1-1298662399@qq.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 30 Nov 2026 15:13:06 +0000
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

devm_pm_runtime_enable() can fail after rolling runtime PM back to its
disabled state. nvjpg_probe() ignored that failure and could register a
Host1x client that was unable to resume for a channel submission.

Use the non-fallible pm_runtime_enable() after the client is registered,
and disable runtime PM explicitly in nvjpg_remove() after Host1x and
Falcon teardown.

Fixes: 2e1fe44e06e3 ("drm/tegra: Add NVJPG driver")
Signed-off-by: Jiawen Liu <1298662399@qq.com>
---
 drivers/gpu/drm/tegra/nvjpg.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/tegra/nvjpg.c b/drivers/gpu/drm/tegra/nvjpg.c
index e302a8d1f6e7f..0b6a8467f5183 100644
--- a/drivers/gpu/drm/tegra/nvjpg.c
+++ b/drivers/gpu/drm/tegra/nvjpg.c
@@ -292,7 +292,7 @@ static int nvjpg_probe(struct platform_device *pdev)
 
 	pm_runtime_use_autosuspend(dev);
 	pm_runtime_set_autosuspend_delay(dev, 500);
-	devm_pm_runtime_enable(dev);
+	pm_runtime_enable(dev);
 
 	return 0;
 
@@ -308,6 +308,8 @@ static void nvjpg_remove(struct platform_device *pdev)
 
 	host1x_client_unregister(&nvjpg->client.base);
 	falcon_exit(&nvjpg->falcon);
+	pm_runtime_dont_use_autosuspend(&pdev->dev);
+	pm_runtime_disable(&pdev->dev);
 }
 
 static const struct dev_pm_ops nvjpg_pm_ops = {
-- 
2.34.1

