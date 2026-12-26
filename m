Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27085606A32C
	for <dri-devel@archiver.kernel.org>; Sat, 26 Dec 2026 11:48:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iwOmHjAs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8C9AB10E285;
	Sat, 26 Dec 2026 11:48:08 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D621E10E285
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 11:48:02 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C00DC4397B;
 Sat, 26 Dec 2026 11:48:02 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798285682;
 b=21ftDvBKn5IyqsjCc2sLnq1C8YJSxDs7GNsLbM++af8qivJRbzdau5qhFqkjyTmbyRz7
 muCd2lBHJ0FaY7mvGaOj8wU/r9mstXpJ3T7uwkpXudHTqqWBQ57mkYBir8elR7iyxSkux
 e5sJEQJ7IwRCt0KoMJt9q+MJis1KTuYv49Q2QRMz9NEXqFtOSx+/ejxY22dK6rEKKAJ0B
 lUlvLDr4QXs2NH3EiD/sVe36InMYdomFvLDiScqc0Xj48gimXSbZ8OVbbs4bYhkDdURel
 TxaTjVkuMOxCM/Uy/2J9eA5shFY6+v9rWK5yarGzgokWkigj0ZQ8HClu1m6gKbA7v4g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798285682;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=NZ9imPGIZDjaltuJf9Uq/yxK+bI5omDLpGPs5JKDS5c=;
 b=p4PXlX8rYP/N+fqolydQgDxWFuXzDI36c6mtRGpSt/A+Ej6SG2m8nEWzJTpt5Ni6LtPU
 ycMiPerN8/SUYhfLTm9q0J+D9Eh2sx4Xf7lj+yH7IQb9WqrrQHEXW6gbIjQ4YWuBrQoed
 ymypJ+ldVW6AB37kkgHfl5Po6LDwMEwu/B5OXA7lieRHFcQx9uxESl5QC6LU81iRkYG4j
 Xue/pytFqGkf3knX9j04A0RHumwDtDXRqYYixI6W3VeEkY3ebD20Pw2bKMwGVzbMrM/ok
 uE9+JYfMGvovTMm7qBAuxRr0Cwj+PCb+pt6HFkZXs3c3b8l4ok3CU79xQKXs0hHQiYw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 347421F000E7;
 Sat, 26 Dec 2026 11:48:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798285682;
 bh=NZ9imPGIZDjaltuJf9Uq/yxK+bI5omDLpGPs5JKDS5c=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=iwOmHjAsx2pb/MncCR0YnEXh8ecJxD3KO9t4laEedJAfZG5ypyNOoCeKJaw/g1R8w
 BbxXH8tVgg1OI6JwRr4vOYD5A1DD3RbtwecSxczLxMzbbtiQuZPxx7XYv5wzeJkW8/
 Nq1tA7iLw7SAWVCzwEw7jBnkvSAz3DJUTTj8hW55RMeQnA4WZJz7TZ4YECPvOO++PG
 4MRkDFPJgkd5Hqf3nVGBb24CitukHx6mg/hNW1MZyzdk5ipiHlQJLQXxdcJ2mOmgzy
 glNGUOXh5g0SeJe8g10I+oDZdM/n6CXDFd5tEwn87ACUrVBzdt5COiUrFBzKntixdN
 IvOgpEDTDFIzA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id B613657C24;
 Sat, 26 Dec 2026 11:48:01 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Sat, 26 Dec 2026 11:48:00 +0000
Subject: [PATCH 1/3] drm/exynos: decon7: Fix teardown ordering in
 decon_remove()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261226-drm-exynos-decon7-fixes-v1-1-96addf831c89@gmail.com>
References: <20261226-drm-exynos-decon7-fixes-v1-0-96addf831c89@gmail.com>
In-Reply-To: <20261226-drm-exynos-decon7-fixes-v1-0-96addf831c89@gmail.com>
To: sw0312.kim@samsung.com, alim.akhtar@samsung.com, inki.dae@samsung.com, 
 airlied@gmail.com, krzk@kernel.org, simona@ffwll.ch
