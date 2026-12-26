Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67B45606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 26 Dec 2026 18:11:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=np0Gcbc5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C676510E521;
	Sat, 26 Dec 2026 18:11:50 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7BF6110E521;
 Sat, 26 Dec 2026 18:11:44 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3348443E28;
 Sat, 26 Dec 2026 18:11:44 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798308704;
 b=mgXxZlsRZF3eBtKOrnHbp/W38F5qKRWL69vx33xctXfGcn8ThhnnTfCvo/bkh3PfpoyR
 7a5DzaIlrx3CFezyKxwL1JfiH3FD2gm2Rm9sk5zC+oZBEQr21itG3bE81pbRRrV8Czmvb
 EgDI1WlvAD/y7hCGoWfiKrazxVgRpvTDdpxx4CQxCiisf3Uyq485+uH6//fqNOwvkAgjT
 ctcxB6Ovt3UQp5pjEPKqduolLDOQ6n7Kywa8XRbOEk0ZEnYA07CeuRaXuAUAxO5Nqt0dI
 UNg3zRwxWfBoa13I2mt6cGvJ5m4yeN6RCiAOlcCfXwHjye7nJH7MtoKfjeXzgHvPyMA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798308704;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=rV9JezKC7lOVJ5D8mrcTs53vApuY8Ir2IzerXwC3/Qc=;
 b=pUzNT2/wJ33vhO570bEuFun69eSMroed+cWKx6/ylCX+XHougwUhaKmKuNQKrq5ltEKH
 tgOLKhN5sjKISwKxerzQdZy4lHvbEJVyhakOZY65yZwOCVLr6IvPTP0Ixl5Tc6QCx46br
 jKxZ371QqFWPc5uyOOQSYg5PD50acVeaK6/pdUqu74gSSFa+flCkNv1dqXrpzo/PANYN7
 jtIVOn7p4cB6qpmrsgT4Ib6sBnq9PipSRxHBVvi4BfzYZY4785AAeVULQx9Wp423wN9LR
 09A0JXPDhQwuRmk23Qp1F/rhHgMl0lQmpOZKgHRVJdBWNZWKRHq+7gQjerPxNYfcNeA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 9BEFF1F000D9;
 Sat, 26 Dec 2026 18:11:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798308704;
 bh=rV9JezKC7lOVJ5D8mrcTs53vApuY8Ir2IzerXwC3/Qc=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=np0Gcbc5bxwf9d+yrkR9EqVA/qvtKuqqThY4m5rNOUt8vCdja/iyM0zlzIqrCo5aq
 Uild0x9fJUnuGCUzxTsf+GhmF4V8GozeST45o9Ntq4ufsL5Tm/YPJNwRwHJ03/CBJi
 JKHx0FBw8aC3ML5ALyB2W1y9ZdmiKrh4+vj/z3iulMxLj1GNrX7TMJYfRNNFTOp3Vo
 PecOKmSa3UF3klOH+RbaFXACOfMCUOzMUgs+Eqh5R0TJ4PVnSwKRqsVDd2VinCLzJr
 pQnWsK6oq+XhhwqiVATmyD9Lkp1/J37JL1SVi1znig3vvsmBre1SuR2TiLZhHX3VVJ
 HXGFE8sYBpw/g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 2C2FD57DAB;
 Sat, 26 Dec 2026 18:11:43 +0000 (UTC)
From: Bin Kong via B4 Relay <devnull+0x200kb.gmail.com@kernel.org>
Date: Sun, 27 Dec 2026 02:11:41 +0800
Subject: [PATCH] drm/msm/mdp4: Enable MDP4 clocks in mdp4_irq_postinstall()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261227-lumia-12-mdp4-irq-postinstall-v1-1-934daf634b34@gmail.com>
X-B4-Tracking: v=1; b=H4sIAFwDMGsC/yXMwQrCMAwA0F8ZORswtUz0V8RD22Ua6bradCKM/
 btVj+/yVlAuwgrnboXCL1GZUwPtOgh3l26MMjSD2ZuejDliXCZxSAanIVuU8sQ8a5Wk1cWIgZn
 8yZO1dIB25MKjvH//5fq3Lv7BoX5T2LYPxdg50oEAAAA=
