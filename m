Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23DA2606A31F
	for <dri-devel@archiver.kernel.org>; Fri,  1 Jan 2027 15:02:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k2l3voXd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 699BA10E3EB;
	Fri,  1 Jan 2027 15:02:44 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8F3FE10E3EB
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 15:02:38 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 2AECE439E2;
 Fri,  1 Jan 2027 15:02:38 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798815758;
 b=Q5nZFI62d2MN78Og2ePPOosDXBXKVDkh1/28XxgmawJQJeX5WX54oID5k0GArSq6nIPz
 SvaqtdVdtSC57st1Hzn5KevJhIRg/RrCyc9dFZZjH4+o0X9v6+UIjTU1tVr+SaVHRBkiq
 Q3zw/h2GV1271J2FoJQqiU0bbc0ieXx3XJI9iIne68TH1fKcPpJ14iriEnSksf0BWAddt
 4MzLBhUpIz8HxZkbZBJ30PJacmCyHCL9RwFEXU3Zf3ENKdafGcgvBG4EtZbIWFv6b8BKP
 iEn8Z9a8mVXtlwwRfMrIwiSeurg2CQMYAYqQm4l2hDJ39/TWk/tD6fkbsz982y6I84g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798815758;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=cvKXYqxbRugqa2V/Zcq1i14dnlTcaSy8/fmYvsrPB0s=;
 b=BkaudcwAm+wvY4M9epOn9Ow9LSzgcMOl3gCjFfB4xMUVmlfRtPVlyhDzwzgo+T16iZ1M
 OehzPfmenA+Oglm8PUjjOEy2vG5nG55PpVdouwC/hbvPE04dtZND2jRRKsRnlZ57EWaUo
 DnBLtH+Z6BZntMxsCWeIl2EGuvmTVglH+B/gz1Rhp37+8xkYxmc3WnWwuqoXKuuZH5ek6
 adGNopMNpdlDEXLfjogMyeU/WzgaBgTvNzQ0NtnuiSQanbzzL/RKe7U0dVu2l34IQLJ9p
 02KVFDB6TLAJPqsOTm9d5aEy//nOS8LATRD7LRPaWjlRsR2/NNkr3Qfkp1OJe/8+2Xw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 8B7991F000C4;
 Fri,  1 Jan 2027 15:02:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798815758;
 bh=cvKXYqxbRugqa2V/Zcq1i14dnlTcaSy8/fmYvsrPB0s=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=k2l3voXdycrLNFRA4FXTLkKumigwwoI5rIR66xzsd7jHoDhpA9UTNhwPUVjbs3WlS
 B/08zewQPWM2ks9r7XOSwtJ3Co8g5ymMaQV4YVxre/4PbixiIy6qVJrRvPZQ3UU7dP
 76OZRbLx3GZS73G5uY1Fgk8SB1+jvIxL90/03T2X7/8IOgB+v8YeZhRPxCxxh+F4O2
 5dQUK2dNfGWuTy0gPKH92ybmMm2IZLS517f2r+xrW1+gbp5p85W7sh1pW0e9t7zt0S
 HoFP3DjwqpBL2b+cNoceJVys70NQDflwVvA5aOtr2GivNgi+eJc7DJ/jeFs9TXlpOW
 qyA79LKxh8KFQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id E013C550C6;
 Fri,  1 Jan 2027 15:02:36 +0000 (UTC)
From: Joseph Morse via B4 Relay <devnull+still_.mailum.com@kernel.org>
Date: Fri, 01 Jan 2027 10:02:09 -0500
Subject: [PATCH] staging: fbtft: fix alignment in init_display()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20270101-fbtft-tinylcd-clean-v1-1-359e5e94477d@mailum.com>
X-B4-Tracking: v=1; b=H4sIAPC/N2sC/x3MQQqAIBBA0avErBsYM0i6SrQwG2sgLFSiiO6et
 HyL/x9IHIUT9NUDkU9JsocCVVfgVhsWRpmLoaGmI0UK/ZR9xizh3tyMbmMb0GgyndXGKWqhlEd
 kL9d/Hcb3/QDbpWEpZQAAAA==
X-Change-ID: 20270101-fbtft-tinylcd-clean-83087a38c104
To: Andy Shevchenko <andy@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: dri-devel@lists.freedesktop.org, linux-fbdev@vger.kernel.org, 
 linux-staging@lists.linux.dev, Joseph Morse <still_@mailum.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798815756; l=1094;
 i=still_@mailum.com; h=from:subject:message-id;
 bh=Nxs83Ddp6fzNqWNLgnVWibIug9oiSp1yEodfCfb7lgE=;
 b=tCC3lDYJJ4h6UR9nb2RUHtzfW/B77ZoLqKnVgf57f/0L2idFG1643HyYjZjwYp94ZVt1jvUzt
 s9OnJ3zbn08BYC6bSX5MrEu2YKD0Tivaxd0BUPnDAL8qPpxSSSRtzGw
X-Developer-Key: i=still_@mailum.com; a=ed25519;
 pk=d7bcGc+qnTDxWd1aJoR3V3NFdLQI+2CPCFcfY0+641o=
X-Endpoint-Received: by B4 Relay for still_@mailum.com/default with
 auth_id=2077
X-Original-From: Joseph Morse <still_@mailum.com>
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
Reply-To: still_@mailum.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Joseph Morse <still_@mailum.com>

Align the continuation line in write_reg() with the opening parenthesis,
as flagged by checkpatch.

Signed-off-by: Joseph Morse <still_@mailum.com>
---
 drivers/staging/fbtft/fb_tinylcd.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/staging/fbtft/fb_tinylcd.c b/drivers/staging/fbtft/fb_tinylcd.c
index afa8f1c740c568ae675ab1e658c73e75edbf3b8b..d58b1247262bd5459457b55e63388922181ffed1 100644
--- a/drivers/staging/fbtft/fb_tinylcd.c
+++ b/drivers/staging/fbtft/fb_tinylcd.c
@@ -38,7 +38,7 @@ static int init_display(struct fbtft_par *par)
 	write_reg(par, 0xE5, 0x00);
 	write_reg(par, 0xF0, 0x36, 0xA5, 0x53);
 	write_reg(par, 0xE0, 0x00, 0x35, 0x33, 0x00, 0x00, 0x00,
-		       0x00, 0x35, 0x33, 0x00, 0x00, 0x00);
+		  0x00, 0x35, 0x33, 0x00, 0x00, 0x00);
 	write_reg(par, MIPI_DCS_SET_PIXEL_FORMAT, 0x55);
 	write_reg(par, MIPI_DCS_EXIT_SLEEP_MODE);
 	fsleep(250);

---
base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
change-id: 20270101-fbtft-tinylcd-clean-83087a38c104

Best regards,
-- 
Joseph Morse <still_@mailum.com>