Cc: dri-devel@lists.freedesktop.org, linux-samsung-soc@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798285679; l=3089;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=BO8r+sW2Rkb1Doc1Hr55qMj93FSOR+fUfz1SQ0yD/pQ=;
 b=4S3bkafXC+9W59xLWkicQNi5biqHVw9uTOW3FVyJnby0BLwGVMrvfJNrBw4IGw2g8RZqNHkyk
 L2om7UN8s6aCBJlrIpoYjEUtVfm8Rlk5JNe0BThOi/7ZtXqOwyyOhe8
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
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
Reply-To: jiangtianyou189@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jiang Tianyou <jiangtianyou189@gmail.com>

decon_remove() currently disables runtime PM and calls iounmap() on
ctx->regs before calling component_del(). component_del() invokes
decon_unbind(), which calls decon_atomic_disable(ctx->crtc) and
decon_ctx_remove(ctx) against an already-unmapped register region and
disabled runtime PM.

In addition, the IRQ registered with devm_request_irq() is not released
until after decon_remove() (and the exynos_dpi_probe() failure path in
decon_probe()) has already unmapped ctx->regs, allowing an interrupt to
dereference unmapped MMIO memory.

Save the IRQ number in struct decon_context, call component_del() first
in decon_remove(), and explicitly release the IRQ with devm_free_irq()
before disabling runtime PM and unmapping ctx->regs. On the
decon_probe() error path after devm_request_irq() succeeds, release the
IRQ with devm_free_irq() before unmapping ctx->regs as well (after
pm_runtime_disable() if runtime PM was already enabled).

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 drivers/gpu/drm/exynos/exynos7_drm_decon.c | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/exynos/exynos7_drm_decon.c b/drivers/gpu/drm/exynos/exynos7_drm_decon.c
index 3ab5d35..fade2d6 100644
--- a/drivers/gpu/drm/exynos/exynos7_drm_decon.c
+++ b/drivers/gpu/drm/exynos/exynos7_drm_decon.c
@@ -68,6 +68,7 @@ struct decon_context {
 	struct clk			*eclk;
 	struct clk			*vclk;
 	void __iomem			*regs;
+	int				irq;
 	unsigned long			irq_flags;
 	bool				i80_if;
 	wait_queue_head_t		wait_vsync_queue;
@@ -732,11 +733,13 @@ static int decon_probe(struct platform_device *pdev)
 		goto err_iounmap;
 	}
 
-	ret =  platform_get_irq_byname(pdev, ctx->i80_if ? "lcd_sys" : "vsync");
+	ret = platform_get_irq_byname(pdev, ctx->i80_if ? "lcd_sys" : "vsync");
 	if (ret < 0)
 		goto err_iounmap;
 
-	ret = devm_request_irq(dev, ret, decon_irq_handler, 0, "drm_decon", ctx);
+	ctx->irq = ret;
+	ret = devm_request_irq(dev, ctx->irq, decon_irq_handler, 0,
+			       "drm_decon", ctx);
 	if (ret) {
 		dev_err(dev, "irq request failed.\n");
 		goto err_iounmap;
@@ -750,7 +753,7 @@ static int decon_probe(struct platform_device *pdev)
 	ctx->encoder = exynos_dpi_probe(dev);
 	if (IS_ERR(ctx->encoder)) {
 		ret = PTR_ERR(ctx->encoder);
-		goto err_iounmap;
+		goto err_free_irq;
 	}
 
 	pm_runtime_enable(dev);
@@ -764,6 +767,9 @@ static int decon_probe(struct platform_device *pdev)
 err_disable_pm_runtime:
 	pm_runtime_disable(dev);
 
+err_free_irq:
+	devm_free_irq(dev, ctx->irq, ctx);
+
 err_iounmap:
 	iounmap(ctx->regs);
 
@@ -774,11 +780,13 @@ static void decon_remove(struct platform_device *pdev)
 {
 	struct decon_context *ctx = dev_get_drvdata(&pdev->dev);
 
+	component_del(&pdev->dev, &decon_component_ops);
+
+	devm_free_irq(&pdev->dev, ctx->irq, ctx);
+
 	pm_runtime_disable(&pdev->dev);
 
 	iounmap(ctx->regs);
-
-	component_del(&pdev->dev, &decon_component_ops);
 }
 
 static int exynos7_decon_suspend(struct device *dev)

-- 
2.98.0