X-Change-ID: 20261227-lumia-12-mdp4-irq-postinstall-cee1b9b14413
To: Dmitry Baryshkov <lumag@kernel.org>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>
Cc: freedreno@lists.freedesktop.org, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Jessica Zhang <jesszhan0024@gmail.com>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 linux-arm-msm@vger.kernel.org, Sean Paul <sean@poorly.run>, 
 stable@vger.kernel.org, Bin Kong <0x200kb@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798308702; l=1799;
 i=0x200kb@gmail.com; s=lumia-b4; h=from:subject:message-id;
 bh=AkbOq/gqAbRPBVtxalZ8G1yjfY/FSgVW65aqPIFMWyE=;
 b=ViVsXfPQAVe5sKrBl2VeSrrWh3PR4r5dhhUdqFZqJ41tpeq60YQgm1I0XejM5JaufE9Efl006
 vHcC+IwLaYyAQOteAcs7z5aU9O4JG9FYWPA+2VD6I+4PhQYCoSKZIeg
X-Developer-Key: i=0x200kb@gmail.com; a=ed25519;
 pk=JxrXstI7t0Ch0PtgQy9T7B6frkqCxfLPD8H4RK9kxxU=
X-Endpoint-Received: by B4 Relay for 0x200kb@gmail.com/lumia-b4 with
 auth_id=1779
X-Original-From: Bin Kong <0x200kb@gmail.com>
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
Reply-To: 0x200kb@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Bin Kong <0x200kb@gmail.com>

mdp4_irq_preinstall() and mdp4_irq_uninstall() bracket their MDP4
interrupt register writes with mdp4_enable() and mdp4_disable(), and
mdp5_irq_postinstall() similarly wraps mdp_irq_register() with runtime
PM. However, mdp4_irq_postinstall() calls mdp_irq_register() without
enabling MDP4 clocks, causing mdp4_set_irqmask() to write
REG_MDP4_INTR_CLEAR and REG_MDP4_INTR_ENABLE while MDP4 clocks are off
during msm_irq_install().

Bracket mdp_irq_register() with mdp4_enable() and mdp4_disable() in
mdp4_irq_postinstall().

Tested on Nokia Lumia 1020 (MSM8960 MDP4).

Fixes: aa80a4a5190e ("drm/msm: kexec fixes")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Kong <0x200kb@gmail.com>
---
Base: linux-next (next-20261221)

Tool disclosure: an AI coding assistant assisted with auditing MDP4
clocked register accesses during IRQ installation and drafting this
patch; verified on real MSM8960 MDP4 hardware (Nokia Lumia 1020 RM-875)
running Linux 6.12 and rebased onto linux-next (next-20261221).
---
 drivers/gpu/drm/msm/disp/mdp4/mdp4_irq.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/msm/disp/mdp4/mdp4_irq.c b/drivers/gpu/drm/msm/disp/mdp4/mdp4_irq.c
index ddcdd5e87..35dcc31d2 100644
--- a/drivers/gpu/drm/msm/disp/mdp4/mdp4_irq.c
+++ b/drivers/gpu/drm/msm/disp/mdp4/mdp4_irq.c
@@ -51,7 +51,9 @@ int mdp4_irq_postinstall(struct msm_kms *kms)
 	error_handler->irqmask = MDP4_IRQ_PRIMARY_INTF_UDERRUN |
 			MDP4_IRQ_EXTERNAL_INTF_UDERRUN;
 
+	mdp4_enable(mdp4_kms);
 	mdp_irq_register(mdp_kms, error_handler);
+	mdp4_disable(mdp4_kms);
 
 	return 0;
 }

---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261227-lumia-12-mdp4-irq-postinstall-cee1b9b14413

Best regards,
--  
Bin Kong <0x200kb@gmail.com>


