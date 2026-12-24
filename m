Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DC31606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 10:01:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L1tMWxCJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8805410FE65;
	Thu, 24 Dec 2026 10:01:18 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DC45410FE38;
 Thu, 24 Dec 2026 10:00:44 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 23E7061CE2;
 Thu, 24 Dec 2026 10:00:44 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798106443;
 b=Q1UA6+OXG3+sJ/l8FkNQ46KFu/FoCnjZSXXoVn9/MSiQmNyK3PBD5CnwFqQ4XK6+cwfv
 roeUn8E99fxt63aRZiRE/+jqDQ4mRpHa755dDPT65ftK/IinC6DxmTmCbeZERqFEsTpig
 k1PBrERh6apL8UG+pboP3581QxNqFX/3drvZ76MnQa8vIG1nnnBlp4LPVbpjWHt/0dk+X
 LZ5ppIZQ84H33W+m0zu9qd+VYFXJhHDHADbJ5zaNIvkGHixdT2nqskUWlsq34Vyh2qQ/8
 kYtk+NinOlD6ucXv5oQ6LZhzieX6ZPZCB6+aVBuQxvqqCZpR+rVp2LbkcWWZG27HVDA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798106443;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=7GV/5M8dkWnbkkdvIo+V52upb4SyZXTd8PWrHJosIRg=;
 b=H2MfJ/eiFHu11skD9PAdggmau+NUf2SaOrMfXyhqArI6E2r2Zg5z5Qr++2G+sV/1t0Wm
 BQ8AN7jL2ML93fIpYgNCkND0prE9sF7PsJGYT5njPVwQO7Skho4B4gAed+LIxn7/fUVhB
 rSyYuOsekQLxFTr6dHCvo28PW+lQiXAfAf/t+z8Hzv3MgSQC1DlEJdyVDPklrtxnFqTCK
 +fyQrRouVffHyX3caGd5WRM2FcGmiPFDrC+eSDtHrxABsJ+JiAnrZLNxF6wIDubUezOe8
 G6BBBF04fU/V3HJWS2iQbnvpyr//ty5UlWrXpE6IB5VwSOAffFono0oIUI4fZcv/F/g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 503F11F000E4;
 Thu, 24 Dec 2026 10:00:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798106443;
 bh=7GV/5M8dkWnbkkdvIo+V52upb4SyZXTd8PWrHJosIRg=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=L1tMWxCJzn3Cfx2/j3y4HcwuSlLa1wcedd89y3dcZXrbhLJpESADA7P9zpBemX6Tq
 jq0mmsr+KAlvIcPBmUmALPH4l6UMHTqP+Yq4lRRLKXaWFcEjWUYH+JKFZuoDKC1YLJ
 +CFqEUL3+aKGsHtjr/ynycPYx28bMtWyyRMYzOVA3AorDDd6qi3UKlNUsc1JjB7OJ/
 A1pxQIVt0YxRdPu9Lsw9Kkn88R2Ar/LIfzRSo44rkC7gBGr7bMDuq7EGBIlBGTn5RP
 7oTqiKwE0T1vnIAoWFWBGC9nWPfZUvDS6RC2TYbA5T4GXdnwXPyPynQKEv57EZFxlc
 3wU/4OyCgQP1g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id D271D57485;
 Thu, 24 Dec 2026 10:00:42 +0000 (UTC)
From: Petr Hodina via B4 Relay <devnull+petr.hodina.protonmail.com@kernel.org>
Date: Thu, 24 Dec 2026 11:00:36 +0100
Subject: [PATCH 1/2] clk: qcom: dispcc-sdm845: do not park the MDP clock
 the bootloader left running
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261224-beryllium-dpu-v1-1-0b1ce731df8f@protonmail.com>
References: <20261224-beryllium-dpu-v1-0-0b1ce731df8f@protonmail.com>
In-Reply-To: <20261224-beryllium-dpu-v1-0-0b1ce731df8f@protonmail.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org, 
 David Heidelberg <david@ixit.cz>, Petr Hodina <petr.hodina@protonmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798106441; l=985;
 i=petr.hodina@protonmail.com; s=20260107; h=from:subject:message-id;
 bh=HoKskvstok+01cCz1KpxCH4duDipdv2QEHQr92n6R9k=;
 b=k3ZoQ3oC5dNwlIX+kF8o/7SPFtY1CftcbEEON83wKxoD6k3qeJ91faXhai4oS54KuVgNYHV08
 QwksMydDyfuBzUtK4MTX8KkDEP56uGZoV1QHcGxPyJ7d/rwNkjbXAif
X-Developer-Key: i=petr.hodina@protonmail.com; a=ed25519;
 pk=3QaVc6AaAu1IsyyH86+LIOOFhD7kCws8Xhe+wwyE7Bg=
X-Endpoint-Received: by B4 Relay for petr.hodina@protonmail.com/20260107
 with auth_id=594
X-Original-From: Petr Hodina <petr.hodina@protonmail.com>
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
Reply-To: petr.hodina@protonmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Petr Hodina <petr.hodina@protonmail.com>

When the bootloader leaves the display running, the clock driver parks
the MDP root clock on the 19.2 MHz crystal clock at registration, which
slows down a pipeline that is still scanning out.

Switch that clock to clk_rcg2_shared_no_init_park_ops, which leaves the
frequency unchanged at registration.

Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>
---
 drivers/clk/qcom/dispcc-sdm845.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/qcom/dispcc-sdm845.c b/drivers/clk/qcom/dispcc-sdm845.c
index 6ad6c4f5d337..e060097be413 100644
--- a/drivers/clk/qcom/dispcc-sdm845.c
+++ b/drivers/clk/qcom/dispcc-sdm845.c
@@ -265,7 +265,7 @@ static struct clk_rcg2 disp_cc_mdss_mdp_clk_src = {
 		.name = "disp_cc_mdss_mdp_clk_src",
 		.parent_data = disp_cc_parent_data_3,
 		.num_parents = ARRAY_SIZE(disp_cc_parent_data_3),
-		.ops = &clk_rcg2_shared_ops,
+		.ops = &clk_rcg2_shared_no_init_park_ops,
 	},
 };
 

-- 
2.56.1


